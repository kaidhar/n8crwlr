#!/usr/bin/env ts-node
/**
 * Check template database statistics
 */
import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateRepository } from '../src/templates/template-repository';
import { logger } from '../src/utils/logger';

async function main() {
  const db = await createDatabaseAdapter('data/n8n-nodes.db');
  const repo = new TemplateRepository(db);

  const total = repo.getTemplateCount();
  console.log(`\nTotal templates: ${total}`);

  // Get distribution by node count
  const results = db.prepare(`
    SELECT node_count, COUNT(*) as count
    FROM templates
    WHERE node_count IS NOT NULL
    GROUP BY node_count
    ORDER BY node_count
  `).all() as Array<{ node_count: number; count: number }>;

  console.log('\nDistribution by node count:');
  results.forEach(r => {
    console.log(`  ${r.node_count} nodes: ${r.count} templates`);
  });

  // Get distribution by views
  const viewStats = db.prepare(`
    SELECT
      MIN(views) as min_views,
      MAX(views) as max_views,
      AVG(views) as avg_views,
      COUNT(*) as total
    FROM templates
  `).get() as { min_views: number; max_views: number; avg_views: number; total: number };

  console.log('\nView statistics:');
  console.log(`  Min views: ${viewStats.min_views}`);
  console.log(`  Max views: ${viewStats.max_views}`);
  console.log(`  Avg views: ${Math.round(viewStats.avg_views)}`);

  // Get top nodes used
  const topNodes = db.prepare(`
    SELECT nodes_used FROM templates
    ORDER BY views DESC
    LIMIT 100
  `).all() as Array<{ nodes_used: string }>;

  const nodeCount: Record<string, number> = {};
  topNodes.forEach(t => {
    const nodes = JSON.parse(t.nodes_used);
    nodes.forEach((n: string) => {
      nodeCount[n] = (nodeCount[n] || 0) + 1;
    });
  });

  const topUsedNodes = Object.entries(nodeCount)
    .sort(([, a], [, b]) => b - a)
    .slice(0, 15);

  console.log('\nTop 15 most used nodes (in top 100 templates):');
  topUsedNodes.forEach(([node, count]) => {
    console.log(`  ${node}: ${count}`);
  });

  // Check for existing collection/featured columns
  const tableInfo = db.prepare('PRAGMA table_info(templates)').all() as Array<{ name: string; type: string }>;
  console.log('\nExisting columns:');
  const hasCollection = tableInfo.some(c => c.name === 'collection');
  const hasFeatured = tableInfo.some(c => c.name === 'featured');
  console.log(`  Has 'collection' column: ${hasCollection}`);
  console.log(`  Has 'featured' column: ${hasFeatured}`);

  db.close();
}

main().catch(console.error);
