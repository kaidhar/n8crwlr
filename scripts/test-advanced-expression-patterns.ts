#!/usr/bin/env node
/**
 * Test advanced expression pattern validation (Phase 1.3B)
 */

import { ExpressionValidator } from '../src/services/expression-validator';

let passed = 0;
let failed = 0;

function test(name: string, actual: boolean, expected: boolean) {
  if (actual === expected) {
    console.log(`✅ ${name}`);
    passed++;
  } else {
    console.log(`❌ ${name} - Expected ${expected}, got ${actual}`);
    failed++;
  }
}

console.log('🧪 Testing Advanced Expression Patterns (Phase 1.3B)\n');

const context = { availableNodes: [], hasInputData: true };

// Test 1: Deeply nested property access (>5 levels)
console.log('=== Deep Property Access ===\n');

const deep1 = ExpressionValidator.validateExpression(
  '{{ $json.a.b.c.d.e.f.g }}',
  context
);
test('Should warn on very deep nesting (>5 levels)',
  deep1.warnings.some(w => w.includes('deep property access')),
  true
);

const shallow1 = ExpressionValidator.validateExpression(
  '{{ $json.a.b.c }}',
  context
);
test('Should not warn on shallow nesting (3 levels)',
  shallow1.warnings.every(w => !w.includes('deep property access')),
  true
);

// Test 2: Array method chaining
console.log('\n=== Array Method Chaining ===\n');

const chain1 = ExpressionValidator.validateExpression(
  '{{ $json.items.map(x => x.id).filter(id => id > 10) }}',
  context
);
test('Should detect array method chaining',
  chain1.usedVariables.has('array_methods'),
  true
);
test('Should not warn on 2 chained methods',
  chain1.warnings.every(w => !w.includes('chained array')),
  true
);

const chain2 = ExpressionValidator.validateExpression(
  '{{ $json.data.map(x => x.val).filter(v => v > 0).reduce((a, b) => a + b).toString() }}',
  context
);
test('Should warn on 3+ chained array methods',
  chain2.warnings.some(w => w.includes('chained array methods')),
  true
);

// Test 3: Ternary operators
console.log('\n=== Ternary Operators ===\n');

const ternary1 = ExpressionValidator.validateExpression(
  '{{ $json.age > 18 ? "adult" : "minor" }}',
  context
);
test('Should detect ternary operator',
  ternary1.usedVariables.has('ternary'),
  true
);
test('Should not warn on single ternary',
  ternary1.warnings.every(w => !w.includes('nested ternary')),
  true
);

const ternary2 = ExpressionValidator.validateExpression(
  '{{ $json.age > 18 ? ($json.age > 65 ? "senior" : "adult") : ($json.age > 12 ? "teen" : "child") }}',
  context
);
test('Should warn on multiple nested ternaries',
  ternary2.warnings.some(w => w.includes('nested ternary')),
  true
);

// Test 4: Date manipulation
console.log('\n=== Date Manipulation ===\n');

const date1 = ExpressionValidator.validateExpression(
  '{{ new Date($json.timestamp) }}',
  context
);
test('Should detect date manipulation',
  date1.usedVariables.has('date_methods'),
  true
);
test('Should warn about timezone handling',
  date1.warnings.some(w => w.includes('timezone')),
  true
);

const date2 = ExpressionValidator.validateExpression(
  '{{ new Date($json.timestamp).toISOString() }}',
  context
);
test('Should not warn when using toISOString (UTC)',
  date2.warnings.every(w => !w.includes('timezone')),
  true
);

const date3 = ExpressionValidator.validateExpression(
  '{{ Date.now() }}',
  context
);
test('Should detect Date.now()',
  date3.usedVariables.has('date_methods'),
  true
);

// Test 5: Regex patterns
console.log('\n=== Regex Patterns ===\n');

const regex1 = ExpressionValidator.validateExpression(
  '{{ /[a-z]+/.test($json.value) }}',
  context
);
test('Should detect regex pattern',
  regex1.usedVariables.has('regex'),
  true
);

const regex2 = ExpressionValidator.validateExpression(
  '{{ /a+b*c+/.test($json.value) }}',
  context
);
test('Should warn about complex regex (potential ReDoS)',
  regex2.warnings.some(w => w.includes('Complex regex')),
  true
);

const regex3 = ExpressionValidator.validateExpression(
  '{{ new RegExp($json.pattern) }}',
  context
);
test('Should detect RegExp constructor',
  regex3.usedVariables.has('regex'),
  true
);

// Test 6: JSON.parse without error handling
console.log('\n=== JSON.parse Error Handling ===\n');

const json1 = ExpressionValidator.validateExpression(
  '{{ JSON.parse($json.data) }}',
  context
);
test('Should warn about JSON.parse without error handling',
  json1.warnings.some(w => w.includes('JSON.parse')),
  true
);

// Test 7: split().map() pattern
console.log('\n=== String Method Patterns ===\n');

const string1 = ExpressionValidator.validateExpression(
  '{{ $json.text.split(",").map(x => x.trim()) }}',
  context
);
test('Should detect split().map() pattern',
  string1.usedVariables.has('string_methods'),
  true
);

// Test 8: Combined patterns
console.log('\n=== Combined Patterns ===\n');

const combined1 = ExpressionValidator.validateExpression(
  '{{ $json.items.map(x => x.date ? new Date(x.date).getFullYear() : null).filter(y => y) }}',
  context
);
test('Should detect both array_methods and date_methods',
  combined1.usedVariables.has('array_methods') && combined1.usedVariables.has('date_methods'),
  true
);

// Test 9: Performance warnings
console.log('\n=== Performance Warnings ===\n');

const perf1 = ExpressionValidator.validateExpression(
  '{{ $json.data.a.b.c.d.e.f.g.h.i.j }}',
  context
);
test('Performance warning for deep nesting',
  perf1.warnings.some(w => w.includes('consider simplifying')),
  true
);

// Test 10: All validations still work
console.log('\n=== Backward Compatibility ===\n');

const basic1 = ExpressionValidator.validateExpression(
  '{{ $json.name }}',
  context
);
test('Basic expressions still validate correctly',
  basic1.valid,
  true
);
test('No false positives on simple expressions',
  basic1.warnings.length === 0,
  true
);

console.log('\n=== Summary ===\n');
console.log(`✅ Passed: ${passed}`);
console.log(`❌ Failed: ${failed}`);
console.log(`📊 Total: ${passed + failed}`);
console.log(`\n${failed === 0 ? '🎉 All advanced pattern tests passed!' : '⚠️  Some tests failed'}`);

process.exit(failed > 0 ? 1 : 0);
