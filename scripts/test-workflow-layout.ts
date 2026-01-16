/**
 * Test script for Workflow Layout Engine
 * Demonstrates automatic sticky note generation and professional layout
 */

import { WorkflowLayoutEngine } from '../src/services/workflow-layout-engine';

// Sample workflow nodes
const sampleNodes = [
  {
    id: 'webhook-1',
    name: 'Webhook',
    type: 'n8n-nodes-base.webhook',
    position: [0, 0] as [number, number],
    parameters: {
      path: 'subscription-tracker',
      method: 'POST'
    }
  },
  {
    id: 'if-1',
    name: 'Check Action',
    type: 'n8n-nodes-base.if',
    position: [0, 0] as [number, number],
    parameters: {
      conditions: {
        conditions: [{
          leftValue: '={{ $json.action }}',
          rightValue: 'add',
          operator: { type: 'string', operation: 'equals' }
        }]
      }
    }
  },
  {
    id: 'set-1',
    name: 'Format Data',
    type: 'n8n-nodes-base.set',
    position: [0, 0] as [number, number],
    parameters: {}
  },
  {
    id: 'googlesheets-1',
    name: 'Add to Sheet',
    type: 'n8n-nodes-base.googleSheets',
    position: [0, 0] as [number, number],
    parameters: {
      operation: 'append',
      sheetName: 'Subscriptions'
    }
  },
  {
    id: 'slack-1',
    name: 'Send Confirmation',
    type: 'n8n-nodes-base.slack',
    position: [0, 0] as [number, number],
    parameters: {
      channel: '#subscriptions',
      text: 'Subscription added!'
    }
  }
];

async function testLayoutEngine() {
  console.log('🧪 Testing Workflow Layout Engine\n');
  console.log('=' .repeat(60));

  const engine = new WorkflowLayoutEngine();

  // Test 1: Group nodes
  console.log('\n📊 Test 1: Grouping Nodes');
  console.log('-'.repeat(60));
  const groups = engine.groupNodes(sampleNodes);
  console.log(`Found ${groups.length} groups:`);
  groups.forEach((group, i) => {
    console.log(`  ${i + 1}. ${group.name} (color: ${group.color})`);
    console.log(`     Nodes: ${group.nodes.map(n => n.name).join(', ')}`);
    console.log(`     Description: ${group.description}`);
  });

  // Test 2: Apply layout
  console.log('\n\n📐 Test 2: Applying Layout');
  console.log('-'.repeat(60));
  const { nodes, stickyNotes } = engine.applyLayout(groups);
  console.log(`Generated ${stickyNotes.length} sticky notes`);
  console.log(`Positioned ${nodes.length} nodes`);

  // Test 3: Show sticky note details
  console.log('\n\n📝 Test 3: Sticky Note Details');
  console.log('-'.repeat(60));
  stickyNotes.forEach((sticky, i) => {
    console.log(`\nSticky Note ${i + 1}:`);
    console.log(`  Type: ${sticky.type}`);
    console.log(`  Position: [${sticky.position[0]}, ${sticky.position[1]}]`);
    console.log(`  Size: ${sticky.parameters.width}x${sticky.parameters.height}`);
    console.log(`  Color: ${sticky.parameters.color}`);
    console.log(`  Content:`);
    const contentLines = sticky.parameters.content.split('\n');
    contentLines.forEach((line: string) => console.log(`    ${line}`));
  });

  // Test 4: Show node positions
  console.log('\n\n📍 Test 4: Node Positions');
  console.log('-'.repeat(60));
  nodes.forEach(node => {
    console.log(`  ${node.name.padEnd(20)} [${node.position[0]}, ${node.position[1]}]`);
  });

  // Test 5: Generate complete workflow JSON
  console.log('\n\n📄 Test 5: Complete Workflow JSON');
  console.log('-'.repeat(60));
  const workflow = {
    name: 'Subscription Tracker with Auto-Layout',
    nodes: [...stickyNotes, ...nodes],
    connections: {},
    active: false,
    settings: {
      executionOrder: 'v1'
    }
  };

  console.log(JSON.stringify(workflow, null, 2));

  console.log('\n' + '='.repeat(60));
  console.log('✅ All tests completed successfully!');
  console.log('='.repeat(60));
}

testLayoutEngine().catch(error => {
  console.error('❌ Test failed:', error);
  process.exit(1);
});
