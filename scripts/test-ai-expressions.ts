#!/usr/bin/env node
/**
 * Test script for AI expression validation enhancements
 */

import { ExpressionValidator } from '../src/services/expression-validator';

console.log('🧪 Testing Enhanced Expression Validation\n');

// Test 1: $fromAI() basic usage
console.log('Test 1: $fromAI() basic usage');
const test1 = ExpressionValidator.validateExpression(
  '{{ $fromAI("AI Agent").output }}',
  { availableNodes: ['AI Agent'], hasInputData: true }
);
console.log('Variables used:', Array.from(test1.usedVariables));
console.log('Errors:', test1.errors);
console.log('Warnings:', test1.warnings);
console.log('Valid:', test1.valid);
console.log('');

// Test 2: Empty $fromAI parameter
console.log('Test 2: Empty $fromAI() parameter (should error)');
const test2 = ExpressionValidator.validateExpression(
  '{{ $fromAI() }}',
  { availableNodes: [], hasInputData: true }
);
console.log('Errors:', test2.errors);
console.log('Valid:', test2.valid);
console.log('');

// Test 3: Deeply nested AI output
console.log('Test 3: Deeply nested AI output (should warn)');
const test3 = ExpressionValidator.validateExpression(
  '{{ $fromAI("AI").response.data.items[0].nested.value }}',
  { availableNodes: ['AI'], hasInputData: true }
);
console.log('Warnings:', test3.warnings);
console.log('Valid:', test3.valid);
console.log('');

// Test 4: pairedItem in Code node
console.log('Test 4: pairedItem in Code node');
const test4 = ExpressionValidator.validateExpression(
  '{{ $item(0) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
console.log('Variables used:', Array.from(test4.usedVariables));
console.log('Errors:', test4.errors);
console.log('Warnings:', test4.warnings);
console.log('Valid:', test4.valid);
console.log('');

// Test 5: pairedItem outside Code/loop (should warn)
console.log('Test 5: pairedItem outside Code/loop (should warn)');
const test5 = ExpressionValidator.validateExpression(
  '{{ $item(0) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Set',
    isInLoop: false
  }
);
console.log('Warnings:', test5.warnings);
console.log('Valid:', test5.valid);
console.log('');

// Test 6: Negative index (should error)
console.log('Test 6: Negative pairedItem index (should error)');
const test6 = ExpressionValidator.validateExpression(
  '{{ $item(-1) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
console.log('Errors:', test6.errors);
console.log('Valid:', test6.valid);
console.log('');

// Test 7: pairedItem with run index
console.log('Test 7: pairedItem with run index');
const test7 = ExpressionValidator.validateExpression(
  '{{ $item(0, 1) }}',
  {
    availableNodes: [],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
console.log('Variables used:', Array.from(test7.usedVariables));
console.log('Errors:', test7.errors);
console.log('Valid:', test7.valid);
console.log('');

// Test 8: Combined AI + pairedItem
console.log('Test 8: Combined $fromAI() + pairedItem');
const test8 = ExpressionValidator.validateExpression(
  '{{ $fromAI("AI Agent").results[$item(0).index] }}',
  {
    availableNodes: ['AI Agent'],
    hasInputData: true,
    currentNodeName: 'Code',
    isInLoop: false
  }
);
console.log('Variables used:', Array.from(test8.usedVariables));
console.log('Errors:', test8.errors);
console.log('Warnings:', test8.warnings);
console.log('Valid:', test8.valid);
console.log('');

console.log('✅ All tests completed!');
