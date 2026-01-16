/**
 * Add Rich Metadata to Task Templates
 *
 * Generates and adds metadata to task templates based on:
 * - Template structure and complexity
 * - Existing categories
 * - Node types
 * - Description and notes analysis
 */

import { TaskTemplates, TaskTemplate } from '../src/services/task-templates';
import * as fs from 'fs';
import * as path from 'path';

interface TemplateMetadata {
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  category: string;
  subcategory?: string;
  tags: string[];
  useCases: string[];
  prerequisites: string[];
  relatedTemplates: string[];
  estimatedTime: string;
  version: string;
}

class MetadataGenerator {
  private categories: Record<string, string[]>;
  private allTemplates: string[];

  constructor() {
    this.categories = TaskTemplates.getTaskCategories();
    this.allTemplates = TaskTemplates.getAllTasks();
  }

  generateMetadata(taskName: string): TemplateMetadata {
    const template = TaskTemplates.getTemplate(taskName);
    if (!template) {
      throw new Error(`Template not found: ${taskName}`);
    }

    return {
      difficulty: this.inferDifficulty(template),
      category: this.findCategory(taskName),
      subcategory: this.inferSubcategory(template),
      tags: this.generateTags(template),
      useCases: this.extractUseCases(template),
      prerequisites: this.inferPrerequisites(template),
      relatedTemplates: this.findRelatedTemplates(taskName, template),
      estimatedTime: this.estimateTime(template),
      version: '2.14.4'
    };
  }

  private inferDifficulty(template: TaskTemplate): 'beginner' | 'intermediate' | 'advanced' {
    let complexity = 0;

    // Check configuration complexity
    const configKeys = Object.keys(template.configuration || {});
    complexity += configKeys.length;

    // Check nested objects
    for (const value of Object.values(template.configuration || {})) {
      if (typeof value === 'object' && value !== null) {
        complexity += 2;
      }
    }

    // Check required fields
    complexity += (template.userMustProvide?.length || 0) * 2;

    // Check expression examples (indicates more advanced usage)
    complexity += (template.expressionExamples?.length || 0) * 3;

    // AI and workflow control nodes are generally advanced
    if (template.nodeType.includes('langchain') ||
        template.nodeType.includes('executeWorkflow') ||
        template.nodeType.includes('code')) {
      complexity += 10;
    }

    // Triggers and basic nodes are beginner-friendly
    if (template.nodeType.includes('Trigger') ||
        template.nodeType.includes('webhook') ||
        template.task.includes('get_api_data') ||
        template.task.includes('send_slack_message')) {
      complexity -= 5;
    }

    if (complexity < 8) return 'beginner';
    if (complexity < 20) return 'intermediate';
    return 'advanced';
  }

  private findCategory(taskName: string): string {
    for (const [category, tasks] of Object.entries(this.categories)) {
      if (tasks.includes(taskName)) {
        return category;
      }
    }
    return 'Uncategorized';
  }

  private inferSubcategory(template: TaskTemplate): string | undefined {
    const nodeType = template.nodeType;

    if (nodeType.includes('httpRequest')) {
      if (template.configuration.method === 'GET') return 'Data Retrieval';
      if (template.configuration.method === 'POST') return 'Data Submission';
      if (template.configuration.method === 'PUT') return 'Data Update';
      if (template.configuration.method === 'DELETE') return 'Data Deletion';
    }

    if (nodeType.includes('postgres') || nodeType.includes('mysql')) return 'SQL Databases';
    if (nodeType.includes('mongo') || nodeType.includes('redis')) return 'NoSQL Databases';
    if (nodeType.includes('slack') || nodeType.includes('email') || nodeType.includes('discord')) return 'Team Communication';
    if (nodeType.includes('drive') || nodeType.includes('s3')) return 'File Storage';
    if (nodeType.includes('jira') || nodeType.includes('asana') || nodeType.includes('trello')) return 'Project Tracking';
    if (nodeType.includes('langchain')) return 'AI Integration';
    if (nodeType.includes('schedule')) return 'Time-Based';
    if (nodeType.includes('if') || nodeType.includes('switch')) return 'Branching';
    if (nodeType.includes('merge')) return 'Data Combination';

    return undefined;
  }

