/**
 * Import large nodes via Worker HTTP endpoint
 * Run after deploying worker-importer.ts to Cloudflare
 */

import { promises as fs } from 'fs';
import path from 'path';

const WORKER_URL = process.env.WORKER_URL || 'https://n8n-mcp-importer.YOUR-SUBDOMAIN.workers.dev';
const JSON_DIR = './data/large-nodes-json';

interface NodeData {
  node_type: string;
  package_name: string;
  display_name: string;
  description: string;
  category: string;
  development_style: string;
  is_ai_tool: number;
  is_ai_agent: number;
  ai_node_type: string | null;
  is_trigger: number;
  is_webhook: number;
  is_versioned: number;
  version: string;
  documentation: string | null;
  properties_schema: string | null;
  operations: string | null;
  credentials_required: string | null;
  outputs: string | null;
  output_names: string | null;
  updated_at: number;
}

async function importViaWorker() {
  console.log('🚀 Importing large nodes via Worker...\n');

  // Read list of nodes
  const listPath = path.join(JSON_DIR, 'large-nodes-list.json');
  const list = JSON.parse(await fs.readFile(listPath, 'utf-8'));

  console.log(`Found ${list.length} large nodes to import\n`);

  let imported = 0;
  let failed = 0;
  const errors: string[] = [];

  for (const item of list) {
    try {
      // Read node JSON - replace dots AND dashes with underscores
      const filename = `node-${String(item.index).padStart(3, '0')}-${item.node_type.replace(/[^a-zA-Z0-9]/g, '_')}.json`;
      const filepath = path.join(JSON_DIR, filename);
      const nodeData: NodeData = JSON.parse(await fs.readFile(filepath, 'utf-8'));

      console.log(`  [${item.index}/${list.length}] ${nodeData.display_name} (${item.size_kb}KB)`);

      // Convert updated_at if needed
      if (typeof nodeData.updated_at === 'string') {
        nodeData.updated_at = Math.floor(new Date(nodeData.updated_at).getTime() / 1000);
      }

      // Post to Worker
      const response = await fetch(`${WORKER_URL}/import`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(nodeData),
      });

      if (!response.ok) {
        const error = await response.text();
        console.log(`    ✗ Failed: ${response.status}`);
        errors.push(`${nodeData.node_type}: ${error}`);
        failed++;
      } else {
        console.log(`    ✓ Imported`);
        imported++;
      }

      // Small delay to avoid rate limits
      await new Promise(resolve => setTimeout(resolve, 100));
    } catch (error: any) {
      console.log(`    ✗ Error: ${error.message}`);
      errors.push(`${item.node_type}: ${error.message}`);
      failed++;
    }
  }

  console.log('\n📊 Summary:');
  console.log(`  Imported: ${imported}`);
  console.log(`  Failed: ${failed}`);

  if (errors.length > 0) {
    console.log('\n❌ Errors:');
    errors.forEach(err => console.log(`  - ${err}`));
  }

  console.log('\n✅ Import complete!');
}

// Check if WORKER_URL is set
if (process.env.WORKER_URL === undefined || process.env.WORKER_URL.includes('YOUR-SUBDOMAIN')) {
  console.error('❌ Please set WORKER_URL environment variable:');
  console.error('   export WORKER_URL=https://n8n-mcp-importer.YOUR-SUBDOMAIN.workers.dev');
  process.exit(1);
}

importViaWorker().catch(console.error);
