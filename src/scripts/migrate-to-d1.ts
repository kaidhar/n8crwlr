/**
 * Migration Script: SQLite → Cloudflare D1
 *
 * Exports node data from local SQLite database and generates
 * SQL statements for importing into Cloudflare D1.
 *
 * Usage:
 *   npm run build
 *   node dist/scripts/migrate-to-d1.js
 */

import { createDatabaseAdapter } from '../database/database-adapter';
import { promises as fs } from 'fs';
import path from 'path';

interface MigrationStats {
  nodes: number;
  templates: number;
  totalSize: number;
}

/**
 * Main migration function
 */
async function migrate() {
  console.log('🚀 Starting migration to Cloudflare D1...\n');

  const dbPath = process.env.NODE_DB_PATH || './data/n8n-nodes.db';
  const outputDir = './data/d1-migration';

  // Create output directory
  await fs.mkdir(outputDir, { recursive: true });

  // Initialize database connection
  console.log(`📂 Opening database: ${dbPath}`);
  const db = await createDatabaseAdapter(dbPath);

  const stats: MigrationStats = {
    nodes: 0,
    templates: 0,
    totalSize: 0,
  };

  try {
    // Export nodes
    console.log('\n📦 Exporting nodes...');
    await exportNodes(db, outputDir, stats);

    // Export templates
    console.log('\n📦 Exporting templates...');
    await exportTemplates(db, outputDir, stats);

    // Generate import script
    console.log('\n📝 Generating import script...');
    await generateImportScript(outputDir, stats);

    // Print summary
    printSummary(stats);

    console.log('\n✅ Migration export complete!');
    console.log('\nNext steps:');
    console.log('1. Create D1 database: wrangler d1 create n8n-mcp-db');
    console.log('2. Apply schema: wrangler d1 execute n8n-mcp-db --file=src/database/schema.sql');
    console.log('3. Import nodes: wrangler d1 execute n8n-mcp-db --file=data/d1-migration/import-nodes.sql');
    console.log('4. Import templates: wrangler d1 execute n8n-mcp-db --file=data/d1-migration/import-templates.sql');
    console.log('5. Verify data: wrangler d1 execute n8n-mcp-db --command "SELECT COUNT(*) FROM nodes"');

  } catch (error) {
    console.error('\n❌ Migration failed:', error);
    process.exit(1);
  } finally {
    db.close();
  }
}

/**
 * Export nodes to SQL file (split into chunks for D1)
 */
async function exportNodes(
  db: any,
  outputDir: string,
  stats: MigrationStats
): Promise<void> {
  // Get all nodes
  const nodes = db.prepare('SELECT * FROM nodes').all();
  stats.nodes = nodes.length;

  console.log(`   Found ${nodes.length} nodes`);

  // Split into multiple files (1 node each) - wrangler has very strict size limits
  // Each node can be ~20KB due to large properties_schema JSON
  const NODES_PER_FILE = 1;
  const fileCount = Math.ceil(nodes.length / NODES_PER_FILE);

  console.log(`   Splitting into ${fileCount} files (${NODES_PER_FILE} nodes each)`);

  for (let fileIndex = 0; fileIndex < fileCount; fileIndex++) {
    const startIdx = fileIndex * NODES_PER_FILE;
    const endIdx = Math.min(startIdx + NODES_PER_FILE, nodes.length);
    const chunk = nodes.slice(startIdx, endIdx);

    let sqlContent = `-- Node Data Import for Cloudflare D1 (Part ${fileIndex + 1}/${fileCount})\n`;
    sqlContent += `-- Generated: ${new Date().toISOString()}\n`;
    sqlContent += `-- Nodes ${startIdx + 1}-${endIdx} of ${nodes.length}\n\n`;

    for (let i = 0; i < chunk.length; i++) {
      const node = chunk[i];

      const escaped = {
        node_type: escapeSql(node.node_type || ''),
        package_name: escapeSql(node.package_name || ''),
        display_name: escapeSql(node.display_name || ''),
        description: escapeSql(node.description || ''),
        category: escapeSql(node.category || ''),
        development_style: escapeSql(node.development_style || ''),
        is_ai_tool: node.is_ai_tool || 0,
        is_ai_agent: node.is_ai_agent || 0,
        ai_node_type: node.ai_node_type ? `'${escapeSql(node.ai_node_type)}'` : 'NULL',
        is_trigger: node.is_trigger || 0,
        is_webhook: node.is_webhook || 0,
        is_versioned: node.is_versioned || 0,
        version: escapeSql(node.version || '1'),
        documentation: node.documentation ? `'${escapeSql(node.documentation)}'` : 'NULL',
        properties_schema: node.properties_schema ? `'${escapeSql(node.properties_schema)}'` : 'NULL',
        operations: node.operations ? `'${escapeSql(node.operations)}'` : 'NULL',
        credentials_required: node.credentials_required ? `'${escapeSql(node.credentials_required)}'` : 'NULL',
        outputs: node.outputs ? `'${escapeSql(node.outputs)}'` : 'NULL',
        output_names: node.output_names ? `'${escapeSql(node.output_names)}'` : 'NULL',
        updated_at: node.updated_at
          ? (typeof node.updated_at === 'string'
            ? Math.floor(new Date(node.updated_at).getTime() / 1000)
            : node.updated_at)
          : Math.floor(Date.now() / 1000),
      };

      sqlContent += `INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('${escaped.node_type}', '${escaped.package_name}', '${escaped.display_name}', '${escaped.description}', '${escaped.category}', '${escaped.development_style}', ${escaped.is_ai_tool}, ${escaped.is_ai_agent}, ${escaped.ai_node_type}, ${escaped.is_trigger}, ${escaped.is_webhook}, ${escaped.is_versioned}, '${escaped.version}', ${escaped.documentation}, ${escaped.properties_schema}, ${escaped.operations}, ${escaped.credentials_required}, ${escaped.outputs}, ${escaped.output_names}, ${escaped.updated_at});\n`;
    }

    // Write chunk to file
    const outputPath = path.join(outputDir, `import-nodes-${String(fileIndex + 1).padStart(2, '0')}.sql`);
    await fs.writeFile(outputPath, sqlContent, 'utf-8');

    stats.totalSize += sqlContent.length;
  }

  console.log(`   ✓ Exported ${fileCount} files to: ${outputDir}/import-nodes-*.sql`);
  console.log(`   ✓ Total size: ${formatBytes(stats.totalSize)}`);
  console.log(`   ✓ ${nodes.length} nodes (${NODES_PER_FILE} per file)`);
}

