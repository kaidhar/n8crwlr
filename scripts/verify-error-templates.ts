#!/usr/bin/env node
import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateRepository } from '../src/templates/template-repository';

async function verify() {
  const db = await createDatabaseAdapter('./data/nodes.db');
  const repo = new TemplateRepository(db);

  console.log('\n=== Error Handling Templates in Database ===\n');

  const templates = repo.getAllTemplates(10, 0, 'name');

  templates.forEach((t, idx) => {
    console.log(`${idx + 1}. ${t.name}`);
    console.log(`   ID: ${t.id}`);
    console.log(`   Source: ${t.source}`);
    console.log(`   Complexity: ${t.complexity}`);
    console.log(`   Node count: ${t.node_count}`);
    console.log(`   Setup time: ${t.estimated_setup_minutes} minutes`);
    console.log(`   Tags: ${JSON.parse(t.tags || '[]').join(', ')}`);
    console.log(`   Hash: ${t.workflow_hash?.substring(0, 16)}...`);
    console.log('');
  });

  console.log(`\nTotal: ${templates.length} templates\n`);

  if ('close' in db && typeof db.close === 'function') {
    db.close();
  }
}

verify().catch(console.error);
