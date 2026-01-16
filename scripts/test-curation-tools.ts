#!/usr/bin/env ts-node
/**
 * Test script for curated template collections
 */
import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateService } from '../src/templates/template-service';

async function main() {
  console.log('\n=== Testing Curated Template Collections ===\n');

  const db = await createDatabaseAdapter('data/n8n-nodes.db');
  const service = new TemplateService(db);

  // Test 1: Featured Templates
  console.log('1. Testing get_featured_templates...');
  const featured = await service.getFeaturedTemplates(5, 0);
  console.log(`   Total featured templates: ${featured.total}`);
  console.log(`   Retrieved: ${featured.items.length} templates`);
  if (featured.items.length > 0) {
    console.log(`   Example: [${featured.items[0].id}] ${featured.items[0].name.substring(0, 60)}...`);
  }
  console.log('');

  // Test 2: Beginner Templates
  console.log('2. Testing get_beginner_templates...');
  const beginner = await service.getTemplatesByCollection('beginner', 5, 0);
  console.log(`   Total beginner templates: ${beginner.total}`);
  console.log(`   Retrieved: ${beginner.items.length} templates`);
  if (beginner.items.length > 0) {
    console.log(`   Example: [${beginner.items[0].id}] ${beginner.items[0].name.substring(0, 60)}...`);
    console.log(`   Nodes: ${beginner.items[0].nodes.length} nodes`);
  }
  console.log('');

  // Test 3: Advanced Templates
  console.log('3. Testing get_advanced_templates...');
  const advanced = await service.getTemplatesByCollection('advanced', 5, 0);
  console.log(`   Total advanced templates: ${advanced.total}`);
  console.log(`   Retrieved: ${advanced.items.length} templates`);
  if (advanced.items.length > 0) {
    console.log(`   Example: [${advanced.items[0].id}] ${advanced.items[0].name.substring(0, 60)}...`);
    console.log(`   Nodes: ${advanced.items[0].nodes.length} nodes`);
  }
  console.log('');

  // Test 4: AI Templates
  console.log('4. Testing get_ai_templates...');
  const ai = await service.getTemplatesByCollection('ai', 5, 0);
  console.log(`   Total AI templates: ${ai.total}`);
  console.log(`   Retrieved: ${ai.items.length} templates`);
  if (ai.items.length > 0) {
    console.log(`   Example: [${ai.items[0].id}] ${ai.items[0].name.substring(0, 60)}...`);
    console.log(`   AI nodes used: ${JSON.stringify(ai.items[0].nodes.filter((n: string) => n.includes('langchain') || n.includes('openAi')))}`);
  }
  console.log('');

  // Test 5: Service Templates (Slack)
  console.log('5. Testing get_templates_by_service (slack)...');
  const slack = await service.getTemplatesByCollection('slack', 5, 0);
  console.log(`   Total Slack templates: ${slack.total}`);
  console.log(`   Retrieved: ${slack.items.length} templates`);
  if (slack.items.length > 0) {
    console.log(`   Example: [${slack.items[0].id}] ${slack.items[0].name.substring(0, 60)}...`);
  }
  console.log('');

  // Test 6: List Collections
  console.log('6. Testing list_collections...');
  const collections = await service.getAvailableCollections();
  console.log(`   Total collections: ${collections.length}`);
  console.log(`   Collections: ${collections.join(', ')}`);
  console.log('');

  // Summary
  console.log('=== Summary ===');
  console.log(`Featured: ${featured.total} templates`);
  console.log(`Beginner: ${beginner.total} templates`);
  console.log(`Advanced: ${advanced.total} templates`);
  console.log(`AI: ${ai.total} templates`);
  console.log(`Slack: ${slack.total} templates`);
  console.log(`Total Collections: ${collections.length}`);
  console.log('\n=== All Tests Passed ===\n');

  db.close();
}

main().catch(error => {
  console.error('Test failed:', error);
  process.exit(1);
});
