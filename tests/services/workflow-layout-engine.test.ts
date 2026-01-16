import { describe, it, expect } from 'vitest';
import { WorkflowLayoutEngine, GroupColor } from '../../src/services/workflow-layout-engine';

describe('WorkflowLayoutEngine', () => {
  const engine = new WorkflowLayoutEngine();

  describe('groupNodes', () => {
    it('should group trigger nodes correctly', () => {
      const nodes = [
        {
          id: '1',
          name: 'Webhook',
          type: 'n8n-nodes-base.webhook',
          position: [0, 0] as [number, number]
        },
        {
          id: '2',
          name: 'HTTP Request',
          type: 'n8n-nodes-base.httpRequest',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);

      expect(groups.length).toBeGreaterThan(0);
      const triggerGroup = groups.find(g => g.name === 'Data Input');
      expect(triggerGroup).toBeDefined();
      expect(triggerGroup?.nodes).toHaveLength(1);
      expect(triggerGroup?.nodes[0].type).toContain('webhook');
      expect(triggerGroup?.color).toBe(GroupColor.Blue);
    });

    it('should group condition nodes correctly', () => {
      const nodes = [
        {
          id: '1',
          name: 'IF',
          type: 'n8n-nodes-base.if',
          position: [0, 0] as [number, number]
        },
        {
          id: '2',
          name: 'Switch',
          type: 'n8n-nodes-base.switch',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);

      const conditionGroup = groups.find(g => g.name === 'Conditional Logic');
      expect(conditionGroup).toBeDefined();
      expect(conditionGroup?.nodes).toHaveLength(2);
      expect(conditionGroup?.color).toBe(GroupColor.Orange);
    });

    it('should group notification nodes correctly', () => {
      const nodes = [
        {
          id: '1',
          name: 'Slack',
          type: 'n8n-nodes-base.slack',
          position: [0, 0] as [number, number]
        },
        {
          id: '2',
          name: 'Discord',
          type: 'n8n-nodes-base.discord',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);

      const notificationGroup = groups.find(g => g.name === 'Notifications');
      expect(notificationGroup).toBeDefined();
      expect(notificationGroup?.nodes).toHaveLength(2);
      expect(notificationGroup?.color).toBe(GroupColor.Green);
    });

    it('should handle mixed node types', () => {
      const nodes = [
        {
          id: '1',
          name: 'Webhook',
          type: 'n8n-nodes-base.webhook',
          position: [0, 0] as [number, number]
        },
        {
          id: '2',
          name: 'IF',
          type: 'n8n-nodes-base.if',
          position: [0, 0] as [number, number]
        },
        {
          id: '3',
          name: 'Slack',
          type: 'n8n-nodes-base.slack',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);

      expect(groups.length).toBeGreaterThanOrEqual(3);
      expect(groups.find(g => g.name === 'Data Input')).toBeDefined();
      expect(groups.find(g => g.name === 'Conditional Logic')).toBeDefined();
      expect(groups.find(g => g.name === 'Notifications')).toBeDefined();
    });
  });

  describe('applyLayout', () => {
    it('should create sticky notes for each group', () => {
      const nodes = [
        {
          id: '1',
          name: 'Webhook',
          type: 'n8n-nodes-base.webhook',
          position: [0, 0] as [number, number]
        },
        {
          id: '2',
          name: 'Slack',
          type: 'n8n-nodes-base.slack',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);
      const { nodes: layoutNodes, stickyNotes } = engine.applyLayout(groups);

      expect(stickyNotes.length).toBeGreaterThan(0);
      expect(stickyNotes[0].type).toBe('n8n-nodes-base.stickyNote');
      expect(stickyNotes[0].parameters.content).toContain('##');
      expect(stickyNotes[0].parameters.height).toBe(160);
      expect(stickyNotes[0].parameters.width).toBe(400);
    });

    it('should position nodes with proper spacing', () => {
      const nodes = [
        {
          id: '1',
          name: 'Webhook',
          type: 'n8n-nodes-base.webhook',
          position: [0, 0] as [number, number]
        },
        {
          id: '2',
          name: 'HTTP',
          type: 'n8n-nodes-base.httpRequest',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);
      const { nodes: layoutNodes } = engine.applyLayout(groups);

      expect(layoutNodes.length).toBe(2);

      // Check that positions are set
      layoutNodes.forEach(node => {
        expect(node.position).toBeDefined();
        expect(node.position[0]).toBeGreaterThanOrEqual(0);
        expect(node.position[1]).toBeGreaterThanOrEqual(0);
      });

      // Check horizontal spacing between nodes in same group
      if (layoutNodes.length > 1) {
        const xDiff = Math.abs(layoutNodes[1].position[0] - layoutNodes[0].position[0]);
        expect(xDiff).toBeGreaterThan(0);
      }
    });

    it('should snap positions to grid', () => {
      const nodes = [
        {
          id: '1',
          name: 'Webhook',
          type: 'n8n-nodes-base.webhook',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);
      const { nodes: layoutNodes } = engine.applyLayout(groups);

      // Positions should be divisible by 20 (grid size)
      layoutNodes.forEach(node => {
        expect(node.position[0] % 20).toBe(0);
        expect(node.position[1] % 20).toBe(0);
      });
    });

    it('should handle multiple groups with vertical spacing', () => {
      const nodes = [
        {
          id: '1',
          name: 'Webhook',
          type: 'n8n-nodes-base.webhook',
          position: [0, 0] as [number, number]
        },
        {
          id: '2',
          name: 'IF',
          type: 'n8n-nodes-base.if',
          position: [0, 0] as [number, number]
        },
        {
          id: '3',
          name: 'Slack',
          type: 'n8n-nodes-base.slack',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);
      const { nodes: layoutNodes, stickyNotes } = engine.applyLayout(groups);

      // Should have sticky notes for multiple groups
      expect(stickyNotes.length).toBeGreaterThanOrEqual(2);

      // Y positions should increase for each group
      const yPositions = stickyNotes.map(s => s.position[1]);
      for (let i = 1; i < yPositions.length; i++) {
        expect(yPositions[i]).toBeGreaterThan(yPositions[i - 1]);
      }
    });
  });

  describe('sticky note content', () => {
    it('should include emoji icons in content', () => {
      const nodes = [
        {
          id: '1',
          name: 'Webhook',
          type: 'n8n-nodes-base.webhook',
          position: [0, 0] as [number, number]
        }
      ];

      const groups = engine.groupNodes(nodes);
      const { stickyNotes } = engine.applyLayout(groups);

      expect(stickyNotes[0].parameters.content).toMatch(/[📥🔄✅📤🔔❌]/);
    });

    it('should use correct color for each group type', () => {
      const testCases = [
        { type: 'n8n-nodes-base.webhook', expectedColor: GroupColor.Blue },
        { type: 'n8n-nodes-base.if', expectedColor: GroupColor.Orange },
        { type: 'n8n-nodes-base.slack', expectedColor: GroupColor.Green },
        { type: 'n8n-nodes-base.set', expectedColor: GroupColor.Purple }
      ];

      testCases.forEach(({ type, expectedColor }) => {
        const nodes = [{
          id: '1',
          name: 'Test',
          type,
          position: [0, 0] as [number, number]
        }];

        const groups = engine.groupNodes(nodes);
        const { stickyNotes } = engine.applyLayout(groups);

        if (stickyNotes.length > 0) {
          expect(stickyNotes[0].parameters.color).toBe(expectedColor);
        }
      });
    });
  });
});
