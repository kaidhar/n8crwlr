import { describe, it, expect } from 'vitest';
import { NodeParameterFixer } from '@/services/node-parameter-fixer';

describe('NodeParameterFixer - IF Node Enhanced Validation', () => {
  const fixer = new NodeParameterFixer();

  describe('fixIfNode - Basic Structure', () => {
    it('should create default conditions when completely missing', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {}
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters).toHaveProperty('conditions');
      expect(nodes[0].parameters.conditions).toHaveProperty('conditions');
      expect(nodes[0].parameters.conditions).toHaveProperty('combinator');
      expect(nodes[0].parameters.conditions).toHaveProperty('options');
      expect(Array.isArray(nodes[0].parameters.conditions.conditions)).toBe(true);
    });

    it('should add combinator if missing', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              {
                id: 'c1',
                leftValue: '={{ $json.test }}',
                operator: { type: 'boolean', operation: 'true' }
              }
            ]
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.combinator).toBe('and');
    });

    it('should add options if missing', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [{ id: 'c1', leftValue: 'test' }],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.options).toBeDefined();
      expect(nodes[0].parameters.conditions.options).toHaveProperty('caseSensitive');
      expect(nodes[0].parameters.conditions.options).toHaveProperty('typeValidation');
    });
  });

  describe('fixIfNode - Conditions Array', () => {
    it('should fix empty conditions array', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.conditions.length).toBeGreaterThan(0);
    });

    it('should add missing condition IDs', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              {
                leftValue: '={{ $json.age }}',
                rightValue: 18,
                operator: { type: 'number', operation: 'largerEqual' }
              },
              {
                leftValue: '={{ $json.status }}',
                rightValue: 'active',
                operator: { type: 'string', operation: 'equals' }
              }
            ],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.conditions[0].id).toBe('condition_1');
      expect(nodes[0].parameters.conditions.conditions[1].id).toBe('condition_2');
    });

    it('should add missing operators', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              {
                id: 'c1',
                leftValue: '={{ $json.test }}'
                // missing operator
              }
            ],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.conditions[0].operator).toBeDefined();
      expect(nodes[0].parameters.conditions.conditions[0].operator.type).toBeDefined();
      expect(nodes[0].parameters.conditions.conditions[0].operator.operation).toBeDefined();
    });

    it('should add missing leftValue', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              {
                id: 'c1',
                operator: { type: 'boolean', operation: 'true' }
                // missing leftValue
              }
            ],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.conditions[0].leftValue).toBeDefined();
    });
  });

  describe('fixIfNode - Combinator Validation', () => {
    it('should accept valid "and" combinator', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              { id: 'c1', leftValue: 'test', operator: { type: 'boolean', operation: 'true' } }
            ],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      // Should not create issues for valid combinator
      expect(nodes[0].parameters.conditions.combinator).toBe('and');
    });

    it('should accept valid "or" combinator', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              { id: 'c1', leftValue: 'test', operator: { type: 'boolean', operation: 'true' } }
            ],
            combinator: 'or'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(nodes[0].parameters.conditions.combinator).toBe('or');
    });

    it('should fix invalid combinator', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              { id: 'c1', leftValue: 'test', operator: { type: 'boolean', operation: 'true' } }
            ],
            combinator: 'xor' as any // Invalid combinator
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.combinator).toBe('and'); // Should default to 'and'
    });
  });

  describe('fixIfNode - Operator Validation', () => {
    it('should detect invalid operator type', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              {
                id: 'c1',
                leftValue: 'test',
                operator: {
                  type: 'invalid_type',
                  operation: 'equals'
                }
              }
            ],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      // Should report issue with invalid operator type
      const nodeResult = result.details.find(d => d.nodeId === 'if-1');
      expect(nodeResult).toBeDefined();
      expect(nodeResult!.issues.length).toBeGreaterThan(0);
      expect(nodeResult!.issues.some(i => i.includes('invalid operator type'))).toBe(true);
    });

    it('should accept all valid operator types', () => {
      const validTypes = ['string', 'number', 'boolean', 'dateTime', 'array', 'object'];

      validTypes.forEach(type => {
        const nodes = [{
          id: `if-${type}`,
          name: 'IF',
          type: 'n8n-nodes-base.if',
          typeVersion: 2,
          position: [0, 0] as [number, number],
          parameters: {
            conditions: {
              conditions: [
                {
                  id: 'c1',
                  leftValue: 'test',
                  operator: { type, operation: 'equals' }
                }
              ],
              combinator: 'and'
            }
          }
        }];

        const result = fixer.validateAndFixNodes(nodes);
        const nodeResult = result.details.find(d => d.nodeId === `if-${type}`);

        // Should not report issues for valid operator types
        if (nodeResult) {
          expect(nodeResult.issues.filter(i => i.includes('invalid operator type')).length).toBe(0);
        }
      });
    });

    it('should add missing operation in operator', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              {
                id: 'c1',
                leftValue: 'test',
                operator: {
                  type: 'string'
                  // missing operation
                }
              }
            ],
            combinator: 'and'
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);
      expect(nodes[0].parameters.conditions.conditions[0].operator.operation).toBe('equals');
    });
  });

  describe('fixIfNode - Complex Scenarios', () => {
    it('should handle multiple conditions with different issues', () => {
      const nodes = [{
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            conditions: [
              {
                // Missing id, leftValue, operator
              },
              {
                id: 'c2',
                leftValue: '={{ $json.age }}',
                // Missing operator
              },
              {
                // Missing id
                leftValue: '={{ $json.status }}',
                operator: { type: 'string' } // Missing operation
              }
            ]
            // Missing combinator
          }
        }
      }];

      const result = fixer.validateAndFixNodes(nodes);

      expect(result.fixedNodes).toBeGreaterThan(0);

      // Check all conditions were fixed
      const conditions = nodes[0].parameters.conditions.conditions;
      expect(conditions.length).toBe(3);

      // All conditions should have required fields
      conditions.forEach((condition: any, index: number) => {
        expect(condition.id).toBeDefined();
        expect(condition.leftValue).toBeDefined();
        expect(condition.operator).toBeDefined();
        expect(condition.operator.type).toBeDefined();
        expect(condition.operator.operation).toBeDefined();
      });

      // Combinator should be added
      expect(nodes[0].parameters.conditions.combinator).toBe('and');
    });

    it('should preserve valid configuration', () => {
      const validConfig = {
        id: 'if-1',
        name: 'IF',
        type: 'n8n-nodes-base.if',
        typeVersion: 2,
        position: [0, 0] as [number, number],
        parameters: {
          conditions: {
            options: {
              caseSensitive: true,
              leftValue: '',
              typeValidation: 'strict'
            },
            conditions: [
              {
                id: 'condition-1',
                leftValue: '={{ $json.age }}',
                rightValue: 18,
                operator: {
                  type: 'number',
                  operation: 'largerEqual'
                }
              }
            ],
            combinator: 'and'
          }
        }
      };

      const nodes = [JSON.parse(JSON.stringify(validConfig))]; // Deep clone

      const result = fixer.validateAndFixNodes(nodes);

      // Should recognize it as valid (might still count as "fixed" if normalizing, but structure should be preserved)
      expect(nodes[0].parameters.conditions.combinator).toBe('and');
      expect(nodes[0].parameters.conditions.conditions[0].id).toBe('condition-1');
      expect(nodes[0].parameters.conditions.conditions[0].operator.type).toBe('number');
      expect(nodes[0].parameters.conditions.conditions[0].operator.operation).toBe('largerEqual');
    });
  });
});
