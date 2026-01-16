/**
 * Validate Task Templates
 *
 * Checks all task templates for:
 * - Required fields present
 * - Valid structure
 * - Expression syntax
 * - Reasonable configurations
 */

import { TaskTemplates } from '../src/services/task-templates';

interface ValidationIssue {
  template: string;
  severity: 'error' | 'warning' | 'info';
  field?: string;
  message: string;
}

class TemplateValidator {
  private issues: ValidationIssue[] = [];

  validate(): ValidationIssue[] {
    const tasks = TaskTemplates.getAllTasks();
    console.log(`\n📋 Validating ${tasks.length} task templates...\n`);

    for (const task of tasks) {
      this.validateTemplate(task);
    }

    return this.issues;
  }

  private validateTemplate(taskName: string): void {
    const template = TaskTemplates.getTemplate(taskName);
    if (!template) {
      this.addIssue(taskName, 'error', undefined, 'Template not found');
      return;
    }

    // Check required fields
    this.validateRequiredFields(taskName, template);

    // Validate node type format
    this.validateNodeType(taskName, template);

    // Validate configuration structure
    this.validateConfiguration(taskName, template);

    // Validate userMustProvide
    this.validateUserMustProvide(taskName, template);

    // Validate expression examples
    this.validateExpressionExamples(taskName, template);

    // Validate notes
    this.validateNotes(taskName, template);
  }

  private validateRequiredFields(taskName: string, template: any): void {
    const required = ['task', 'description', 'nodeType', 'configuration', 'userMustProvide'];

    for (const field of required) {
      if (!template[field] && template[field] !== false && template[field] !== 0) {
        this.addIssue(taskName, 'error', field, 'Required field missing');
      }
    }

    // Check task matches taskName
    if (template.task !== taskName) {
      this.addIssue(taskName, 'error', 'task', `Task mismatch: "${template.task}" !== "${taskName}"`);
    }
  }

  private validateNodeType(taskName: string, template: any): void {
    if (!template.nodeType) return;

    // Should start with 'nodes-base.' or 'n8n-nodes-base.'
    if (!template.nodeType.includes('nodes-base') && !template.nodeType.includes('n8n-nodes-base')) {
      this.addIssue(taskName, 'warning', 'nodeType',
        `Node type should include 'nodes-base': ${template.nodeType}`);
    }

    // Common node types validation
    const validNodeTypes = [
      'nodes-base.httpRequest',
      'nodes-base.webhook',
      'nodes-base.postgres',
      'nodes-base.mysql',
      'nodes-base.mongoDb',
      'nodes-base.redis',
      'nodes-base.code',
      'nodes-base.set',
      'nodes-base.if',
      'nodes-base.switch',
      'nodes-base.merge',
      'nodes-base.filter',
      'nodes-base.sort',
      'nodes-base.aggregate',
      'nodes-base.splitInBatches',
      'nodes-base.slack',
      'nodes-base.emailSend',
      'nodes-base.discord',
      'nodes-base.microsoftTeams',
      'nodes-base.twilio',
      'nodes-base.sendGrid',
      'nodes-base.googleDrive',
      'nodes-base.awsS3',
      'nodes-base.airtable',
      'nodes-base.jira',
      'nodes-base.asana',
      'nodes-base.trello',
      'nodes-base.github',
      'nodes-base.notion',
      'nodes-base.scheduleTrigger',
      'nodes-base.googleSheets',
      'nodes-base.executeWorkflow',
      'nodes-base.errorTrigger',
      'nodes-base.wait',
      'nodes-base.dateTime',
      'nodes-base.moveBinaryData',
      'nodes-base.itemLists',
      'nodes-base.supabase',
      'nodes-base.firebaseFirestore',
      'nodes-base.questDb',
      'nodes-base.telegram',
      'nodes-base.pushover'
    ];

    if (!validNodeTypes.includes(template.nodeType)) {
      this.addIssue(taskName, 'info', 'nodeType',
        `Uncommon node type (verify it exists): ${template.nodeType}`);
    }
  }

  private validateConfiguration(taskName: string, template: any): void {
    if (!template.configuration) return;

    if (typeof template.configuration !== 'object') {
      this.addIssue(taskName, 'error', 'configuration', 'Configuration must be an object');
      return;
    }

    // Check for empty configuration (might be intentional but worth noting)
    if (Object.keys(template.configuration).length === 0) {
      this.addIssue(taskName, 'info', 'configuration', 'Configuration is empty');
    }
  }

  private validateUserMustProvide(taskName: string, template: any): void {
    if (!Array.isArray(template.userMustProvide)) {
      this.addIssue(taskName, 'error', 'userMustProvide', 'Must be an array');
      return;
    }

    template.userMustProvide.forEach((item: any, index: number) => {
      if (!item.property) {
        this.addIssue(taskName, 'error', `userMustProvide[${index}]`, 'Missing property field');
      }
      if (!item.description) {
        this.addIssue(taskName, 'warning', `userMustProvide[${index}]`, 'Missing description field');
      }
      // Example is optional but good to have
      if (!item.example && item.example !== false && item.example !== 0) {
        this.addIssue(taskName, 'info', `userMustProvide[${index}]`,
          `No example provided for property: ${item.property}`);
      }
    });
  }

