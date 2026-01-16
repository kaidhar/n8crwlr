#!/usr/bin/env node
/**
 * Import Error Handling Templates
 *
 * Imports curated error handling workflow templates into the database.
 * These templates demonstrate production-ready error handling patterns.
 */

import * as fs from 'fs';
import * as path from 'path';
import * as crypto from 'crypto';
import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateRepository } from '../src/templates/template-repository';
import { logger } from '../src/utils/logger';

interface WorkflowTemplate {
  name: string;
  nodes: any[];
  connections: any;
  active: boolean;
  settings?: any;
  versionId?: string;
  id?: string;
  meta?: any;
  tags?: any[];
}

interface TemplateMetadata {
  name: string;
  description: string;
  complexity: 'simple' | 'moderate' | 'advanced';
  estimatedSetupMinutes: number;
  tags: string[];
  useCases: string[];
  requiredServices: string[];
  prompt: string;
  category: string;
}

const TEMPLATE_METADATA: Record<string, TemplateMetadata> = {
  'global-error-handler': {
    name: 'Global Error Handler with Logging and Notifications',
    description: 'Comprehensive error handler that catches all workflow errors, logs them to database and file, and sends Slack notifications. Uses Error Trigger node to capture errors globally.',
    complexity: 'moderate',
    estimatedSetupMinutes: 15,
    tags: ['error-handling', 'logging', 'notifications', 'production', 'monitoring'],
    useCases: [
      'Global workflow error monitoring',
      'Error logging and tracking',
      'Team error notifications',
      'Production error management'
    ],
    requiredServices: ['PostgreSQL', 'Slack'],
    prompt: 'Create a global error handler that catches all workflow errors, logs them to database and file, and sends Slack notifications',
    category: 'error-handling'
  },
  'retry-exponential-backoff': {
    name: 'HTTP Request with Exponential Backoff Retry',
    description: 'Implements retry logic with exponential backoff for HTTP requests. Automatically retries failed requests with increasing delays (1s, 2s, 4s, 8s) to prevent overwhelming APIs. Includes retry attempt logging and final failure notifications.',
    complexity: 'moderate',
    estimatedSetupMinutes: 20,
    tags: ['error-handling', 'retry', 'backoff', 'http', 'resilience', 'production'],
    useCases: [
      'API request retry with backoff',
      'Handling intermittent API failures',
      'Preventing API rate limit issues',
      'Resilient external service calls'
    ],
    requiredServices: ['Slack'],
    prompt: 'Create an HTTP request workflow with exponential backoff retry that tries up to 5 times with delays of 1s, 2s, 4s, 8s',
    category: 'error-handling'
  },
  'error-notification-system': {
    name: 'Error Notification System with Smart Routing',
    description: 'Centralized error notification system that receives errors via webhook and routes them based on severity. Critical errors trigger both Slack alerts and email notifications to on-call team, while standard errors are logged and sent to monitoring channels.',
    complexity: 'advanced',
    estimatedSetupMinutes: 25,
    tags: ['error-handling', 'notifications', 'routing', 'alerting', 'production', 'on-call'],
    useCases: [
      'Centralized error notification hub',
      'Severity-based alert routing',
      'On-call team notifications',
      'Multi-channel error alerts'
    ],
    requiredServices: ['PostgreSQL', 'Slack', 'Email/SMTP'],
    prompt: 'Create an error notification system that receives errors via webhook and routes them to appropriate channels based on severity',
    category: 'error-handling'
  },
  'graceful-degradation': {
    name: 'Graceful Degradation with Fallback Chain',
    description: 'Implements graceful degradation pattern with multiple fallback levels. Attempts primary API, falls back to secondary API on failure, and finally serves cached data if both fail. Returns data source information and freshness indicators to clients.',
    complexity: 'advanced',
    estimatedSetupMinutes: 30,
    tags: ['error-handling', 'fallback', 'resilience', 'caching', 'degradation', 'production'],
    useCases: [
      'Multi-level API fallback',
      'High availability data serving',
      'Graceful service degradation',
      'Cache-based fallback strategies'
    ],
    requiredServices: ['PostgreSQL', 'Multiple APIs'],
    prompt: 'Create a graceful degradation workflow that tries primary API, falls back to secondary API, and finally uses cached data',
    category: 'error-handling'
  },
  'circuit-breaker-pattern': {
    name: 'Circuit Breaker Pattern with Auto-Recovery',
    description: 'Production-ready circuit breaker implementation that tracks API failure rates and automatically opens circuit after threshold (5 failures). Performs periodic health checks and auto-recovers when service is healthy. Prevents cascading failures.',
    complexity: 'advanced',
    estimatedSetupMinutes: 35,
    tags: ['error-handling', 'circuit-breaker', 'resilience', 'auto-recovery', 'production', 'monitoring'],
    useCases: [
      'API failure protection',
      'Preventing cascading failures',
      'Automatic service recovery',
      'Failure rate tracking'
    ],
    requiredServices: ['PostgreSQL', 'Slack'],
    prompt: 'Create a circuit breaker pattern that tracks failures, opens circuit after 5 failures, and auto-recovers with health checks',
    category: 'error-handling'
  }
};

