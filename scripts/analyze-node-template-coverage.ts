/**
 * Analyze Template Coverage by Node Type (Phase 2.2A)
 * Generates comprehensive report on which nodes have templates and which don't
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { NodeRepository } from '../src/database/node-repository';
import { TemplateRepository } from '../src/templates/template-repository';
import * as fs from 'fs';

const DB_PATH = process.env.NODE_DB_PATH || './data/n8n-nodes.db';

interface NodeCoverage {
  nodeType: string;
  nodeName: string;
  packageName: string;
  templateCount: number;
  isAITool: boolean;
  isTrigger: boolean;
  isWebhook: boolean;
}

interface CoverageReport {
  totalNodes: number;
  nodesWithTemplates: number;
  nodesWithoutTemplates: number;
  averageTemplatesPerNode: number;
  nodesWithZeroTemplates: NodeCoverage[];
  nodesWithFewTemplates: NodeCoverage[]; // <3 templates
  topTemplatedNodes: NodeCoverage[];
  coverage: NodeCoverage[];
}

async function analyzeTemplateCoverage(): Promise<CoverageReport> {
  const db = await createDatabaseAdapter(DB_PATH);
  const nodeRepository = new NodeRepository(db);
  const templateRepository = new TemplateRepository(db);

  console.log('🔍 Analyzing template coverage by node type...\n');

  // Get all nodes
  const allNodes = await nodeRepository.getAllNodes();
  console.log(`📦 Total nodes in database: ${allNodes.length}`);

  // Get all templates
  const allTemplates = await templateRepository.getAllTemplates();
  console.log(`📋 Total templates in database: ${allTemplates.length}\n`);

  // Count templates per node type
  const templateCountByNode = new Map<string, number>();

  for (const template of allTemplates) {
    try {
      const workflow = JSON.parse(template.workflow);
      if (workflow.nodes && Array.isArray(workflow.nodes)) {
        for (const node of workflow.nodes) {
          const nodeType = node.type;
          templateCountByNode.set(nodeType, (templateCountByNode.get(nodeType) || 0) + 1);
        }
      }
    } catch (error) {
      // Skip invalid workflows
    }
  }

  console.log(`🔢 Unique node types found in templates: ${templateCountByNode.size}\n`);

  // Build coverage report
  const coverage: NodeCoverage[] = allNodes.map(node => ({
    nodeType: node.type_name,
    nodeName: node.display_name,
    packageName: node.package_name || 'n8n-nodes-base',
    templateCount: templateCountByNode.get(node.type_name) || 0,
    isAITool: node.is_ai_tool === 1,
    isTrigger: node.is_trigger === 1,
    isWebhook: node.is_webhook === 1
  }));

  // Sort by template count (descending)
  coverage.sort((a, b) => b.templateCount - a.templateCount);

  // Calculate statistics
  const nodesWithTemplates = coverage.filter(n => n.templateCount > 0);
  const nodesWithoutTemplates = coverage.filter(n => n.templateCount === 0);
  const nodesWithFewTemplates = coverage.filter(n => n.templateCount > 0 && n.templateCount < 3);
  const totalTemplates = coverage.reduce((sum, n) => sum + n.templateCount, 0);
  const averageTemplatesPerNode = totalTemplates / coverage.length;

  db.close();

  return {
    totalNodes: coverage.length,
    nodesWithTemplates: nodesWithTemplates.length,
    nodesWithoutTemplates: nodesWithoutTemplates.length,
    averageTemplatesPerNode,
    nodesWithZeroTemplates: nodesWithoutTemplates,
    nodesWithFewTemplates,
    topTemplatedNodes: coverage.slice(0, 20),
    coverage
  };
}

function generateTextReport(report: CoverageReport): string {
  let output = '';

  output += '═'.repeat(80) + '\n';
  output += '  TEMPLATE COVERAGE BY NODE TYPE - ANALYSIS REPORT\n';
  output += '═'.repeat(80) + '\n\n';

  // Summary Statistics
  output += '📊 SUMMARY STATISTICS\n';
  output += '─'.repeat(80) + '\n';
  output += `Total Nodes:                 ${report.totalNodes}\n`;
  output += `Nodes with Templates:        ${report.nodesWithTemplates} (${(report.nodesWithTemplates / report.totalNodes * 100).toFixed(1)}%)\n`;
  output += `Nodes without Templates:     ${report.nodesWithoutTemplates} (${(report.nodesWithoutTemplates / report.totalNodes * 100).toFixed(1)}%)\n`;
  output += `Nodes with <3 Templates:     ${report.nodesWithFewTemplates.length}\n`;
  output += `Average Templates per Node:  ${report.averageTemplatesPerNode.toFixed(2)}\n\n`;

  // Top 20 Most Templated Nodes
  output += '🏆 TOP 20 NODES BY TEMPLATE COUNT\n';
  output += '─'.repeat(80) + '\n';
  output += 'Rank | Node Name                          | Type            | Count\n';
  output += '─'.repeat(80) + '\n';
  report.topTemplatedNodes.forEach((node, index) => {
    const rank = (index + 1).toString().padEnd(4);
    const name = (node.nodeName || 'Unknown').substring(0, 34).padEnd(34);
    let type = '';
    if (node.isAITool) type = '[AI]';
    else if (node.isTrigger) type = '[Trigger]';
    else if (node.isWebhook) type = '[Webhook]';
    type = type.padEnd(15);
    const count = node.templateCount.toString().padStart(5);
    output += `${rank} | ${name} | ${type} | ${count}\n`;
  });
  output += '\n';

  // Nodes with Few Templates (<3)
  output += `⚠️  NODES WITH FEW TEMPLATES (<3) - ${report.nodesWithFewTemplates.length} nodes\n`;
  output += '─'.repeat(80) + '\n';
  const fewTemplates = report.nodesWithFewTemplates.slice(0, 30); // Show first 30
  fewTemplates.forEach(node => {
    const name = (node.nodeName || 'Unknown').substring(0, 40).padEnd(40);
    let type = '';
    if (node.isAITool) type = '[AI]';
    else if (node.isTrigger) type = '[Trigger]';
    else if (node.isWebhook) type = '[Webhook]';
    type = type.padEnd(12);
    const count = node.templateCount.toString().padStart(2);
    output += `${name} ${type} Count: ${count}\n`;
  });
  if (report.nodesWithFewTemplates.length > 30) {
    output += `... and ${report.nodesWithFewTemplates.length - 30} more\n`;
  }
  output += '\n';

  // Priority Nodes (Common/Important nodes with 0 templates)
  output += '🎯 PRIORITY NODES FOR TEMPLATE CREATION\n';
  output += '─'.repeat(80) + '\n';
  output += 'These high-priority nodes have NO templates:\n\n';

  const priorityNodeNames = [
    'HTTP Request', 'Code', 'Set', 'IF', 'Switch', 'Merge', 'Loop Over Items',
    'Webhook', 'Edit Fields', 'Item Lists', 'Filter', 'Sort', 'Limit',
    'Aggregate', 'Split Out', 'Move Binary Data', 'Execute Workflow',
    'Wait', 'Sticky Note', 'Compare Datasets', 'Date & Time'
  ];

  const priorityNodes = report.nodesWithZeroTemplates.filter(node =>
    node.nodeName && priorityNodeNames.some(priority => node.nodeName.toLowerCase().includes(priority.toLowerCase()))
  );

  if (priorityNodes.length > 0) {
    priorityNodes.forEach(node => {
      const name = node.nodeName.padEnd(30);
      let type = '';
      if (node.isAITool) type = '[AI]';
      else if (node.isTrigger) type = '[Trigger]';
      else if (node.isWebhook) type = '[Webhook]';
      type = type.padEnd(12);
      output += `${name} ${type} Templates: 0 ⚠️\n`;
    });
  } else {
    output += '✅ All priority nodes have templates!\n';
  }
  output += '\n';

  // Nodes with Zero Templates - AI Tools
  const aiNodesWithoutTemplates = report.nodesWithZeroTemplates.filter(n => n.isAITool);
  if (aiNodesWithoutTemplates.length > 0) {
    output += `🤖 AI NODES WITHOUT TEMPLATES - ${aiNodesWithoutTemplates.length} nodes\n`;
    output += '─'.repeat(80) + '\n';
    aiNodesWithoutTemplates.slice(0, 20).forEach(node => {
      output += `${node.nodeName.padEnd(50)} Package: ${node.packageName}\n`;
    });
    if (aiNodesWithoutTemplates.length > 20) {
      output += `... and ${aiNodesWithoutTemplates.length - 20} more\n`;
    }
    output += '\n';
  }

  // Nodes with Zero Templates - Triggers
  const triggerNodesWithoutTemplates = report.nodesWithZeroTemplates.filter(n => n.isTrigger);
  if (triggerNodesWithoutTemplates.length > 0) {
    output += `⚡ TRIGGER NODES WITHOUT TEMPLATES - ${triggerNodesWithoutTemplates.length} nodes\n`;
    output += '─'.repeat(80) + '\n';
    triggerNodesWithoutTemplates.slice(0, 20).forEach(node => {
      output += `${node.nodeName.padEnd(50)}\n`;
    });
    if (triggerNodesWithoutTemplates.length > 20) {
      output += `... and ${triggerNodesWithoutTemplates.length - 20} more\n`;
    }
    output += '\n';
  }

  // Recommendations
  output += '💡 RECOMMENDATIONS\n';
  output += '─'.repeat(80) + '\n';
  output += '1. Create templates for priority nodes (HTTP Request, Code, Set, IF, etc.)\n';
  output += '2. Focus on nodes with 1-2 templates to reach minimum of 3\n';
  output += '3. Consider AI node templates for popular LangChain nodes\n';
  output += '4. Add trigger node examples for common automation patterns\n';
  output += `5. Target: Increase coverage from ${(report.nodesWithTemplates / report.totalNodes * 100).toFixed(1)}% to >75%\n`;
  output += '\n';

  output += '═'.repeat(80) + '\n';

  return output;
}

function generateCSVReport(report: CoverageReport): string {
  let csv = 'Node Type,Node Name,Package,Template Count,Is AI Tool,Is Trigger,Is Webhook\n';

  for (const node of report.coverage) {
    csv += `"${node.nodeType}","${node.nodeName}","${node.packageName}",${node.templateCount},${node.isAITool},${node.isTrigger},${node.isWebhook}\n`;
  }

  return csv;
}

function generateMarkdownReport(report: CoverageReport): string {
  let md = '# Template Coverage by Node Type - Analysis Report\n\n';

  md += '## Summary Statistics\n\n';
  md += `- **Total Nodes:** ${report.totalNodes}\n`;
  md += `- **Nodes with Templates:** ${report.nodesWithTemplates} (${(report.nodesWithTemplates / report.totalNodes * 100).toFixed(1)}%)\n`;
  md += `- **Nodes without Templates:** ${report.nodesWithoutTemplates} (${(report.nodesWithoutTemplates / report.totalNodes * 100).toFixed(1)}%)\n`;
  md += `- **Nodes with <3 Templates:** ${report.nodesWithFewTemplates.length}\n`;
  md += `- **Average Templates per Node:** ${report.averageTemplatesPerNode.toFixed(2)}\n\n`;

  md += '## Top 20 Nodes by Template Count\n\n';
  md += '| Rank | Node Name | Type | Template Count |\n';
  md += '|------|-----------|------|----------------|\n';
  report.topTemplatedNodes.forEach((node, index) => {
    let type = '';
    if (node.isAITool) type = 'AI';
    else if (node.isTrigger) type = 'Trigger';
    else if (node.isWebhook) type = 'Webhook';
    md += `| ${index + 1} | ${node.nodeName} | ${type} | ${node.templateCount} |\n`;
  });
  md += '\n';

  md += '## Priority Nodes for Template Creation\n\n';
  const priorityNodeNames = [
    'HTTP Request', 'Code', 'Set', 'IF', 'Switch', 'Merge', 'Loop Over Items',
    'Webhook', 'Edit Fields', 'Item Lists', 'Filter', 'Sort', 'Limit'
  ];
  const priorityNodes = report.nodesWithZeroTemplates.filter(node =>
    node.nodeName && priorityNodeNames.some(priority => node.nodeName.toLowerCase().includes(priority.toLowerCase()))
  );

  if (priorityNodes.length > 0) {
    md += '### High-Priority Nodes with NO Templates ⚠️\n\n';
    priorityNodes.forEach(node => {
      md += `- **${node.nodeName}**`;
      if (node.isAITool) md += ' (AI)';
      if (node.isTrigger) md += ' (Trigger)';
      if (node.isWebhook) md += ' (Webhook)';
      md += '\n';
    });
  } else {
    md += '✅ All priority nodes have templates!\n';
  }
  md += '\n';

  md += '## Recommendations\n\n';
  md += '1. Create templates for priority nodes (HTTP Request, Code, Set, IF, etc.)\n';
  md += '2. Focus on nodes with 1-2 templates to reach minimum of 3\n';
  md += '3. Consider AI node templates for popular LangChain nodes\n';
  md += '4. Add trigger node examples for common automation patterns\n';
  md += `5. **Target:** Increase coverage from ${(report.nodesWithTemplates / report.totalNodes * 100).toFixed(1)}% to >75%\n`;

  return md;
}

async function main() {
  console.log('🚀 Template Coverage Analysis (Phase 2.2A)\n');

  const report = await analyzeTemplateCoverage();

  // Generate reports
  const textReport = generateTextReport(report);
  const csvReport = generateCSVReport(report);
  const mdReport = generateMarkdownReport(report);

  // Write to files
  const outputDir = './reports';
  if (!fs.existsSync(outputDir)) {
    fs.mkdirSync(outputDir, { recursive: true });
  }

  fs.writeFileSync(`${outputDir}/template-coverage-report.txt`, textReport);
  fs.writeFileSync(`${outputDir}/template-coverage-report.csv`, csvReport);
  fs.writeFileSync(`${outputDir}/template-coverage-report.md`, mdReport);

  // Print to console
  console.log(textReport);

  console.log(`\n📁 Reports saved to ${outputDir}/`);
  console.log(`   - template-coverage-report.txt (${(textReport.length / 1024).toFixed(1)} KB)`);
  console.log(`   - template-coverage-report.csv (${(csvReport.length / 1024).toFixed(1)} KB)`);
  console.log(`   - template-coverage-report.md (${(mdReport.length / 1024).toFixed(1)} KB)`);
}

main().catch(error => {
  console.error('❌ Error:', error);
  process.exit(1);
});
