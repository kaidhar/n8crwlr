#!/usr/bin/env ts-node
/**
 * Template Curation Script
 *
 * Runs curation algorithms and updates the database with collection tags.
 * Creates curated collections:
 * - Featured (top 50)
 * - Beginner (50 templates)
 * - Advanced (50 templates)
 * - AI Automation (30 templates)
 * - Service-specific collections (Slack, Google Sheets, etc.)
 */
import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateCurator } from '../src/services/template-curator';
import { logger } from '../src/utils/logger';

async function main() {
  console.log('\n=== Template Curation Process ===\n');

  const db = await createDatabaseAdapter('data/n8n-nodes.db');
  const curator = new TemplateCurator(db);

  // Get initial stats
  const initialStats = curator.getCollectionStats();
  console.log('Initial collection stats:');
  if (Object.keys(initialStats).length === 0) {
    console.log('  No collections yet');
  } else {
    for (const [collection, count] of Object.entries(initialStats)) {
      console.log(`  ${collection}: ${count} templates`);
    }
  }
  console.log('');

  // Create all collections
  const collections = new Map<string, number[]>();

  // 1. Featured/Top 50
  console.log('1. Curating Top 50 (Featured)...');
  const featured = curator.selectTopTemplates(50);
  collections.set('featured', featured);
  console.log(`   ✓ Selected ${featured.length} featured templates\n`);

  // 2. Beginner Collection
  console.log('2. Curating Beginner Collection...');
  const beginner = curator.curateBeginnerTemplates(50);
  collections.set('beginner', beginner);
  console.log(`   ✓ Selected ${beginner.length} beginner templates\n`);

  // 3. Advanced Collection
  console.log('3. Curating Advanced Collection...');
  const advanced = curator.curateAdvancedTemplates(50);
  collections.set('advanced', advanced);
  console.log(`   ✓ Selected ${advanced.length} advanced templates\n`);

  // 4. AI Automation Collection
  console.log('4. Curating AI Automation Collection...');
  const ai = curator.curateAITemplates(30);
  collections.set('ai', ai);
  console.log(`   ✓ Selected ${ai.length} AI automation templates\n`);

  // 5. Service-specific Collections
  console.log('5. Curating Service-Specific Collections...');

  const services = [
    { name: 'slack', limit: 20 },
    { name: 'google-sheets', limit: 20 },
    { name: 'airtable', limit: 15 },
    { name: 'discord', limit: 10 },
    { name: 'notion', limit: 15 },
    { name: 'github', limit: 15 },
    { name: 'gmail', limit: 15 }
  ];

  for (const service of services) {
    const templates = curator.curateByService(service.name, service.limit);
    if (templates.length > 0) {
      collections.set(service.name, templates);
      console.log(`   ✓ ${service.name}: ${templates.length} templates`);
    }
  }
  console.log('');

  // Update database
  console.log('6. Updating database with collection tags...');
  curator.updateCollections(collections);
  console.log('   ✓ Database updated\n');

  // Get final stats
  const finalStats = curator.getCollectionStats();
  console.log('Final collection stats:');
  for (const [collection, count] of Object.entries(finalStats).sort((a, b) => b[1] - a[1])) {
    console.log(`  ${collection}: ${count} templates`);
  }
  console.log('');

  // Show some examples from each collection
  console.log('=== Sample Templates from Each Collection ===\n');

  const sampleCollections = ['featured', 'beginner', 'advanced', 'ai', 'slack'];

  for (const collectionName of sampleCollections) {
    const templates = collections.get(collectionName);
    if (!templates || templates.length === 0) continue;

    console.log(`${collectionName.toUpperCase()} Collection (${templates.length} total):`);

    // Get first 5 templates
    const samples = templates.slice(0, 5);
    for (const templateId of samples) {
      const template = db.prepare(`
        SELECT id, name, node_count, views FROM templates WHERE id = ?
      `).get(templateId) as { id: number; name: string; node_count: number; views: number } | undefined;

      if (template) {
        console.log(`  [${template.id}] ${template.name.substring(0, 60)}${template.name.length > 60 ? '...' : ''}`);
        console.log(`      ${template.node_count} nodes, ${template.views} views`);
      }
    }
    console.log('');
  }

  console.log('=== Curation Complete ===\n');

  db.close();
}

main().catch(error => {
  console.error('Curation failed:', error);
  process.exit(1);
});