async function importErrorTemplates(): Promise<void> {
  console.log('🚀 Importing Error Handling Templates\n');

  // Initialize database
  const dbPath = path.resolve(__dirname, '../data/nodes.db');
  const db = await createDatabaseAdapter(dbPath);
  const templateRepo = new TemplateRepository(db);

  // Get template directory
  const templateDir = path.resolve(__dirname, '../src/templates/error-handling');

  if (!fs.existsSync(templateDir)) {
    console.error(`❌ Template directory not found: ${templateDir}`);
    process.exit(1);
  }

  // Get all JSON files
  const files = fs.readdirSync(templateDir).filter(f => f.endsWith('.json'));

  if (files.length === 0) {
    console.error('❌ No template files found');
    process.exit(1);
  }

  console.log(`📁 Found ${files.length} template files\n`);

  let successCount = 0;
  let errorCount = 0;

  for (const file of files) {
    const filePath = path.join(templateDir, file);
    const templateId = path.basename(file, '.json');

    try {
      // Read workflow JSON
      const workflowJson = fs.readFileSync(filePath, 'utf-8');
      const workflow: WorkflowTemplate = JSON.parse(workflowJson);

      // Get metadata
      const metadata = TEMPLATE_METADATA[templateId];
      if (!metadata) {
        console.warn(`⚠️  No metadata found for ${templateId}, skipping`);
        continue;
      }

      // Calculate workflow hash for deduplication
      const workflowHash = crypto
        .createHash('sha256')
        .update(JSON.stringify(workflow))
        .digest('hex');

      // Extract node types
      const nodeTypes = workflow.nodes.map(n => n.type);

      // Find AI/LangChain nodes
      const aiNodes = nodeTypes.filter(nt =>
        nt.includes('langchain') ||
        nt.includes('openAi') ||
        nt.includes('anthropic')
      );

      // Generate workflow ID (use hash of name for consistency)
      const workflowId = Math.abs(
        crypto.createHash('md5').update(metadata.name).digest().readInt32BE(0)
      );

      // Import using TemplateRepository.saveWorkflowDump
      templateRepo.saveWorkflowDump({
        workflowId,
        name: metadata.name,
        description: metadata.description,
        workflow,
        prompt: metadata.prompt,
        promptCleaned: metadata.prompt,
        nodeCount: workflow.nodes.length,
        nodeTypes,
        aiNodes,
        complexity: metadata.complexity,
        estimatedSetupMinutes: metadata.estimatedSetupMinutes,
        requiredServices: metadata.requiredServices,
        useCases: metadata.useCases,
        tags: metadata.tags,
        workflowHash,
        category: metadata.category
      });

      console.log(`✅ ${metadata.name}`);
      console.log(`   - Nodes: ${workflow.nodes.length}`);
      console.log(`   - Complexity: ${metadata.complexity}`);
      console.log(`   - Setup time: ${metadata.estimatedSetupMinutes} minutes`);
      console.log('');

      successCount++;
    } catch (error) {
      console.error(`❌ Failed to import ${file}:`, error);
      errorCount++;
    }
  }

  // Get final statistics
  const totalTemplates = templateRepo.getTemplateCount();

  console.log('\n' + '='.repeat(60));
  console.log('📊 Import Summary');
  console.log('='.repeat(60));
  console.log(`✅ Successfully imported: ${successCount}`);
  console.log(`❌ Failed: ${errorCount}`);
  console.log(`📦 Total templates in database: ${totalTemplates}`);
  console.log('');

  // Rebuild FTS5 index for search
  templateRepo.rebuildTemplateFTS();
  console.log('🔍 Rebuilt FTS5 search index');

  // Show sample searches
  console.log('\n' + '='.repeat(60));
  console.log('🔎 Sample Template Searches');
  console.log('='.repeat(60));

  const errorHandlingTemplates = templateRepo.searchTemplates('error handling', 10, 0);
  console.log(`\nSearch "error handling": ${errorHandlingTemplates.length} results`);
  errorHandlingTemplates.slice(0, 3).forEach(t => {
    console.log(`  - ${t.name}`);
  });

  const retryTemplates = templateRepo.searchTemplates('retry', 10, 0);
  console.log(`\nSearch "retry": ${retryTemplates.length} results`);
  retryTemplates.slice(0, 3).forEach(t => {
    console.log(`  - ${t.name}`);
  });

  const circuitBreakerTemplates = templateRepo.searchTemplates('circuit breaker', 10, 0);
  console.log(`\nSearch "circuit breaker": ${circuitBreakerTemplates.length} results`);
  circuitBreakerTemplates.slice(0, 3).forEach(t => {
    console.log(`  - ${t.name}`);
  });

  console.log('\n✨ Import complete!\n');

  // Close database
  if ('close' in db && typeof db.close === 'function') {
    db.close();
  }
}

// Run import
importErrorTemplates().catch(error => {
  console.error('❌ Import failed:', error);
  process.exit(1);
});
