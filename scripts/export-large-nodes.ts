/**
 * Export large nodes to JSON for Worker import
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { promises as fs } from 'fs';
import path from 'path';

async function exportLargeNodes() {
  console.log('📦 Exporting large nodes to JSON...\n');

  const dbPath = process.env.NODE_DB_PATH || './data/n8n-nodes.db';
  const outputDir = './data/large-nodes-json';

  await fs.mkdir(outputDir, { recursive: true });

  const db = await createDatabaseAdapter(dbPath);

  // Get all nodes sorted by properties_schema size
  const nodes = db.prepare(`
    SELECT *, LENGTH(properties_schema) as schema_size
    FROM nodes
    ORDER BY schema_size DESC
  `).all();

  console.log(`Found ${nodes.length} nodes total`);

  // Filter nodes > 100KB when serialized
  const largeNodes: any[] = [];

  for (const node of nodes) {
    const jsonSize = JSON.stringify(node).length;
    const sizeKB = Math.floor(jsonSize / 1024);

    if (sizeKB > 50) { // Export nodes > 50KB (will become > 100KB as SQL)
      largeNodes.push(node);
      console.log(`  ✓ ${node.node_type} (${node.display_name}): ${sizeKB}KB`);
    }
  }

  console.log(`\n📊 Found ${largeNodes.length} large nodes\n`);

  // Export as individual JSON files
  for (let i = 0; i < largeNodes.length; i++) {
    const node = largeNodes[i];
    const filename = `node-${String(i + 1).padStart(3, '0')}-${node.node_type.replace(/[^a-zA-Z0-9]/g, '_')}.json`;
    const filepath = path.join(outputDir, filename);

    await fs.writeFile(filepath, JSON.stringify(node, null, 2), 'utf-8');
    console.log(`  ✓ Exported: ${filename}`);
  }

  // Export list file
  const listFile = path.join(outputDir, 'large-nodes-list.json');
  await fs.writeFile(
    listFile,
    JSON.stringify(
      largeNodes.map((n, i) => ({
        index: i + 1,
        node_type: n.node_type,
        display_name: n.display_name,
        size_kb: Math.floor(JSON.stringify(n).length / 1024),
      })),
      null,
      2
    ),
    'utf-8'
  );

  console.log(`\n✅ Exported ${largeNodes.length} large nodes to: ${outputDir}`);
  console.log(`   List file: ${listFile}`);

  db.close();
}

exportLargeNodes().catch(console.error);
