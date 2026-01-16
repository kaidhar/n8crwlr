/**
 * Import large nodes via Worker HTTP endpoint
 * This bypasses wrangler CLI size limits
 */

import Database from 'better-sqlite3';
import { createDatabaseAdapter } from '../src/database/database-adapter';

const WORKER_URL = process.env.WORKER_URL || 'http://localhost:8787';
const LARGE_NODE_IDS = [2, 56, 123, 124, 179, 242, 275, 294, 309, 327, 345, 374, 393, 407, 423];

async function importLargeNodes() {
  console.log('🚀 Importing large nodes via Worker...\n');

  const dbPath = process.env.NODE_DB_PATH || './data/n8n-nodes.db';
  console.log(`📂 Opening database: ${dbPath}`);

  const db = await createDatabaseAdapter(dbPath);

  let imported = 0;
  let failed = 0;

  for (const nodeId of LARGE_NODE_IDS) {
    try {
      // Get node data from local database
      const nodes = db.prepare('SELECT * FROM nodes LIMIT 1 OFFSET ?').all(nodeId - 1);

      if (nodes.length === 0) {
        console.log(`  ⏭️  Node at position ${nodeId} not found`);
        continue;
      }

      const node = nodes[0];
      console.log(`  → Importing: ${node.node_type} (${node.display_name})...`);

      // Send to Worker
      const response = await fetch(`${WORKER_URL}/import`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          node_type: node.node_type,
          package_name: node.package_name,
          display_name: node.display_name,
          description: node.description,
          category: node.category,
          development_style: node.development_style,
          is_ai_tool: node.is_ai_tool,
          is_ai_agent: node.is_ai_agent,
          ai_node_type: node.ai_node_type,
          is_trigger: node.is_trigger,
          is_webhook: node.is_webhook,
          is_versioned: node.is_versioned,
          version: node.version,
          documentation: node.documentation,
          properties_schema: node.properties_schema,
          operations: node.operations,
          credentials_required: node.credentials_required,
          outputs: node.outputs,
          output_names: node.output_names,
          updated_at: typeof node.updated_at === 'string'
            ? Math.floor(new Date(node.updated_at).getTime() / 1000)
            : node.updated_at,
        }),
      });

      if (!response.ok) {
        const error = await response.text();
        console.log(`    ✗ Failed: ${response.status} - ${error}`);
        failed++;
      } else {
        const result = await response.json();
        console.log(`    ✓ Success: ${result.node_type}`);
        imported++;
      }
    } catch (error: any) {
      console.log(`    ✗ Error: ${error.message}`);
      failed++;
    }
  }

  db.close();

  console.log('\n📊 Summary:');
  console.log(`  Imported: ${imported}`);
  console.log(`  Failed: ${failed}`);
  console.log('\n✅ Import complete!');
}

importLargeNodes().catch(console.error);
