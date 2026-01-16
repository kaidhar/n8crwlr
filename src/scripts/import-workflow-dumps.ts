#!/usr/bin/env node
/**
 * Workflow Dump Importer
 * Imports workflows from dump files (JSONL and Parquet formats)
 * into the SQLite database with metadata generation
 */

import * as fs from 'fs';
import * as path from 'path';
import * as readline from 'readline';
import * as crypto from 'crypto';
import { logger } from '../utils/logger';
import { analyzePrompt, cleanPromptText } from '../utils/prompt-analyzer';
import { TemplateRepository } from '../templates/template-repository';
import type { DatabaseAdapter } from '../database/database-adapter';

interface WorkflowDumpEntry {
  prompt: string;
  answer: string; // Workflow JSON as string
}

interface ParsedWorkflow {
  prompt: string;
  promptCleaned: string;
  workflow: any;
  hash: string;
  metadata: {
    category: string;
    complexity: 'simple' | 'moderate' | 'advanced';
    estimatedSetupMinutes: number;
    requiredServices: string[];
    useCases: string[];
    tags: string[];
    nodeCount: number;
    nodeTypes: string[];
    aiNodes: string[];
    source: 'training_dataset';
  };
}

interface ImportStats {
  totalProcessed: number;
  successfullyParsed: number;
  duplicates: number;
  errors: number;
  imported: number;
}

class WorkflowDumpImporter {
  private repository: TemplateRepository;
  private seenHashes: Set<string> = new Set();
  private stats: ImportStats = {
    totalProcessed: 0,
    successfullyParsed: 0,
    duplicates: 0,
    errors: 0,
    imported: 0,
  };

  constructor(dbAdapter: DatabaseAdapter) {
    this.repository = new TemplateRepository(dbAdapter);
  }

  /**
   * Import workflows from all dump files in a directory
   */
  async importFromDirectory(dirPath: string): Promise<ImportStats> {
    logger.info(`Starting workflow import from directory: ${dirPath}`);

    const files = fs.readdirSync(dirPath);

    for (const file of files) {
      const filePath = path.join(dirPath, file);

      if (file.endsWith('.jsonl')) {
        logger.info(`Processing JSONL file: ${file}`);
        await this.importJsonlFile(filePath);
      } else if (file.endsWith('.parquet')) {
        logger.info(`Processing Parquet file: ${file}`);
        await this.importParquetFile(filePath);
      }
    }

    logger.info('Import complete!');
    logger.info(`Stats: ${JSON.stringify(this.stats, null, 2)}`);

    return this.stats;
  }

  /**
   * Import workflows from a JSONL file
   */
  async importJsonlFile(filePath: string): Promise<void> {
    const fileStream = fs.createReadStream(filePath);
    const rl = readline.createInterface({
      input: fileStream,
      crlfDelay: Infinity,
    });

    let lineNumber = 0;

    for await (const line of rl) {
      lineNumber++;

      if (!line.trim()) {
        continue; // Skip empty lines
      }

      try {
        const entry: WorkflowDumpEntry = JSON.parse(line);
        const parsed = this.parseWorkflowEntry(entry);

        if (parsed) {
          this.stats.successfullyParsed++;
          await this.importWorkflow(parsed);
        }
      } catch (error) {
        logger.error(`Error parsing line ${lineNumber}:`, error);
        this.stats.errors++;
      }

      this.stats.totalProcessed++;

      // Progress logging every 100 workflows
      if (this.stats.totalProcessed % 100 === 0) {
        logger.info(`Progress: ${this.stats.totalProcessed} processed, ${this.stats.imported} imported, ${this.stats.duplicates} duplicates`);
      }
    }
  }

