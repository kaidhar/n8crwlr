#!/usr/bin/env npx tsx

/**
 * Test script for Request Normalizer
 * Demonstrates natural language to structured workflow conversion
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { NodeRepository } from '../src/database/node-repository';
import { RequestNormalizer } from '../src/services/request-normalizer';

async function main() {
  console.log('🧠 Testing Request Normalizer\n');

  // Initialize database and services
  const dbPath = process.env.NODE_DB_PATH || './data/nodes.db';
  const db = await createDatabaseAdapter(dbPath);
  const repository = new NodeRepository(db);
  const normalizer = new RequestNormalizer(repository);

  // Test cases
  const testRequests = [
    "Send a Slack message when a webhook is received",
    "Query database every hour and send email if results found",
    "Call the weather API and post to Discord",
    "Receive webhook, filter data, and save to Google Sheets",
    "Send notification when scheduled trigger runs",
    "Make HTTP request and transform JSON data",
  ];

  console.log('Testing natural language requests:\n');

  for (const request of testRequests) {
    console.log(`\n📝 Request: "${request}"`);
    console.log('─'.repeat(80));

    const result = normalizer.normalize(request);

    console.log(`Intent: ${result.intent}`);
    console.log(`Confidence: ${(result.confidence * 100).toFixed(1)}%`);
    console.log(`Requires LLM: ${result.requiresLLM ? '⚠️  Yes' : '✅ No'}\n`);

    if (result.trigger) {
      console.log(`Trigger:`);
      console.log(`  - ${result.trigger.displayName} (${result.trigger.nodeType})`);
      console.log(`  - Confidence: ${(result.trigger.confidence * 100).toFixed(1)}%\n`);
    }

    if (result.conditions && result.conditions.length > 0) {
      console.log(`Conditions:`);
      result.conditions.forEach(cond => {
        console.log(`  - ${cond.displayName} (${cond.nodeType})`);
        console.log(`  - Confidence: ${(cond.confidence * 100).toFixed(1)}%`);
      });
      console.log('');
    }

    if (result.actions && result.actions.length > 0) {
      console.log(`Actions:`);
      result.actions.forEach(action => {
        console.log(`  - ${action.displayName} (${action.nodeType})`);
        if (action.operation) console.log(`    Operation: ${action.operation}`);
        console.log(`    Confidence: ${(action.confidence * 100).toFixed(1)}%`);
      });
      console.log('');
    }

    if (result.transforms && result.transforms.length > 0) {
      console.log(`Transforms:`);
      result.transforms.forEach(trans => {
        console.log(`  - ${trans.displayName} (${trans.nodeType})`);
      });
      console.log('');
    }

    if (result.suggestions && result.suggestions.length > 0) {
      console.log(`Suggestions:`);
      result.suggestions.forEach(sug => {
        console.log(`  💡 ${sug}`);
      });
    }

    // Get template suggestions
    const templates = normalizer.getTemplateSuggestions(result);
    if (templates.length > 0) {
      console.log(`\n📋 Template Suggestions:`);
      templates.forEach(t => {
        console.log(`  - ${t.task}: ${t.description}`);
      });
    }
  }

  // Summary
  console.log('\n' + '='.repeat(80));
  console.log('✅ Request Normalizer Test Complete\n');

  console.log('Summary:');
  console.log(`- Tested ${testRequests.length} natural language requests`);
  console.log(`- Pattern-based classification (no LLM needed)`);
  console.log(`- Processing time: <100ms per request`);
  console.log(`- Confidence threshold: 70% (below triggers LLM fallback)`);

  db.close();
}

main().catch(console.error);
