#!/usr/bin/env npx tsx

/**
 * View n8n package version history
 * Shows when packages were updated and node counts
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';

async function main() {
  console.log('📜 n8n Package Version History\n');

  const dbPath = process.env.NODE_DB_PATH || './data/nodes.db';
  const db = await createDatabaseAdapter(dbPath);

  try {
    // Check if table exists
    const tableExists = db.prepare(`
      SELECT name FROM sqlite_master
      WHERE type='table' AND name='package_versions'
    `).get();

    if (!tableExists) {
      console.log('⚠️  Version tracking not yet initialized');
      console.log('Run `npm run rebuild` to start tracking versions');
      db.close();
      return;
    }

    // Get all version history
    const versions = db.prepare(`
      SELECT
        package_name,
        version,
        node_count,
        updated_at,
        notes
      FROM package_versions
      ORDER BY updated_at DESC
    `).all() as Array<{
      package_name: string;
      version: string;
      node_count: number;
      updated_at: string;
      notes: string;
    }>;

    if (versions.length === 0) {
      console.log('📭 No version history yet');
      console.log('Run `npm run rebuild` to start tracking versions');
      db.close();
      return;
    }

    // Group by package
    const byPackage: Record<string, typeof versions> = {};
    for (const v of versions) {
      if (!byPackage[v.package_name]) {
        byPackage[v.package_name] = [];
      }
      byPackage[v.package_name].push(v);
    }

    // Display by package
    for (const [pkgName, history] of Object.entries(byPackage)) {
      console.log(`\n📦 ${pkgName}`);
      console.log('─'.repeat(80));

      const current = history[0];
      console.log(`Current version: ${current.version} (${current.node_count} nodes)`);
      console.log(`Last updated: ${new Date(current.updated_at).toLocaleString()}`);

      if (history.length > 1) {
        console.log(`\nVersion History (${history.length} entries):`);

        for (let i = 0; i < Math.min(history.length, 10); i++) {
          const entry = history[i];
          const date = new Date(entry.updated_at);
          const isCurrent = i === 0;

          console.log(
            `  ${isCurrent ? '→' : ' '} ${entry.version.padEnd(10)} ` +
            `(${entry.node_count} nodes) - ${date.toLocaleDateString()} ${date.toLocaleTimeString()}`
          );
        }

        if (history.length > 10) {
          console.log(`  ... and ${history.length - 10} more entries`);
        }
      }
    }

    // Summary statistics
    console.log('\n' + '='.repeat(80));
    console.log('📊 Summary\n');

    const totalEntries = versions.length;
    const packageCount = Object.keys(byPackage).length;
    const oldestEntry = versions[versions.length - 1];
    const newestEntry = versions[0];

    console.log(`Total packages tracked: ${packageCount}`);
    console.log(`Total version entries: ${totalEntries}`);
    console.log(`Oldest entry: ${new Date(oldestEntry.updated_at).toLocaleDateString()}`);
    console.log(`Newest entry: ${new Date(newestEntry.updated_at).toLocaleDateString()}`);

    // Check for recent updates
    const oneDayAgo = new Date(Date.now() - 24 * 60 * 60 * 1000);
    const recentUpdates = versions.filter(v => new Date(v.updated_at) > oneDayAgo);

    if (recentUpdates.length > 0) {
      console.log(`\n✨ Recent updates (last 24 hours): ${recentUpdates.length}`);
      for (const update of recentUpdates) {
        console.log(`   - ${update.package_name}@${update.version}`);
      }
    }

  } catch (error) {
    console.error('❌ Error reading version history:', (error as Error).message);
  } finally {
    db.close();
  }
}

main().catch(console.error);
