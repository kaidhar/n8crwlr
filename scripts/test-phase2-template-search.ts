#!/usr/bin/env node
/**
 * Test Phase 2 template search tools
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateRepository } from '../src/templates/template-repository';

async function testPhase2TemplateSearch() {
  console.log('🧪 Testing Phase 2 Template Search Tools\n');

  // Initialize database
  const db = await createDatabaseAdapter('./data/n8n-nodes.db');
  const repository = new TemplateRepository(db);

  // Test 1: Search by prompt
  console.log('Test 1: Search templates by prompt');
  const promptResults = repository.searchTemplatesByPrompt('send slack notification', {
    limit: 5
  });
  console.log(`Found ${promptResults.length} templates`);
  if (promptResults.length > 0) {
    console.log(`  First result: ${promptResults[0].name}`);
    console.log(`  Complexity: ${promptResults[0].complexity}`);
    console.log(`  Source: ${promptResults[0].source}`);
  }
  console.log('');

  // Test 2: Search by prompt with complexity filter
  console.log('Test 2: Search with complexity filter');
  const simpleResults = repository.searchTemplatesByPrompt('automation', {
    limit: 5,
    complexity: 'simple'
  });
  console.log(`Found ${simpleResults.length} simple templates`);
  if (simpleResults.length > 0) {
    console.log(`  Example: ${simpleResults[0].name} (complexity: ${simpleResults[0].complexity})`);
  }
  console.log('');

  // Test 3: Find templates by nodes
  console.log('Test 3: Find templates by node types (Slack + Webhook)');
  const nodeResults = repository.findTemplatesByNodes(['Slack', 'Webhook'], {
    limit: 5,
    matchAll: true
  });
  console.log(`Found ${nodeResults.length} templates with BOTH Slack and Webhook`);
  if (nodeResults.length > 0) {
    console.log(`  Example: ${nodeResults[0].name}`);
  }
  console.log('');

  // Test 4: Find templates with ANY node
  console.log('Test 4: Find templates with ANY of [HTTP Request, Code]');
  const anyNodeResults = repository.findTemplatesByNodes(['HTTP Request', 'Code'], {
    limit: 5,
    matchAll: false
  });
  console.log(`Found ${anyNodeResults.length} templates with HTTP Request OR Code`);
  console.log('');

  // Test 5: Get recommendations for beginner
  console.log('Test 5: Get recommendations for beginner');
  const beginnerRecs = repository.getTemplateRecommendations('email automation', {
    limit: 5,
    userSkillLevel: 'beginner'
  });
  console.log(`Found ${beginnerRecs.length} beginner-friendly recommendations`);
  if (beginnerRecs.length > 0) {
    console.log(`  Example: ${beginnerRecs[0].name} (${beginnerRecs[0].complexity})`);
  }
  console.log('');

  // Test 6: Get recommendations with preferred nodes
  console.log('Test 6: Get recommendations with preferred nodes [OpenAI, Slack]');
  const prefRecs = repository.getTemplateRecommendations('AI automation', {
    limit: 5,
    userSkillLevel: 'intermediate',
    preferredNodes: ['OpenAI', 'Slack']
  });
  console.log(`Found ${prefRecs.length} recommendations`);
  if (prefRecs.length > 0) {
    const nodes = prefRecs[0].nodes_used ? JSON.parse(prefRecs[0].nodes_used) : [];
    const hasPreferred = nodes.some((n: string) => n.includes('OpenAI') || n.includes('Slack'));
    console.log(`  Example: ${prefRecs[0].name}`);
    console.log(`  Has preferred nodes: ${hasPreferred}`);
  }
  console.log('');

  // Statistics
  console.log('=== Statistics ===');
  const totalCount = db.prepare('SELECT COUNT(*) as count FROM templates').get() as { count: number };
  const trainingCount = db.prepare('SELECT COUNT(*) as count FROM templates WHERE source = ?').get('training_dataset') as { count: number };
  const n8nCount = db.prepare('SELECT COUNT(*) as count FROM templates WHERE source = ?').get('n8n_io') as { count: number };

  console.log(`Total templates: ${totalCount.count}`);
  console.log(`From training dataset: ${trainingCount.count}`);
  console.log(`From n8n.io: ${n8nCount.count}`);

  // Check if prompts are indexed
  const withPrompts = db.prepare('SELECT COUNT(*) as count FROM templates WHERE prompt IS NOT NULL').get() as { count: number };
  console.log(`Templates with prompts: ${withPrompts.count}`);

  console.log('\n✅ All Phase 2 template search tests completed!');

  db.close();
}

testPhase2TemplateSearch().catch(console.error);
