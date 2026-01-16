/**
 * Test script for Error Handling Validation (Phase 1.5A)
 * Tests Error Trigger usage and error propagation analysis
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { NodeRepository } from '../src/database/node-repository';
import { EnhancedConfigValidator } from '../src/services/enhanced-config-validator';
import { WorkflowValidator, WorkflowJson } from '../src/services/workflow-validator';

const DB_PATH = process.env.NODE_DB_PATH || './data/n8n-nodes.db';

async function testErrorTriggerValidation() {
  console.log('\n🧪 Test 1: Error Trigger Validation\n');

  const db = await createDatabaseAdapter(DB_PATH);
  const nodeRepository = new NodeRepository(db);
  const validator = new WorkflowValidator(nodeRepository, EnhancedConfigValidator);

  // Test 1: Workflow with properly configured Error Trigger
  const validErrorTrigger: WorkflowJson = {
    name: 'Valid Error Trigger Workflow',
    nodes: [
      {
        id: '1',
        name: 'HTTP Request',
        type: 'n8n-nodes-base.httpRequest',
        position: [0, 0],
        parameters: {}
      },
      {
        id: '2',
        name: 'Error Trigger',
        type: 'n8n-nodes-base.errorTrigger',
        position: [200, 200],
        parameters: {}
      },
      {
        id: '3',
        name: 'Slack Notify',
        type: 'n8n-nodes-base.slack',
        position: [400, 200],
        parameters: {}
      }
    ],
    connections: {
      'HTTP Request': {
        error: [[{ node: 'Error Trigger', type: 'error', index: 0 }]]
      },
      'Error Trigger': {
        main: [[{ node: 'Slack Notify', type: 'main', index: 0 }]]
      }
    }
  };

  const result1 = await validator.validateWorkflow(validErrorTrigger);
  console.log('✓ Test 1.1 - Valid Error Trigger:', result1.valid ? 'PASS' : 'FAIL');
  console.log(`  Errors: ${result1.errors.length}, Warnings: ${result1.warnings.length}`);

  // Test 2: Error Trigger with no outgoing connections
  const disconnectedErrorTrigger: WorkflowJson = {
    name: 'Disconnected Error Trigger',
    nodes: [
      {
        id: '1',
        name: 'HTTP Request',
        type: 'n8n-nodes-base.httpRequest',
        position: [0, 0],
        parameters: {}
      },
      {
        id: '2',
        name: 'Error Trigger',
        type: 'n8n-nodes-base.errorTrigger',
        position: [200, 200],
        parameters: {}
      }
    ],
    connections: {
      'HTTP Request': {
        error: [[{ node: 'Error Trigger', type: 'error', index: 0 }]]
      }
    }
  };

  const result2 = await validator.validateWorkflow(disconnectedErrorTrigger);
  console.log('\n✓ Test 1.2 - Disconnected Error Trigger:',
    result2.warnings.some(w => w.message.includes('no outgoing connections')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 3: Error Trigger receiving main connections (invalid)
  const invalidErrorTrigger: WorkflowJson = {
    name: 'Invalid Error Trigger Connection',
    nodes: [
      {
        id: '1',
        name: 'HTTP Request',
        type: 'n8n-nodes-base.httpRequest',
        position: [0, 0],
        parameters: {}
      },
      {
        id: '2',
        name: 'Error Trigger',
        type: 'n8n-nodes-base.errorTrigger',
        position: [200, 0],
        parameters: {}
      }
    ],
    connections: {
      'HTTP Request': {
        main: [[{ node: 'Error Trigger', type: 'main', index: 0 }]]
      }
    }
  };

  const result3 = await validator.validateWorkflow(invalidErrorTrigger);
  console.log('\n✓ Test 1.3 - Error Trigger receiving main connections:',
    result3.errors.some(e => e.message.includes('should only receive error connections')) ? 'PASS (error)' : 'FAIL'
  );

  // Test 4: Multiple Error Triggers
  const multipleErrorTriggers: WorkflowJson = {
    name: 'Multiple Error Triggers',
    nodes: [
      {
        id: '1',
        name: 'Error Trigger 1',
        type: 'n8n-nodes-base.errorTrigger',
        position: [0, 0],
        parameters: {}
      },
      {
        id: '2',
        name: 'Error Trigger 2',
        type: 'n8n-nodes-base.errorTrigger',
        position: [200, 0],
        parameters: {}
      }
    ],
    connections: {}
  };

  const result4 = await validator.validateWorkflow(multipleErrorTriggers);
  console.log('\n✓ Test 1.4 - Multiple Error Triggers:',
    result4.warnings.some(w => w.message.includes('Usually one is sufficient')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 5: No Error Trigger but many error outputs
  const noErrorTrigger: WorkflowJson = {
    name: 'No Error Trigger',
    nodes: [
      { id: '1', name: 'Node1', type: 'n8n-nodes-base.httpRequest', position: [0, 0], parameters: {} },
      { id: '2', name: 'Node2', type: 'n8n-nodes-base.httpRequest', position: [200, 0], parameters: {} },
      { id: '3', name: 'Node3', type: 'n8n-nodes-base.httpRequest', position: [400, 0], parameters: {} },
      { id: '4', name: 'Node4', type: 'n8n-nodes-base.httpRequest', position: [600, 0], parameters: {} },
      { id: '5', name: 'ErrorHandler', type: 'n8n-nodes-base.slack', position: [800, 0], parameters: {} }
    ],
    connections: {
      'Node1': { error: [[{ node: 'ErrorHandler', type: 'error', index: 0 }]] },
      'Node2': { error: [[{ node: 'ErrorHandler', type: 'error', index: 0 }]] },
      'Node3': { error: [[{ node: 'ErrorHandler', type: 'error', index: 0 }]] },
      'Node4': { error: [[{ node: 'ErrorHandler', type: 'error', index: 0 }]] }
    }
  };

  const result5 = await validator.validateWorkflow(noErrorTrigger);
  console.log('\n✓ Test 1.5 - Many error outputs without Error Trigger:',
    result5.suggestions.some(s => s.includes('Consider adding an Error Trigger')) ? 'PASS (suggested)' : 'FAIL'
  );

  db.close();
}

async function testErrorPropagation() {
  console.log('\n\n🧪 Test 2: Error Propagation Analysis\n');

  const db = await createDatabaseAdapter(DB_PATH);
  const nodeRepository = new NodeRepository(db);
  const validator = new WorkflowValidator(nodeRepository, EnhancedConfigValidator);

  // Test 1: Complex error chain
  const complexErrorChain: WorkflowJson = {
    name: 'Complex Error Chain',
    nodes: [
      { id: '1', name: 'API Call', type: 'n8n-nodes-base.httpRequest', position: [0, 0], parameters: {} },
      { id: '2', name: 'Error Logger', type: 'n8n-nodes-base.set', position: [200, 200], parameters: {} },
      { id: '3', name: 'Error Formatter', type: 'n8n-nodes-base.set', position: [400, 200], parameters: {} },
      { id: '4', name: 'Slack Notify', type: 'n8n-nodes-base.slack', position: [600, 200], parameters: {} },
      { id: '5', name: 'Email Notify', type: 'n8n-nodes-base.emailSend', position: [800, 200], parameters: {} }
    ],
    connections: {
      'API Call': {
        error: [[{ node: 'Error Logger', type: 'error', index: 0 }]]
      },
      'Error Logger': {
        main: [[{ node: 'Error Formatter', type: 'main', index: 0 }]]
      },
      'Error Formatter': {
        main: [[{ node: 'Slack Notify', type: 'main', index: 0 }]]
      },
      'Slack Notify': {
        main: [[{ node: 'Email Notify', type: 'main', index: 0 }]]
      }
    }
  };

  const result1 = await validator.validateWorkflow(complexErrorChain);
  console.log('✓ Test 2.1 - Complex error chain (4+ nodes):',
    result1.warnings.some(w => w.message.includes('complex error handling chain')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 2: Orphaned error handler
  const orphanedErrorHandler: WorkflowJson = {
    name: 'Orphaned Error Handler',
    nodes: [
      { id: '1', name: 'HTTP Request', type: 'n8n-nodes-base.httpRequest', position: [0, 0], parameters: {} },
      { id: '2', name: 'Error Handler', type: 'n8n-nodes-base.slack', position: [200, 200], parameters: {} }
    ],
    connections: {}
  };

  const result2 = await validator.validateWorkflow(orphanedErrorHandler);
  console.log('\n✓ Test 2.2 - Orphaned error handler:',
    result2.warnings.some(w => w.message.includes('not connected to any error outputs')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 3: Poor error coverage
  const poorErrorCoverage: WorkflowJson = {
    name: 'Poor Error Coverage',
    nodes: [
      { id: '1', name: 'Node1', type: 'n8n-nodes-base.httpRequest', position: [0, 0], parameters: {} },
      { id: '2', name: 'Node2', type: 'n8n-nodes-base.httpRequest', position: [200, 0], parameters: {} },
      { id: '3', name: 'Node3', type: 'n8n-nodes-base.httpRequest', position: [400, 0], parameters: {} },
      { id: '4', name: 'Node4', type: 'n8n-nodes-base.httpRequest', position: [600, 0], parameters: {} },
      { id: '5', name: 'Node5', type: 'n8n-nodes-base.httpRequest', position: [800, 0], parameters: {} },
      { id: '6', name: 'Node6', type: 'n8n-nodes-base.httpRequest', position: [1000, 0], parameters: {} },
      { id: '7', name: 'Node7', type: 'n8n-nodes-base.httpRequest', position: [1200, 0], parameters: {} },
      { id: '8', name: 'Node8', type: 'n8n-nodes-base.httpRequest', position: [1400, 0], parameters: {} }
    ],
    connections: {}
  };

  const result3 = await validator.validateWorkflow(poorErrorCoverage);
  console.log('\n✓ Test 2.3 - Poor error coverage (70%+ without handling):',
    result3.suggestions.some(s => s.includes('lack error handling')) ? 'PASS (suggested)' : 'FAIL'
  );

  // Test 4: Dead-end error path
  const deadEndErrorPath: WorkflowJson = {
    name: 'Dead-end Error Path',
    nodes: [
      { id: '1', name: 'API Call', type: 'n8n-nodes-base.httpRequest', position: [0, 0], parameters: {} },
      { id: '2', name: 'Error Logger', type: 'n8n-nodes-base.set', position: [200, 200], parameters: {} }
    ],
    connections: {
      'API Call': {
        error: [[{ node: 'Error Logger', type: 'error', index: 0 }]]
      }
    }
  };

  const result4 = await validator.validateWorkflow(deadEndErrorPath);
  console.log('\n✓ Test 2.4 - Dead-end error path:',
    result4.suggestions.some(s => s.includes('has no outgoing connections')) ? 'PASS (suggested)' : 'FAIL'
  );

  // Test 5: Good error handling
  const goodErrorHandling: WorkflowJson = {
    name: 'Good Error Handling',
    nodes: [
      {
        id: '1',
        name: 'API Call',
        type: 'n8n-nodes-base.httpRequest',
        position: [0, 0],
        parameters: {},
        onError: 'continueErrorOutput'
      },
      {
        id: '2',
        name: 'Process',
        type: 'n8n-nodes-base.set',
        position: [200, 0],
        parameters: {},
        retryOnFail: true
      }
    ],
    connections: {}
  };

  const result5 = await validator.validateWorkflow(goodErrorHandling);
  console.log('\n✓ Test 2.5 - Good error handling:', result5.valid ? 'PASS' : 'FAIL');
  console.log(`  Errors: ${result5.errors.length}, Warnings: ${result5.warnings.length}`);

  db.close();
}

async function runTests() {
  console.log('🚀 Testing Error Handling Validation (Phase 1.5A)\n');
  console.log('═'.repeat(60));

  try {
    await testErrorTriggerValidation();
    await testErrorPropagation();

    console.log('\n' + '═'.repeat(60));
    console.log('✅ All tests completed successfully!');
  } catch (error) {
    console.error('\n❌ Test failed:', error);
    process.exit(1);
  }
}

runTests();
