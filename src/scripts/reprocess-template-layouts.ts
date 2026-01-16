#!/usr/bin/env node
/**
 * Reprocess all workflow templates to apply horizontal layout engine
 * Fixes templates that were imported with vertical layouts
 */

import { createDatabaseAdapter } from '../database/database-adapter';
import { WorkflowLayoutEngine } from '../services/workflow-layout-engine';

async function reprocessTemplates() {
  console.log('🔄 Reprocessing workflow templates with horizontal layout...\n');

  const dbPath = process.env.NODE_DB_PATH || './data/nodes.db';
  const db = await createDatabaseAdapter(dbPath);
  const layoutEngine = new WorkflowLayoutEngine();

  try {
    // Get all templates
    const templates = db.prepare('SELECT id, name, workflow_json FROM templates').all();
    console.log(`Found ${templates.length} templates to reprocess\n`);

    let processed = 0;
    let skipped = 0;
    let errors = 0;

    for (const template of templates) {
      try {
        const workflow = JSON.parse(template.workflow_json);

        // Skip if no nodes
        if (!workflow.nodes || workflow.nodes.length === 0) {
          skipped++;
          continue;
        }

        // Filter out existing sticky notes
        const regularNodes = workflow.nodes.filter((n: any) =>
          n.type !== 'n8n-nodes-base.stickyNote'
        );

        if (regularNodes.length === 0) {
          skipped++;
          continue;
        }

        // Apply horizontal layout
        const { nodes: layoutedNodes, stickyNotes } = layoutEngine.applyConnectionAwareLayout(
          regularNodes as any,
          workflow.connections || {}
        );

        // Create updated workflow
        const updatedWorkflow = {
          ...workflow,
          nodes: [...stickyNotes, ...layoutedNodes]
        };

        // Update in database
        db.prepare('UPDATE templates SET workflow_json = ? WHERE id = ?').run(
          JSON.stringify(updatedWorkflow),
          template.id
        );

        processed++;
        console.log(`✓ Processed: ${template.name}`);

      } catch (error: any) {
        errors++;
        console.log(`✗ Error processing ${template.name}: ${error.message}`);
      }
    }

    console.log(`\n✨ Reprocessing complete!`);
    console.log(`   Processed: ${processed}`);
    console.log(`   Skipped: ${skipped}`);
    console.log(`   Errors: ${errors}`);

    db.close();

  } catch (error: any) {
    console.error('❌ Error:', error.message);
    db.close();
    process.exit(1);
  }
}

reprocessTemplates().catch(console.error);
