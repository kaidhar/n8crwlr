#!/usr/bin/env node
/**
 * Test Error Handling Templates
 *
 * Verifies that all error handling templates are correctly stored and searchable.
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateRepository } from '../src/templates/template-repository';

async function testErrorTemplates() {
  console.log('🧪 Testing Error Handling Templates\n');
  console.log('='.repeat(60));

  const db = await createDatabaseAdapter('./data/nodes.db');
  const repo = new TemplateRepository(db);

  let passCount = 0;
  let failCount = 0;

  // Test 1: Verify all templates exist
  console.log('\n📋 Test 1: Verify Template Count');
  const templates = repo.getAllTemplates(10, 0, 'name');
  if (templates.length >= 5) {
    console.log(`✅ PASS: Found ${templates.length} templates (expected at least 5)`);
    passCount++;
  } else {
    console.log(`❌ FAIL: Found ${templates.length} templates (expected at least 5)`);
    failCount++;
  }

  // Test 2: Verify each template has required fields
  console.log('\n📋 Test 2: Verify Template Structure');
  const requiredFields = ['name', 'source', 'complexity', 'node_count', 'tags', 'workflow_hash'];
  let structurePass = true;

  templates.forEach(t => {
    for (const field of requiredFields) {
      if (!t[field]) {
        console.log(`❌ Template ${t.name} missing field: ${field}`);
        structurePass = false;
      }
    }
  });

  if (structurePass) {
    console.log('✅ PASS: All templates have required fields');
    passCount++;
  } else {
    console.log('❌ FAIL: Some templates missing required fields');
    failCount++;
  }

  // Test 3: Verify workflow JSON is valid
  console.log('\n📋 Test 3: Verify Workflow JSON');
  let jsonPass = true;

  templates.forEach(t => {
    try {
      const workflow = JSON.parse(t.workflow_json || '{}');
      if (!workflow.nodes || !Array.isArray(workflow.nodes)) {
        console.log(`❌ Template ${t.name} has invalid workflow structure`);
        jsonPass = false;
      }
    } catch (e) {
      console.log(`❌ Template ${t.name} has invalid JSON`);
      jsonPass = false;
    }
  });

  if (jsonPass) {
    console.log('✅ PASS: All templates have valid workflow JSON');
    passCount++;
  } else {
    console.log('❌ FAIL: Some templates have invalid workflow JSON');
    failCount++;
  }

  // Test 4: Verify node counts match
  console.log('\n📋 Test 4: Verify Node Counts');
  let nodeCountPass = true;

  templates.forEach(t => {
    try {
      const workflow = JSON.parse(t.workflow_json || '{}');
      const actualCount = workflow.nodes?.length || 0;
      if (actualCount !== t.node_count) {
        console.log(`❌ Template ${t.name}: stored count ${t.node_count} != actual count ${actualCount}`);
        nodeCountPass = false;
      }
    } catch (e) {
      console.log(`❌ Template ${t.name} failed node count check`);
      nodeCountPass = false;
    }
  });

  if (nodeCountPass) {
    console.log('✅ PASS: All node counts are accurate');
    passCount++;
  } else {
    console.log('❌ FAIL: Some node counts are inaccurate');
    failCount++;
  }

  // Test 5: Verify templates are searchable
  console.log('\n📋 Test 5: Verify Search Functionality');
  const searches = [
    { query: 'retry', expectedMin: 1 },
    { query: 'circuit', expectedMin: 1 },
    { query: 'notification', expectedMin: 1 },
    { query: 'degradation', expectedMin: 1 }
  ];

  let searchPass = true;
  for (const search of searches) {
    const results = repo.searchTemplates(search.query, 10, 0);
    if (results.length >= search.expectedMin) {
      console.log(`✅ Search "${search.query}": found ${results.length} results`);
    } else {
      console.log(`❌ Search "${search.query}": found ${results.length}, expected at least ${search.expectedMin}`);
      searchPass = false;
    }
  }

  if (searchPass) {
    console.log('✅ PASS: All searches returned results');
    passCount++;
  } else {
    console.log('❌ FAIL: Some searches failed');
    failCount++;
  }

  // Test 6: Verify complexity levels
  console.log('\n📋 Test 6: Verify Complexity Levels');
  const complexityCount = {
    moderate: 0,
    advanced: 0
  };

  templates.forEach(t => {
    if (t.complexity === 'moderate' || t.complexity === 'advanced') {
      complexityCount[t.complexity]++;
    }
  });

  if (complexityCount.moderate >= 2 && complexityCount.advanced >= 3) {
    console.log(`✅ PASS: Complexity distribution (moderate: ${complexityCount.moderate}, advanced: ${complexityCount.advanced})`);
    passCount++;
  } else {
    console.log(`❌ FAIL: Unexpected complexity distribution (moderate: ${complexityCount.moderate}, advanced: ${complexityCount.advanced})`);
    failCount++;
  }

  // Test 7: Verify all templates have error-handling tag
  console.log('\n📋 Test 7: Verify Error Handling Tags');
  let tagPass = true;

  templates.forEach(t => {
    const tags = JSON.parse(t.tags || '[]');
    if (!tags.includes('error-handling')) {
      console.log(`❌ Template ${t.name} missing error-handling tag`);
      tagPass = false;
    }
  });

  if (tagPass) {
    console.log('✅ PASS: All templates have error-handling tag');
    passCount++;
  } else {
    console.log('❌ FAIL: Some templates missing error-handling tag');
    failCount++;
  }

  // Summary
  console.log('\n' + '='.repeat(60));
  console.log('📊 Test Summary');
  console.log('='.repeat(60));
  console.log(`✅ Passed: ${passCount}`);
  console.log(`❌ Failed: ${failCount}`);
  console.log(`📈 Success Rate: ${Math.round((passCount / (passCount + failCount)) * 100)}%`);
  console.log('');

  // Close database
  if ('close' in db && typeof db.close === 'function') {
    db.close();
  }

  // Exit with appropriate code
  process.exit(failCount > 0 ? 1 : 0);
}

testErrorTemplates().catch(error => {
  console.error('❌ Test suite failed:', error);
  process.exit(1);
});
