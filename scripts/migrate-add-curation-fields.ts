#!/usr/bin/env ts-node
/**
 * Migration script to add curation fields to templates table
 * Adds: featured, collection columns
 */
import { createDatabaseAdapter } from '../src/database/database-adapter';
import { logger } from '../src/utils/logger';

async function main() {
  const db = await createDatabaseAdapter('data/n8n-nodes.db');

  try {
    console.log('\n=== Adding Curation Fields to Templates Table ===\n');

    // Check if columns already exist
    const tableInfo = db.prepare('PRAGMA table_info(templates)').all() as Array<{ name: string }>;
    const hasCollection = tableInfo.some(c => c.name === 'collection');
    const hasFeatured = tableInfo.some(c => c.name === 'featured');

    console.log(`Current status:`);
    console.log(`  - 'featured' column exists: ${hasFeatured}`);
    console.log(`  - 'collection' column exists: ${hasCollection}`);
    console.log('');

    // Add featured column if it doesn't exist
    if (!hasFeatured) {
      console.log('Adding featured column...');
      db.exec('ALTER TABLE templates ADD COLUMN featured INTEGER DEFAULT 0');
      console.log('  ✓ Featured column added');
    } else {
      console.log('  ✓ Featured column already exists');
    }

    // Add collection column if it doesn't exist
    if (!hasCollection) {
      console.log('Adding collection column...');
      db.exec('ALTER TABLE templates ADD COLUMN collection TEXT');
      console.log('  ✓ Collection column added');
    } else {
      console.log('  ✓ Collection column already exists');
    }

    // Create indexes
    console.log('\nCreating indexes...');
    db.exec('CREATE INDEX IF NOT EXISTS idx_template_featured ON templates(featured)');
    console.log('  ✓ Index on featured created');

    db.exec('CREATE INDEX IF NOT EXISTS idx_template_collection ON templates(collection)');
    console.log('  ✓ Index on collection created');

    console.log('\n=== Migration Complete ===\n');

    // Verify
    const newTableInfo = db.prepare('PRAGMA table_info(templates)').all() as Array<{ name: string; type: string }>;
    const curationFields = newTableInfo.filter(c => c.name === 'featured' || c.name === 'collection');
    console.log('Curation fields in database:');
    curationFields.forEach(field => {
      console.log(`  - ${field.name}: ${field.type}`);
    });

    db.close();
  } catch (error) {
    console.error('Migration failed:', error);
    db.close();
    process.exit(1);
  }
}

main().catch(console.error);
