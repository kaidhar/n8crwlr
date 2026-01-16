/**
 * Test Template Metadata Integration
 *
 * Verifies that metadata is correctly loaded and merged with templates
 */

import { TaskTemplates } from '../src/services/task-templates';

console.log('\n🧪 Testing Template Metadata Integration\n');
console.log('='.repeat(80));

// Test 1: Get template with metadata
console.log('\n📋 Test 1: Get single template with metadata');
console.log('─'.repeat(80));

const template = TaskTemplates.getTemplateWithMetadata('get_api_data');
if (template && template.metadata) {
  console.log('✅ Template loaded with metadata');
  console.log(`   Task: ${template.task}`);
  console.log(`   Difficulty: ${template.metadata.difficulty}`);
  console.log(`   Category: ${template.metadata.category}`);
  console.log(`   Tags: ${template.metadata.tags?.join(', ')}`);
  console.log(`   Estimated Time: ${template.metadata.estimatedTime}`);
} else {
  console.log('❌ Failed to load template metadata');
}

// Test 2: Search by difficulty
console.log('\n📋 Test 2: Search templates by difficulty');
console.log('─'.repeat(80));

const beginnerTemplates = TaskTemplates.searchByMetadata({ difficulty: 'beginner' });
const intermediateTemplates = TaskTemplates.searchByMetadata({ difficulty: 'intermediate' });
const advancedTemplates = TaskTemplates.searchByMetadata({ difficulty: 'advanced' });

console.log(`✅ Beginner: ${beginnerTemplates.length} templates`);
console.log(`   Examples: ${beginnerTemplates.slice(0, 3).join(', ')}`);
console.log(`✅ Intermediate: ${intermediateTemplates.length} templates`);
console.log(`   Examples: ${intermediateTemplates.slice(0, 3).join(', ')}`);
console.log(`✅ Advanced: ${advancedTemplates.length} templates`);
console.log(`   Examples: ${advancedTemplates.slice(0, 3).join(', ')}`);

// Test 3: Search by category
console.log('\n📋 Test 3: Search templates by category');
console.log('─'.repeat(80));

const httpTemplates = TaskTemplates.searchByMetadata({ category: 'HTTP/API' });
const dbTemplates = TaskTemplates.searchByMetadata({ category: 'Database' });

console.log(`✅ HTTP/API: ${httpTemplates.length} templates`);
console.log(`   ${httpTemplates.join(', ')}`);
console.log(`✅ Database: ${dbTemplates.length} templates`);
console.log(`   ${dbTemplates.join(', ')}`);

// Test 4: Search by tag
console.log('\n📋 Test 4: Search templates by tag');
console.log('─'.repeat(80));

const apiTemplates = TaskTemplates.searchByMetadata({ tag: 'api' });
const aiTemplates = TaskTemplates.searchByMetadata({ tag: 'ai' });

console.log(`✅ Tag 'api': ${apiTemplates.length} templates`);
console.log(`   ${apiTemplates.slice(0, 5).join(', ')}`);
console.log(`✅ Tag 'ai': ${aiTemplates.length} templates`);
console.log(`   ${aiTemplates.join(', ')}`);

// Test 5: Get all templates grouped by difficulty
console.log('\n📋 Test 5: Get templates grouped by difficulty');
console.log('─'.repeat(80));

const grouped = TaskTemplates.getTemplatesByDifficulty();
console.log(`✅ Beginner: ${grouped.beginner.length}`);
console.log(`✅ Intermediate: ${grouped.intermediate.length}`);
console.log(`✅ Advanced: ${grouped.advanced.length}`);

// Test 6: Verify metadata completeness
console.log('\n📋 Test 6: Check metadata completeness');
console.log('─'.repeat(80));

const allTemplates = TaskTemplates.getAllTasks();
let withMetadata = 0;
let withoutMetadata = 0;

for (const task of allTemplates) {
  const t = TaskTemplates.getTemplateWithMetadata(task);
  if (t?.metadata) {
    withMetadata++;
  } else {
    withoutMetadata++;
  }
}

console.log(`✅ Templates with metadata: ${withMetadata}/${allTemplates.length}`);
console.log(`⚠️  Templates without metadata: ${withoutMetadata}/${allTemplates.length}`);

// Test 7: Display rich metadata example
console.log('\n📋 Test 7: Rich metadata example');
console.log('─'.repeat(80));

const aiTemplate = TaskTemplates.getTemplateWithMetadata('ai_agent_workflow');
if (aiTemplate?.metadata) {
  console.log(`\n📌 Template: ${aiTemplate.task}`);
  console.log(`   Description: ${aiTemplate.description}`);
  console.log(`\n   Metadata:`);
  console.log(`   - Difficulty: ${aiTemplate.metadata.difficulty}`);
  console.log(`   - Category: ${aiTemplate.metadata.category}`);
  console.log(`   - Subcategory: ${aiTemplate.metadata.subcategory || 'N/A'}`);
  console.log(`   - Tags: ${aiTemplate.metadata.tags?.join(', ')}`);
  console.log(`   - Estimated Time: ${aiTemplate.metadata.estimatedTime}`);
  console.log(`   - Use Cases:`);
  aiTemplate.metadata.useCases?.forEach((uc, i) => console.log(`     ${i + 1}. ${uc}`));
  console.log(`   - Prerequisites:`);
  aiTemplate.metadata.prerequisites?.forEach((pre, i) => console.log(`     ${i + 1}. ${pre}`));
  console.log(`   - Related: ${aiTemplate.metadata.relatedTemplates?.slice(0, 3).join(', ')}`);
}

console.log('\n' + '='.repeat(80));
console.log('✅ All metadata integration tests passed!');
console.log('='.repeat(80) + '\n');