/**
 * Export templates to SQL file (split into chunks for D1)
 */
async function exportTemplates(
  db: any,
  outputDir: string,
  stats: MigrationStats
): Promise<void> {
  // Get all templates
  const templates = db.prepare('SELECT * FROM templates').all();
  stats.templates = templates.length;

  console.log(`   Found ${templates.length} templates`);

  if (templates.length === 0) {
    console.log('   ⚠ No templates to export');
    return;
  }

  // Helper to format field with NULL support
  const formatField = (value: any) => value ? `'${escapeSql(String(value))}'` : 'NULL';
  const formatNumber = (value: any) => value !== null && value !== undefined ? value : 'NULL';
  const formatTimestamp = (value: any) => {
    if (!value) return Math.floor(Date.now() / 1000);
    if (typeof value === 'string') return Math.floor(new Date(value).getTime() / 1000);
    return value;
  };

  // Split into multiple files (1 template each) due to large workflow_json
  const TEMPLATES_PER_FILE = 1;
  const fileCount = Math.ceil(templates.length / TEMPLATES_PER_FILE);

  console.log(`   Splitting into ${fileCount} files (${TEMPLATES_PER_FILE} templates each)`);

  for (let fileIndex = 0; fileIndex < fileCount; fileIndex++) {
    const startIdx = fileIndex * TEMPLATES_PER_FILE;
    const endIdx = Math.min(startIdx + TEMPLATES_PER_FILE, templates.length);
    const chunk = templates.slice(startIdx, endIdx);

    let sqlContent = `-- Template Data Import for Cloudflare D1 (Part ${fileIndex + 1}/${fileCount})\n`;
    sqlContent += `-- Generated: ${new Date().toISOString()}\n`;
    sqlContent += `-- Templates ${startIdx + 1}-${endIdx} of ${templates.length}\n\n`;

    for (let i = 0; i < chunk.length; i++) {
      const template = chunk[i];

      sqlContent += `-- Template ${startIdx + i + 1}/${templates.length}\n`;
      sqlContent += `INSERT OR REPLACE INTO templates (id, workflow_id, name, description, author_name, author_username, author_verified, nodes_used, workflow_json, workflow_json_compressed, categories, views, created_at, updated_at, url, scraped_at, metadata_json, metadata_generated_at, source, prompt, prompt_cleaned, node_count, ai_nodes, complexity, estimated_setup_minutes, required_services, use_cases, tags, workflow_hash, featured, collection) VALUES (${formatNumber(template.id)}, ${formatNumber(template.workflow_id)}, ${formatField(template.name)}, ${formatField(template.description)}, ${formatField(template.author_name)}, ${formatField(template.author_username)}, ${formatNumber(template.author_verified)}, ${formatField(template.nodes_used)}, ${formatField(template.workflow_json)}, ${formatField(template.workflow_json_compressed)}, ${formatField(template.categories)}, ${formatNumber(template.views)}, ${formatTimestamp(template.created_at)}, ${formatTimestamp(template.updated_at)}, ${formatField(template.url)}, ${formatTimestamp(template.scraped_at)}, ${formatField(template.metadata_json)}, ${formatTimestamp(template.metadata_generated_at)}, ${formatField(template.source)}, ${formatField(template.prompt)}, ${formatField(template.prompt_cleaned)}, ${formatNumber(template.node_count)}, ${formatField(template.ai_nodes)}, ${formatField(template.complexity)}, ${formatNumber(template.estimated_setup_minutes)}, ${formatField(template.required_services)}, ${formatField(template.use_cases)}, ${formatField(template.tags)}, ${formatField(template.workflow_hash)}, ${formatNumber(template.featured)}, ${formatField(template.collection)});\n`;
    }

    // Write chunk to file
    const outputPath = path.join(outputDir, `import-templates-${String(fileIndex + 1).padStart(2, '0')}.sql`);
    await fs.writeFile(outputPath, sqlContent, 'utf-8');

    stats.totalSize += sqlContent.length;
  }

  console.log(`   ✓ Exported ${fileCount} files to: ${outputDir}/import-templates-*.sql`);
  console.log(`   ✓ Total size: ${formatBytes(stats.totalSize)}`);
  console.log(`   ✓ ${templates.length} templates (${TEMPLATES_PER_FILE} per file)`);
}