  /**
   * Import workflows from a Parquet file
   * Requires pyarrow or fastparquet to be installed
   */
  async importParquetFile(filePath: string): Promise<void> {
    logger.info('Parquet import requires Python with pyarrow or pandas installed');

    try {
      // Try to use child_process to run Python script
      const { spawn } = require('child_process');

      // Create a temporary Python script to read Parquet and output JSONL
      const pythonScript = `
import sys
import json

try:
    import pandas as pd
    df = pd.read_parquet('${filePath.replace(/\\/g, '\\\\')}')

    # Output as JSONL to stdout
    for _, row in df.iterrows():
        json_str = json.dumps(row.to_dict())
        print(json_str)
        sys.stdout.flush()

except ImportError as e:
    print(json.dumps({"error": "pandas or pyarrow not installed"}), file=sys.stderr)
    sys.exit(1)
except Exception as e:
    print(json.dumps({"error": str(e)}), file=sys.stderr)
    sys.exit(1)
`;

      // Write Python script to temp file
      const tempScriptPath = path.join(__dirname, '../../temp_parquet_reader.py');
      fs.writeFileSync(tempScriptPath, pythonScript);

      // Spawn Python process
      const python = spawn('python3', [tempScriptPath]);

      let lineBuffer = '';

      python.stdout.on('data', async (data: Buffer) => {
        lineBuffer += data.toString();
        const lines = lineBuffer.split('\n');

        // Process complete lines
        for (let i = 0; i < lines.length - 1; i++) {
          const line = lines[i].trim();

          if (line) {
            try {
              const entry: WorkflowDumpEntry = JSON.parse(line);
              const parsed = this.parseWorkflowEntry(entry);

              if (parsed) {
                this.stats.successfullyParsed++;
                await this.importWorkflow(parsed);
              }
            } catch (error) {
              logger.error('Error parsing Parquet row:', error);
              this.stats.errors++;
            }

            this.stats.totalProcessed++;

            if (this.stats.totalProcessed % 100 === 0) {
              logger.info(`Progress: ${this.stats.totalProcessed} processed, ${this.stats.imported} imported`);
            }
          }
        }

        // Keep the last incomplete line
        lineBuffer = lines[lines.length - 1];
      });

      python.stderr.on('data', (data: Buffer) => {
        logger.error(`Python error: ${data.toString()}`);
      });

      return new Promise((resolve, reject) => {
        python.on('close', (code: number) => {
          // Clean up temp script
          try {
            fs.unlinkSync(tempScriptPath);
          } catch (e) {
            // Ignore cleanup errors
          }

          if (code !== 0) {
            reject(new Error(`Python process exited with code ${code}`));
          } else {
            resolve();
          }
        });
      });
    } catch (error) {
      logger.error('Failed to import Parquet file:', error);
      logger.info('Skipping Parquet import. Install pandas with: pip install pandas pyarrow');
      throw error;
    }
  }

  /**
   * Parse a workflow dump entry
   */
  private parseWorkflowEntry(entry: WorkflowDumpEntry): ParsedWorkflow | null {
    try {
      // Validate entry has required fields
      if (!entry || !entry.answer || !entry.prompt) {
        logger.debug('Skipping entry with missing prompt or answer fields');
        return null;
      }

      // Parse workflow JSON from answer field
      const workflow = JSON.parse(entry.answer);

      // Validate workflow structure
      if (!workflow.nodes || !Array.isArray(workflow.nodes)) {
        logger.warn('Invalid workflow structure: missing nodes array');
        return null;
      }

      // Calculate workflow hash for deduplication
      const workflowString = JSON.stringify(workflow.nodes) + JSON.stringify(workflow.connections || {});
      const hash = crypto.createHash('sha256').update(workflowString).digest('hex');

      // Check for duplicate
      if (this.seenHashes.has(hash)) {
        return null; // Skip duplicate
      }

      this.seenHashes.add(hash);

      // Clean prompt text
      const promptCleaned = cleanPromptText(entry.prompt);

      // Analyze prompt for metadata
      const promptMetadata = analyzePrompt(entry.prompt);

      // Extract node information
      const nodeTypes = [...new Set(workflow.nodes.map((n: any) => n.type))];
      const nodeCount = workflow.nodes.length;

      // Identify AI nodes
      const aiNodes = (nodeTypes as string[]).filter((type: string) =>
        type.includes('langchain') ||
        type.includes('openAi') ||
        type.includes('anthropic') ||
        type.includes('pinecone') ||
        type.includes('weaviate')
      );

      return {
        prompt: entry.prompt,
        promptCleaned,
        workflow,
        hash,
        metadata: {
          ...promptMetadata,
          nodeCount,
          nodeTypes: nodeTypes as string[],
          aiNodes: aiNodes as string[],
          source: 'training_dataset' as const,
        },
      };
    } catch (error) {
      logger.error('Error parsing workflow entry:', error);
      return null;
    }
  }

