#!/usr/bin/env ts-node
/**
 * Demo: Featured Templates Tool Output
 * Shows what AI assistants will see when using get_featured_templates
 */
import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateService } from '../src/templates/template-service';

async function main() {
  console.log('\n=== DEMO: get_featured_templates Tool ===\n');

  const db = await createDatabaseAdapter('data/n8n-nodes.db');
  const service = new TemplateService(db);

  // Simulate tool call: get_featured_templates({limit: 5})
  const result = await service.getFeaturedTemplates(5, 0);

  console.log('Tool Call: get_featured_templates({limit: 5})\n');
  console.log('Response:');
  console.log(JSON.stringify({
    templates: result.items.map(t => ({
      id: t.id,
      name: t.name.substring(0, 80) + (t.name.length > 80 ? '...' : ''),
      description: t.description?.substring(0, 100) + (t.description && t.description.length > 100 ? '...' : ''),
      nodes: t.nodes.length + ' nodes',
      author: t.author.name,
      views: t.views
    })),
    pagination: {
      total: result.total,
      limit: result.limit,
      offset: result.offset,
      hasMore: result.hasMore
    }
  }, null, 2));

  console.log('\n=== Example Use Cases ===\n');
  console.log('1. Browse quality templates:');
  console.log('   get_featured_templates({limit: 10})');
  console.log('');
  console.log('2. Get full workflow for import:');
  console.log(`   get_template({templateId: ${result.items[0].id}})`);
  console.log('');
  console.log('3. Pagination:');
  console.log('   get_featured_templates({limit: 10, offset: 10})');
  console.log('');

  db.close();
}

main().catch(console.error);