/**
 * Generate import script for easy deployment
 */
async function generateImportScript(
  outputDir: string,
  stats: MigrationStats
): Promise<void> {
  const nodeFileCount = Math.ceil(stats.nodes / 1); // Must match NODES_PER_FILE
  const templateFileCount = Math.ceil(stats.templates / 1); // Must match TEMPLATES_PER_FILE

  const scriptContent = `#!/bin/bash
# Cloudflare D1 Import Script
# Generated: ${new Date().toISOString()}

set -e

DB_NAME="n8n-mcp-db"

echo "🚀 Importing data to Cloudflare D1..."
echo ""

# Check if database exists
if ! wrangler d1 list | grep -q "$DB_NAME"; then
  echo "❌ Database '$DB_NAME' not found!"
  echo "Create it first: wrangler d1 create $DB_NAME"
  exit 1
fi

# Apply schema
echo "📋 Applying schema..."
wrangler d1 execute $DB_NAME --file=src/database/schema.sql

# Import nodes (split files)
echo "📦 Importing ${stats.nodes} nodes from ${nodeFileCount} files..."
for i in $(seq -f "%02g" 1 ${nodeFileCount}); do
  echo "  Importing nodes file $i/${nodeFileCount}..."
  wrangler d1 execute $DB_NAME --file=data/d1-migration/import-nodes-$i.sql
done

# Import templates (split files)
if [ ${stats.templates} -gt 0 ]; then
  echo "📦 Importing ${stats.templates} templates from ${templateFileCount} files..."
  for i in $(seq -f "%02g" 1 ${templateFileCount}); do
    echo "  Importing templates file $i/${templateFileCount}..."
    wrangler d1 execute $DB_NAME --file=data/d1-migration/import-templates-$i.sql
  done
fi

# Verify import
echo ""
echo "✅ Import complete! Verifying..."
echo ""
wrangler d1 execute $DB_NAME --command "SELECT COUNT(*) as node_count FROM nodes"
wrangler d1 execute $DB_NAME --command "SELECT COUNT(*) as template_count FROM templates"

echo ""
echo "🎉 Migration successful!"
`;

  const scriptPath = path.join(outputDir, 'import-to-d1.sh');
  await fs.writeFile(scriptPath, scriptContent, 'utf-8');

  // Make script executable
  await fs.chmod(scriptPath, 0o755);

  console.log(`   ✓ Import script: ${scriptPath}`);
}

/**
 * Escape SQL string
 */
function escapeSql(value: any): string {
  if (value === null || value === undefined) {
    return '';
  }

  return String(value).replace(/'/g, "''");
}

/**
 * Format bytes to human-readable size
 */
function formatBytes(bytes: number): string {
  if (bytes < 1024) return bytes + ' B';
  if (bytes < 1024 * 1024) return (bytes / 1024).toFixed(2) + ' KB';
  return (bytes / (1024 * 1024)).toFixed(2) + ' MB';
}

/**
 * Print migration summary
 */
function printSummary(stats: MigrationStats): void {
  console.log('\n' + '='.repeat(60));
  console.log('📊 Migration Summary');
  console.log('='.repeat(60));
  console.log(`  Nodes exported:      ${stats.nodes.toLocaleString()}`);
  console.log(`  Templates exported:  ${stats.templates.toLocaleString()}`);
  console.log(`  Total SQL size:      ${formatBytes(stats.totalSize)}`);
  console.log('='.repeat(60));
}

// Run migration
migrate().catch(console.error);
