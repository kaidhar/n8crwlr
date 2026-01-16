/**
 * Test script for Static Data and Pin Data validation
 * Tests the new validation features added in Phase 1.4
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { NodeRepository } from '../src/database/node-repository';
import { EnhancedConfigValidator } from '../src/services/enhanced-config-validator';
import { WorkflowValidator, WorkflowJson } from '../src/services/workflow-validator';

const DB_PATH = process.env.NODE_DB_PATH || './data/n8n-nodes.db';

async function testStaticDataValidation() {
  console.log('\n🧪 Test 1: Static Data Validation\n');

  const db = await createDatabaseAdapter(DB_PATH);
  const nodeRepository = new NodeRepository(db);
  const validator = new WorkflowValidator(nodeRepository, EnhancedConfigValidator);

  // Test 1: Valid static data (small, no issues)
  const validStaticData: WorkflowJson = {
    name: 'Test Workflow',
    nodes: [
      {
        id: '1',
        name: 'Webhook',
        type: 'n8n-nodes-base.webhook',
        position: [0, 0],
        parameters: {}
      }
    ],
    connections: {},
    staticData: {
      counter: 0,
      lastRun: new Date().toISOString()
    }
  };

  const result1 = await validator.validateWorkflow(validStaticData, {
    validateStaticData: true,
    validatePinData: false
  });
  console.log('✓ Test 1.1 - Valid static data:', result1.valid ? 'PASS' : 'FAIL');
  console.log(`  Errors: ${result1.errors.length}, Warnings: ${result1.warnings.length}`);

  // Test 2: Large static data (should warn)
  const largeData = { data: 'x'.repeat(2 * 1024 * 1024) }; // 2MB of data
  const largeStaticData: WorkflowJson = {
    ...validStaticData,
    staticData: largeData
  };

  const result2 = await validator.validateWorkflow(largeStaticData, {
    validateStaticData: true
  });
  console.log('\n✓ Test 1.2 - Large static data (>1MB):',
    result2.warnings.some(w => w.message.includes('large')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 3: Deeply nested static data (should warn)
  let deepData: any = {};
  let current = deepData;
  for (let i = 0; i < 15; i++) {
    current.nested = {};
    current = current.nested;
  }

  const deepStaticData: WorkflowJson = {
    ...validStaticData,
    staticData: deepData
  };

  const result3 = await validator.validateWorkflow(deepStaticData, {
    validateStaticData: true
  });
  console.log('\n✓ Test 1.3 - Deeply nested static data (>10 levels):',
    result3.warnings.some(w => w.message.includes('deeply nested')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 4: Static data with sensitive patterns (should warn)
  const sensitiveStaticData: WorkflowJson = {
    ...validStaticData,
    staticData: {
      apiKey: 'abc123',
      password: 'secret'
    }
  };

  const result4 = await validator.validateWorkflow(sensitiveStaticData, {
    validateStaticData: true
  });
  console.log('\n✓ Test 1.4 - Static data with sensitive patterns:',
    result4.warnings.some(w => w.message.includes('sensitive')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 5: Invalid static data structure (should error)
  const invalidStaticData: any = {
    ...validStaticData,
    staticData: ['not', 'an', 'object'] // Array instead of object
  };

  const result5 = await validator.validateWorkflow(invalidStaticData, {
    validateStaticData: true
  });
  console.log('\n✓ Test 1.5 - Invalid static data structure (array):',
    result5.errors.some(e => e.message.includes('staticData must be an object')) ? 'PASS (error)' : 'FAIL'
  );

  db.close();
}

async function testPinDataValidation() {
  console.log('\n\n🧪 Test 2: Pin Data Validation\n');

  const db = await createDatabaseAdapter(DB_PATH);
  const nodeRepository = new NodeRepository(db);
  const validator = new WorkflowValidator(nodeRepository, EnhancedConfigValidator);

  // Test 1: Valid pin data
  const validPinData: WorkflowJson = {
    name: 'Test Workflow',
    nodes: [
      {
        id: '1',
        name: 'Webhook',
        type: 'n8n-nodes-base.webhook',
        position: [0, 0],
        parameters: {}
      },
      {
        id: '2',
        name: 'Set',
        type: 'n8n-nodes-base.set',
        position: [200, 0],
        parameters: {}
      }
    ],
    connections: {
      'Webhook': {
        main: [[{ node: 'Set', type: 'main', index: 0 }]]
      }
    },
    pinData: {
      'Webhook': [
        {
          json: {
            headers: { 'content-type': 'application/json' },
            body: { test: true }
          }
        }
      ]
    }
  };

  const result1 = await validator.validateWorkflow(validPinData, {
    validatePinData: true,
    validateStaticData: false
  });
  console.log('✓ Test 2.1 - Valid pin data:', result1.valid ? 'PASS' : 'FAIL');
  console.log(`  Errors: ${result1.errors.length}, Warnings: ${result1.warnings.length}`);

  // Test 2: Pin data references missing node (should error)
  const missingNodePinData: WorkflowJson = {
    ...validPinData,
    pinData: {
      'NonExistentNode': [{ json: {} }]
    }
  };

  const result2 = await validator.validateWorkflow(missingNodePinData, {
    validatePinData: true
  });
  console.log('\n✓ Test 2.2 - Pin data references missing node:',
    result2.errors.some(e => e.message.includes('do not exist')) ? 'PASS (error)' : 'FAIL'
  );

  // Test 3: Invalid pin data structure (not array) (should error)
  const invalidPinData: any = {
    ...validPinData,
    pinData: {
      'Webhook': { notAnArray: true }
    }
  };

  const result3 = await validator.validateWorkflow(invalidPinData, {
    validatePinData: true
  });
  console.log('\n✓ Test 2.3 - Invalid pin data structure (not array):',
    result3.errors.some(e => e.message.includes('must be an array')) ? 'PASS (error)' : 'FAIL'
  );

  // Test 4: Pin data entry without json property (should warn)
  const noJsonProperty: WorkflowJson = {
    ...validPinData,
    pinData: {
      'Webhook': [
        { data: 'missing json property' } as any
      ]
    }
  };

  const result4 = await validator.validateWorkflow(noJsonProperty, {
    validatePinData: true
  });
  console.log('\n✓ Test 2.4 - Pin data entry without "json" property:',
    result4.warnings.some(w => w.message.includes('should have "json"')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 5: Large pin data (should warn)
  const largeJsonData = { data: 'x'.repeat(600 * 1024) }; // 600KB
  const largePinData: WorkflowJson = {
    ...validPinData,
    pinData: {
      'Webhook': [{ json: largeJsonData }]
    }
  };

  const result5 = await validator.validateWorkflow(largePinData, {
    validatePinData: true
  });
  console.log('\n✓ Test 2.5 - Large pin data (>500KB):',
    result5.warnings.some(w => w.message.includes('large')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 6: Many pinned nodes (should warn)
  const manyPinnedNodes: WorkflowJson = {
    nodes: [
      { id: '1', name: 'Node1', type: 'n8n-nodes-base.webhook', position: [0, 0], parameters: {} },
      { id: '2', name: 'Node2', type: 'n8n-nodes-base.set', position: [200, 0], parameters: {} },
      { id: '3', name: 'Node3', type: 'n8n-nodes-base.set', position: [400, 0], parameters: {} },
      { id: '4', name: 'Node4', type: 'n8n-nodes-base.set', position: [600, 0], parameters: {} }
    ],
    connections: {},
    pinData: {
      'Node1': [{ json: {} }],
      'Node2': [{ json: {} }],
      'Node3': [{ json: {} }]
    }
  };

  const result6 = await validator.validateWorkflow(manyPinnedNodes, {
    validatePinData: true
  });
  console.log('\n✓ Test 2.6 - Many pinned nodes (>50%):',
    result6.warnings.some(w => w.message.includes('Many nodes have pinned data')) ? 'PASS (warned)' : 'FAIL'
  );

  // Test 7: Empty pin data (should warn)
  const emptyPinData: WorkflowJson = {
    ...validPinData,
    pinData: {}
  };

  const result7 = await validator.validateWorkflow(emptyPinData, {
    validatePinData: true
  });
  console.log('\n✓ Test 2.7 - Empty pin data object:',
    result7.warnings.some(w => w.message.includes('empty')) ? 'PASS (warned)' : 'FAIL'
  );

  db.close();
}

async function testCombinedValidation() {
  console.log('\n\n🧪 Test 3: Combined Static & Pin Data Validation\n');

  const db = await createDatabaseAdapter(DB_PATH);
  const nodeRepository = new NodeRepository(db);
  const validator = new WorkflowValidator(nodeRepository, EnhancedConfigValidator);

  const workflow: WorkflowJson = {
    name: 'Complete Workflow',
    nodes: [
      {
        id: '1',
        name: 'Webhook',
        type: 'n8n-nodes-base.webhook',
        position: [0, 0],
        parameters: {}
      }
    ],
    connections: {},
    staticData: {
      counter: 0
    },
    pinData: {
      'Webhook': [{ json: { test: true } }]
    }
  };

  const result = await validator.validateWorkflow(workflow, {
    validateNodes: true,
    validateConnections: true,
    validateStaticData: true,
    validatePinData: true,
    profile: 'runtime'
  });

  console.log('✓ Test 3.1 - Combined validation:', result.valid ? 'PASS' : 'FAIL');
  console.log(`  Total nodes: ${result.statistics.totalNodes}`);
  console.log(`  Errors: ${result.errors.length}`);
  console.log(`  Warnings: ${result.warnings.length}`);

  if (result.errors.length > 0) {
    console.log('\n  Errors:');
    result.errors.forEach(e => console.log(`    - ${e.message}`));
  }

  if (result.warnings.length > 0) {
    console.log('\n  Warnings:');
    result.warnings.forEach(w => console.log(`    - ${w.message}`));
  }

  db.close();
}

async function runTests() {
  console.log('🚀 Testing Static Data and Pin Data Validation (Phase 1.4)\n');
  console.log('═'.repeat(60));

  try {
    await testStaticDataValidation();
    await testPinDataValidation();
    await testCombinedValidation();

    console.log('\n' + '═'.repeat(60));
    console.log('✅ All tests completed successfully!');
  } catch (error) {
    console.error('\n❌ Test failed:', error);
    process.exit(1);
  }
}

runTests();