  private validateExpressionExamples(taskName: string, template: any): void {
    if (!template.expressionExamples) return;

    if (!Array.isArray(template.expressionExamples)) {
      this.addIssue(taskName, 'error', 'expressionExamples', 'Must be an array');
      return;
    }

    template.expressionExamples.forEach((item: any, index: number) => {
      if (!item.pattern) {
        this.addIssue(taskName, 'error', `expressionExamples[${index}]`, 'Missing pattern field');
      }
      if (!item.description) {
        this.addIssue(taskName, 'error', `expressionExamples[${index}]`, 'Missing description field');
      }
      if (!item.example) {
        this.addIssue(taskName, 'error', `expressionExamples[${index}]`, 'Missing example field');
      }

      // Validate expression syntax (basic check)
      if (item.example && typeof item.example === 'string') {
        this.validateExpressionSyntax(taskName, item.example, `expressionExamples[${index}].example`);
      }
    });
  }

  private validateExpressionSyntax(taskName: string, expression: string, field: string): void {
    // Check for common n8n expression patterns
    if (!expression.includes('={{') && !expression.includes('{{ ') && expression.includes('$')) {
      // Might be missing expression delimiters
      this.addIssue(taskName, 'info', field,
        'Expression contains $ but no {{ }} delimiters - verify syntax');
    }

    // Check for unmatched braces
    const openBraces = (expression.match(/\{\{/g) || []).length;
    const closeBraces = (expression.match(/\}\}/g) || []).length;
    if (openBraces !== closeBraces) {
      this.addIssue(taskName, 'warning', field,
        `Unmatched expression braces: ${openBraces} opening, ${closeBraces} closing`);
    }

    // Check for common typos
    if (expression.includes('$jsno') || expression.includes('$jsom')) {
      this.addIssue(taskName, 'error', field, 'Typo detected: $jsno or $jsom (should be $json)');
    }
    if (expression.includes('$noe') || expression.includes('$node.')) {
      // $node. is correct, but $noe is not
      if (expression.includes('$noe')) {
        this.addIssue(taskName, 'error', field, 'Typo detected: $noe (should be $node)');
      }
    }
  }

  private validateNotes(taskName: string, template: any): void {
    if (!template.notes) return;

    if (!Array.isArray(template.notes)) {
      this.addIssue(taskName, 'error', 'notes', 'Must be an array');
      return;
    }

    if (template.notes.length === 0) {
      this.addIssue(taskName, 'info', 'notes', 'Notes array is empty (consider adding guidance)');
    }

    template.notes.forEach((note: any, index: number) => {
      if (typeof note !== 'string') {
        this.addIssue(taskName, 'error', `notes[${index}]`, 'Note must be a string');
      }
      if (note && note.length < 10) {
        this.addIssue(taskName, 'info', `notes[${index}]`, 'Note is very short (< 10 chars)');
      }
    });
  }

  private addIssue(template: string, severity: 'error' | 'warning' | 'info',
                   field: string | undefined, message: string): void {
    this.issues.push({ template, severity, field, message });
  }

  printReport(): void {
    const errors = this.issues.filter(i => i.severity === 'error');
    const warnings = this.issues.filter(i => i.severity === 'warning');
    const infos = this.issues.filter(i => i.severity === 'info');

    console.log('\n' + '='.repeat(80));
    console.log('📊 VALIDATION REPORT');
    console.log('='.repeat(80));

    console.log(`\n✅ Templates validated: ${TaskTemplates.getAllTasks().length}`);
    console.log(`❌ Errors: ${errors.length}`);
    console.log(`⚠️  Warnings: ${warnings.length}`);
    console.log(`ℹ️  Info: ${infos.length}`);

    if (errors.length > 0) {
      console.log('\n' + '─'.repeat(80));
      console.log('❌ ERRORS:');
      console.log('─'.repeat(80));
      errors.forEach(issue => {
        const fieldStr = issue.field ? ` [${issue.field}]` : '';
        console.log(`  ${issue.template}${fieldStr}: ${issue.message}`);
      });
    }

    if (warnings.length > 0) {
      console.log('\n' + '─'.repeat(80));
      console.log('⚠️  WARNINGS:');
      console.log('─'.repeat(80));
      warnings.forEach(issue => {
        const fieldStr = issue.field ? ` [${issue.field}]` : '';
        console.log(`  ${issue.template}${fieldStr}: ${issue.message}`);
      });
    }

    if (infos.length > 0 && infos.length <= 20) {
      console.log('\n' + '─'.repeat(80));
      console.log('ℹ️  INFO (showing first 20):');
      console.log('─'.repeat(80));
      infos.slice(0, 20).forEach(issue => {
        const fieldStr = issue.field ? ` [${issue.field}]` : '';
        console.log(`  ${issue.template}${fieldStr}: ${issue.message}`);
      });
    }

    console.log('\n' + '='.repeat(80));
    if (errors.length === 0 && warnings.length === 0) {
      console.log('✅ All templates are valid!');
    } else if (errors.length === 0) {
      console.log('✅ No errors found (warnings can be addressed)');
    } else {
      console.log('❌ Please fix errors before proceeding');
    }
    console.log('='.repeat(80) + '\n');
  }
}

// Run validation
const validator = new TemplateValidator();
validator.validate();
validator.printReport();

process.exit(validator.validate().filter(i => i.severity === 'error').length > 0 ? 1 : 0);