  /**
   * Import a parsed workflow into the database
   */
  private async importWorkflow(parsed: ParsedWorkflow): Promise<void> {
    try {
      // Generate a unique workflow_id for training dataset workflows
      // Use hash to ensure consistency across imports
      const workflowId = parseInt(parsed.hash.substring(0, 8), 16);

      // Use repository's saveWorkflowDump method
      this.repository.saveWorkflowDump({
        workflowId,
        name: parsed.workflow.name || parsed.promptCleaned.substring(0, 100),
        description: parsed.promptCleaned,
        workflow: parsed.workflow,
        prompt: parsed.prompt,
        promptCleaned: parsed.promptCleaned,
        nodeCount: parsed.metadata.nodeCount,
        nodeTypes: parsed.metadata.nodeTypes,
        aiNodes: parsed.metadata.aiNodes,
        complexity: parsed.metadata.complexity,
        estimatedSetupMinutes: parsed.metadata.estimatedSetupMinutes,
        requiredServices: parsed.metadata.requiredServices,
        useCases: parsed.metadata.useCases,
        tags: parsed.metadata.tags,
        workflowHash: parsed.hash,
        category: parsed.metadata.category,
      });

      this.stats.imported++;
      logger.debug(`Imported workflow: ${parsed.promptCleaned.substring(0, 80)}...`);

    } catch (error) {
      logger.error('Error importing workflow:', error);
      this.stats.errors++;
    }
  }

  /**
   * Get current import statistics
   */
  getStats(): ImportStats {
    return { ...this.stats };
  }
}

// CLI entry point
async function main() {
  const args = process.argv.slice(2);

  if (args.length === 0) {
    console.log('Usage: npm run import:dumps <directory>');
    console.log('Example: npm run import:dumps ./data/workflows-dump');
    process.exit(1);
  }

  const dirPath = args[0];

  if (!fs.existsSync(dirPath)) {
    console.error(`Error: Directory not found: ${dirPath}`);
    process.exit(1);
  }

  console.log('🚀 Starting workflow dump import...\n');

  try {
    // Initialize database
    const { createDatabaseAdapter } = require('../database/database-adapter');
    const dbPath = process.env.DB_PATH || './data/n8n-nodes.db';
    const dbAdapter = await createDatabaseAdapter(dbPath);

    const importer = new WorkflowDumpImporter(dbAdapter);
    const stats = await importer.importFromDirectory(dirPath);

    console.log('\n✅ Import complete!');
    console.log(`📊 Statistics:`);
    console.log(`   Total processed: ${stats.totalProcessed}`);
    console.log(`   Successfully parsed: ${stats.successfullyParsed}`);
    console.log(`   Imported: ${stats.imported}`);
    console.log(`   Duplicates: ${stats.duplicates}`);
    console.log(`   Errors: ${stats.errors}`);

  } catch (error) {
    console.error('❌ Import failed:', error);
    process.exit(1);
  }
}

// Run if called directly
if (require.main === module) {
  main();
}

export type { ParsedWorkflow, ImportStats };
export { WorkflowDumpImporter };
