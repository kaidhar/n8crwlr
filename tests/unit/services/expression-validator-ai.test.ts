/**
 * Tests for AI-specific expression validation ($fromAI, pairedItem)
 */

import { describe, it, expect } from 'vitest';
import { ExpressionValidator } from '../../../src/services/expression-validator';

describe('ExpressionValidator - AI Features', () => {
  describe('$fromAI() validation', () => {
    it('should validate basic $fromAI usage', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $fromAI("AI Agent").output }}',
        { availableNodes: ['AI Agent'], hasInputData: true }
      );

      expect(result.usedVariables.has('$fromAI')).toBe(true);
      expect(result.errors).toHaveLength(0);
    });

    it('should error on empty $fromAI parameter', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $fromAI() }}',
        { availableNodes: [], hasInputData: true }
      );

      expect(result.errors).toContain('$fromAI() requires a parameter (node name or expression)');
    });

    it('should warn on deeply nested AI output access', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $fromAI("AI").response.data.items[0].nested.value }}',
        { availableNodes: ['AI'], hasInputData: true }
      );

      expect(result.warnings.some(w => w.includes('may be unstable'))).toBe(true);
    });

    it('should warn about AI output variability', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $fromAI("AI").output.result }}',
        { availableNodes: ['AI'], hasInputData: true }
      );

      expect(result.warnings.some(w => w.includes('structure may vary'))).toBe(true);
    });

    it('should handle $fromAI with array access', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $fromAI("AI")[0].value }}',
        { availableNodes: ['AI'], hasInputData: true }
      );

      expect(result.usedVariables.has('$fromAI')).toBe(true);
      expect(result.valid).toBe(true);
    });
  });

  describe('pairedItem ($item) validation', () => {
    it('should validate basic pairedItem usage in Code node', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $item(0) }}',
        {
          availableNodes: [],
          hasInputData: true,
          currentNodeName: 'Code',
          isInLoop: false
        }
      );

      expect(result.usedVariables.has('$item')).toBe(true);
      expect(result.errors).toHaveLength(0);
    });

    it('should validate pairedItem with run index', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $item(0, 1) }}',
        {
          availableNodes: [],
          hasInputData: true,
          currentNodeName: 'Code',
          isInLoop: false
        }
      );

      expect(result.usedVariables.has('$item')).toBe(true);
      expect(result.errors).toHaveLength(0);
    });

    it('should warn when pairedItem used outside Code/loop context', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $item(0) }}',
        {
          availableNodes: [],
          hasInputData: true,
          currentNodeName: 'Set',
          isInLoop: false
        }
      );

      expect(result.warnings.some(w => w.includes('Code nodes or loop contexts'))).toBe(true);
    });

    it('should error on negative item index', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $item(-1) }}',
        {
          availableNodes: [],
          hasInputData: true,
          currentNodeName: 'Code',
          isInLoop: false
        }
      );

      expect(result.errors.some(e => e.includes('item index must be non-negative'))).toBe(true);
    });

    it('should error on negative run index', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $item(0, -1) }}',
        {
          availableNodes: [],
          hasInputData: true,
          currentNodeName: 'Code',
          isInLoop: false
        }
      );

      expect(result.errors.some(e => e.includes('run index must be non-negative'))).toBe(true);
    });

    it('should allow pairedItem in loop context', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $item(0) }}',
        {
          availableNodes: [],
          hasInputData: true,
          currentNodeName: 'Set',
          isInLoop: true
        }
      );

      expect(result.warnings).not.toContain(
        expect.stringContaining('Code nodes or loop contexts')
      );
    });
  });

  describe('Combined AI workflow patterns', () => {
    it('should validate AI output used with pairedItem', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $fromAI("AI Agent").results[$item(0).index] }}',
        {
          availableNodes: ['AI Agent'],
          hasInputData: true,
          currentNodeName: 'Code',
          isInLoop: false
        }
      );

      expect(result.usedVariables.has('$fromAI')).toBe(true);
      expect(result.usedVariables.has('$item')).toBe(true);
      expect(result.valid).toBe(true);
    });

    it('should validate complex AI workflow expression', () => {
      const result = ExpressionValidator.validateExpression(
        '{{ $fromAI("OpenAI").choices[0].message.content }}',
        {
          availableNodes: ['OpenAI'],
          hasInputData: true
        }
      );

      expect(result.usedVariables.has('$fromAI')).toBe(true);
      // Should warn about nested access depth
      expect(result.warnings.length).toBeGreaterThan(0);
    });
  });
});