  private generateTags(template: TaskTemplate): string[] {
    const tags = new Set<string>();

    // Add node type tag
    const nodeType = template.nodeType.split('.').pop();
    if (nodeType) tags.add(nodeType);

    // Extract from description
    const desc = template.description.toLowerCase();
    if (desc.includes('api')) tags.add('api');
    if (desc.includes('webhook')) tags.add('webhook');
    if (desc.includes('database')) tags.add('database');
    if (desc.includes('email') || desc.includes('message')) tags.add('communication');
    if (desc.includes('schedule') || desc.includes('trigger')) tags.add('automation');
    if (desc.includes('ai') || desc.includes('langchain')) tags.add('ai');
    if (desc.includes('transform') || desc.includes('process')) tags.add('data-processing');
    if (desc.includes('error')) tags.add('error-handling');
    if (desc.includes('wait') || desc.includes('loop')) tags.add('flow-control');
    if (desc.includes('file') || desc.includes('binary')) tags.add('files');

    // Add HTTP method tags
    if (template.configuration.method) {
      tags.add(template.configuration.method.toLowerCase());
    }

    // Add operation type tags
    if (template.configuration.operation) {
      tags.add(template.configuration.operation);
    }

    return Array.from(tags);
  }

  private extractUseCases(template: TaskTemplate): string[] {
    const useCases: string[] = [];

    // Extract from description
    const desc = template.description;

    if (desc.includes('GET') || desc.includes('retrieve')) {
      useCases.push('Fetching data from external APIs');
    }
    if (desc.includes('POST') || desc.includes('send') || desc.includes('submit')) {
      useCases.push('Submitting data to external services');
    }
    if (desc.includes('webhook')) {
      useCases.push('Receiving real-time events');
    }
    if (desc.includes('database') || desc.includes('query')) {
      useCases.push('Database operations and data persistence');
    }
    if (desc.includes('transform') || desc.includes('process')) {
      useCases.push('Data transformation and manipulation');
    }
    if (desc.includes('schedule') || desc.includes('trigger')) {
      useCases.push('Automated periodic tasks');
    }
    if (desc.includes('message') || desc.includes('notification')) {
      useCases.push('Team notifications and alerts');
    }
    if (desc.includes('ai') || desc.includes('langchain')) {
      useCases.push('AI-powered automation and decision making');
    }
    if (desc.includes('error')) {
      useCases.push('Error monitoring and recovery');
    }
    if (desc.includes('file') || desc.includes('upload') || desc.includes('download')) {
      useCases.push('File management and storage');
    }

    // Extract from notes
    if (template.notes) {
      for (const note of template.notes) {
        const noteLower = note.toLowerCase();
        if (noteLower.includes('use for') || noteLower.includes('useful for')) {
          useCases.push(note);
        }
      }
    }

    return useCases.length > 0 ? useCases.slice(0, 3) : ['General workflow automation'];
  }

  private inferPrerequisites(template: TaskTemplate): string[] {
    const prereqs: string[] = [];

    // Check for authentication
    if (template.configuration.authentication || template.configuration.credential) {
      prereqs.push('API credentials or authentication token');
    }

    // Check for specific services
    const nodeType = template.nodeType;
    if (nodeType.includes('slack')) prereqs.push('Slack workspace and app credentials');
    if (nodeType.includes('postgres')) prereqs.push('PostgreSQL database connection details');
    if (nodeType.includes('mysql')) prereqs.push('MySQL database connection details');
    if (nodeType.includes('mongo')) prereqs.push('MongoDB connection string');
    if (nodeType.includes('redis')) prereqs.push('Redis server connection details');
    if (nodeType.includes('googleDrive')) prereqs.push('Google Drive API credentials');
    if (nodeType.includes('awsS3')) prereqs.push('AWS S3 bucket and access keys');
    if (nodeType.includes('jira')) prereqs.push('Jira instance URL and API token');
    if (nodeType.includes('github')) prereqs.push('GitHub personal access token');
    if (nodeType.includes('langchain')) prereqs.push('LangChain API key or model access');

    // Check for webhook requirements
    if (nodeType.includes('webhook')) {
      prereqs.push('Publicly accessible n8n instance (or tunnel for development)');
    }

    return prereqs;
  }

