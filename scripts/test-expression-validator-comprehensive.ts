#!/usr/bin/env node
/**
 * Comprehensive test for expression validator (original + AI features)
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

console.log('🧪 Comprehensive Expression Validator Tests\n');

// Original functionality tests
console.log('=== Original Expression Validation ===\n');

// Test basic $json
const test1 = ExpressionValidator.validateExpression(
  '{{ $json.data }}',
  { availableNodes: [], hasInputData: true }
);
test('Should validate basic $json', test1.valid, true);
test('Should detect $json variable', test1.usedVariables.has('$json'), true);

// Test $node reference
const test2 = ExpressionValidator.validateExpression(
  '{{ $node["HTTP Request"].json }}',
  { availableNodes: ['HTTP Request'], hasInputData: true }
);
test('Should validate $node reference', test2.valid, true);
test('Should detect node usage', test2.usedNodes.has('HTTP Request'), true);

// Test missing node reference
const test3 = ExpressionValidator.validateExpression(
  '{{ $node["Missing Node"].json }}',
  { availableNodes: [], hasInputData: true }
);
test('Should error on missing node', test3.valid, false);
test('Should have error about missing node', test3.errors.length > 0, true);

// Test unmatched brackets
const test4 = ExpressionValidator.validateExpression(
  '{{ $json.data',
  { availableNodes: [], hasInputData: true }
);
test('Should error on unmatched brackets', test4.valid, false);

// Test empty expression
const test5 = ExpressionValidator.validateExpression(
  '{{ }}',
  { availableNodes: [], hasInputData: true }
);
test('Should error on empty expression', test5.valid, false);

// Test template literals (not supported)
const test6 = ExpressionValidator.validateExpression(
  '{{ ${variable} }}',
  { availableNodes: [], hasInputData: true }
);
test('Should error on template literals', test6.valid, false);

console.log('\n=== AI Expression Features ===\n');

// Test $fromAI basic
const ai1 = ExpressionValidator.validateExpression(
  '{{ $fromAI("AI Agent").output }}',
  { availableNodes: ['AI Agent'], hasInputData: true }
);
test('Should validate basic $fromAI', ai1.valid, true);
test('Should detect $fromAI variable', ai1.usedVariables.has('$fromAI'), true);
test('Should warn about AI variability', ai1.warnings.length > 0, true);

// Test $fromAI without parameter
const ai2 = ExpressionValidator.validateExpression(
  '{{ $fromAI() }}',
  { availableNodes: [], hasInputData: true }
);
test('Should error on empty $fromAI', ai2.valid, false);
test('Should have parameter error', ai2.errors.some(e => e.includes('requires a parameter')), true);

// Test deeply nested AI output
const ai3 = ExpressionValidator.validateExpression(
  '{{ $fromAI("AI").a.b.c[0].d.e }}',
  { availableNodes: ['AI'], hasInputData: true }
);
test('Should warn on deep nesting', ai3.warnings.some(w => w.includes('may be unstable')), true);

// Test shallow AI output (should not warn about depth)
const ai4 = ExpressionValidator.validateExpression(
  '{{ $fromAI("AI").output }}',
  { availableNodes: ['AI'], hasInputData: true }
);
test('Should not warn on shallow access', ai4.warnings.every(w => !w.includes('may be unstable')), true);

console.log('\n=== pairedItem Validation ===\n');

// Test pairedItem in Code node
const paired1 = ExpressionValidator.validateExpression(
  '{{ $item(0) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
test('Should validate pairedItem in Code', paired1.valid, true);
test('Should detect $item variable', paired1.usedVariables.has('$item'), true);
test('Should not warn in Code node', paired1.warnings.length === 0, true);

// Test pairedItem in loop
const paired2 = ExpressionValidator.validateExpression(
  '{{ $item(0) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Set',
    isInLoop: true
  }
);
test('Should validate pairedItem in loop', paired2.valid, true);
test('Should not warn in loop', paired2.warnings.length === 0, true);

// Test pairedItem outside appropriate context
const paired3 = ExpressionValidator.validateExpression(
  '{{ $item(0) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Set',
    isInLoop: false
  }
);
test('Should warn outside Code/loop', paired3.warnings.some(w => w.includes('Code nodes or loop')), true);

// Test negative item index
const paired4 = ExpressionValidator.validateExpression(
  '{{ $item(-1) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
test('Should error on negative item index', paired4.valid, false);
test('Should have negative index error', paired4.errors.some(e => e.includes('must be non-negative')), true);

// Test negative run index
const paired5 = ExpressionValidator.validateExpression(
  '{{ $item(0, -1) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
test('Should error on negative run index', paired5.valid, false);

// Test pairedItem with both indices
const paired6 = ExpressionValidator.validateExpression(
  '{{ $item(0, 1) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
test('Should validate both indices', paired6.valid, true);

console.log('\n=== Combined Patterns ===\n');

// Test AI + pairedItem
const combined1 = ExpressionValidator.validateExpression(
  '{{ $fromAI("AI").results[$item(0).index] }}',
  {
    availableNodes: ['AI'],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
test('Should validate AI + pairedItem', combined1.valid, true);
test('Should detect both variables',
  combined1.usedVariables.has('$fromAI') && combined1.usedVariables.has('$item'),
  true
);

// Test multiple expressions in one string
const combined2 = ExpressionValidator.validateExpression(
  'Hello {{ $json.name }}, your result is {{ $fromAI("AI").output }}',
  { availableNodes: ['AI'], hasInputData: true }
);
test('Should validate multiple expressions', combined2.valid, true);
test('Should detect both $json and $fromAI',
  combined2.usedVariables.has('$json') && combined2.usedVariables.has('$fromAI'),
  true
);

console.log('\n=== Summary ===\n');
console.log(`✅ Passed: ${passed}`);
console.log(`❌ Failed: ${failed}`);
console.log(`📊 Total: ${passed + failed}`);
console.log(`\n${failed === 0 ? '🎉 All tests passed!' : '⚠️  Some tests failed'}`);

process.exit(failed > 0 ? 1 : 0);