  private findRelatedTemplates(taskName: string, template: TaskTemplate): string[] {
    const related = new Set<string>();

    // Find templates in same category
    const category = this.findCategory(taskName);
    const categoryTemplates = this.categories[category] || [];

    // Add 2-3 templates from same category
    for (const t of categoryTemplates) {
      if (t !== taskName && related.size < 3) {
        related.add(t);
      }
    }

    // Find templates with same node type
    for (const t of this.allTemplates) {
      const otherTemplate = TaskTemplates.getTemplate(t);
      if (otherTemplate && otherTemplate.nodeType === template.nodeType && t !== taskName) {
        if (related.size < 5) {
          related.add(t);
        }
      }
    }

    // Add specific relationships
    if (taskName.includes('get_api_data')) {
      related.add('post_json_request');
      related.add('call_api_with_auth');
    }
    if (taskName.includes('webhook')) {
      related.add('receive_webhook');
      related.add('webhook_with_response');
    }
    if (taskName.includes('ai') || taskName.includes('langchain')) {
      related.add('chat_with_ai');
      related.add('ai_agent_workflow');
    }

    return Array.from(related).slice(0, 5);
  }

  private estimateTime(template: TaskTemplate): string {
    const difficulty = this.inferDifficulty(template);
    const hasAuth = template.configuration.authentication || template.configuration.credential;
    const requiredFields = template.userMustProvide?.length || 0;

    let minutes = 5; // Base time

    if (difficulty === 'intermediate') minutes = 10;
    if (difficulty === 'advanced') minutes = 20;

    if (hasAuth) minutes += 5;
    if (requiredFields > 3) minutes += 5;
    if (template.expressionExamples && template.expressionExamples.length > 2) minutes += 5;

    if (minutes < 10) return '5-10 min';
    if (minutes < 15) return '10-15 min';
    if (minutes < 25) return '15-25 min';
    return '20-30 min';
  }

  generateReport(): void {
    console.log('\n📊 METADATA GENERATION REPORT\n');
    console.log('─'.repeat(80));

    const tasks = this.allTemplates;
    const categoryCounts: Record<string, number> = {};
    const difficultyCount = { beginner: 0, intermediate: 0, advanced: 0 };

    for (const task of tasks) {
      const metadata = this.generateMetadata(task);
      const category = metadata.category;
      categoryCounts[category] = (categoryCounts[category] || 0) + 1;
      difficultyCount[metadata.difficulty]++;
    }

    console.log('📈 Difficulty Distribution:');
    console.log(`  Beginner: ${difficultyCount.beginner}`);
    console.log(`  Intermediate: ${difficultyCount.intermediate}`);
    console.log(`  Advanced: ${difficultyCount.advanced}`);

    console.log('\n📁 Category Distribution:');
    for (const [category, count] of Object.entries(categoryCounts).sort((a, b) => b[1] - a[1])) {
      console.log(`  ${category}: ${count}`);
    }

    console.log('\n─'.repeat(80));
    console.log(`✅ Generated metadata for ${tasks.length} templates\n`);
  }

  exportMetadataJSON(): void {
    const metadata: Record<string, TemplateMetadata> = {};

    for (const task of this.allTemplates) {
      metadata[task] = this.generateMetadata(task);
    }

    const outputPath = path.join(__dirname, '../data/template-metadata.json');
    fs.mkdirSync(path.dirname(outputPath), { recursive: true });
    fs.writeFileSync(outputPath, JSON.stringify(metadata, null, 2));

    console.log(`\n💾 Metadata exported to: ${outputPath}\n`);
  }
}

// Run generator
const generator = new MetadataGenerator();
generator.generateReport();
generator.exportMetadataJSON();

console.log('✅ Metadata generation complete!\n');
