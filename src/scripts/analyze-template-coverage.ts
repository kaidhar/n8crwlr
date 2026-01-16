#!/usr/bin/env node
import { createDatabaseAdapter, type DatabaseAdapter } from '../database/database-adapter';
import { TemplateAnalyzer } from '../services/template-analyzer';
import { logger } from '../utils/logger';
import * as fs from 'fs';
import * as path from 'path';

/**
 * Script to analyze template coverage and generate comprehensive reports
 *
 * Usage:
 *   npx tsx src/scripts/analyze-template-coverage.ts [--output-dir <path>] [--format json|markdown|both]
 */

interface ScriptOptions {
  outputDir: string;
  format: 'json' | 'markdown' | 'both';
}

function parseArgs(): ScriptOptions {
  const args = process.argv.slice(2);
  const options: ScriptOptions = {
    outputDir: path.join(process.cwd(), 'data', 'reports'),
    format: 'both'
  };

  for (let i = 0; i < args.length; i++) {
    if (args[i] === '--output-dir' && i + 1 < args.length) {
      options.outputDir = args[i + 1];
      i++;
    } else if (args[i] === '--format' && i + 1 < args.length) {
      const format = args[i + 1] as 'json' | 'markdown' | 'both';
      if (['json', 'markdown', 'both'].includes(format)) {
        options.format = format;
      }
      i++;
    }
  }

  return options;
}

function generateMarkdownReport(analysis: any): string {
  const md: string[] = [];

  md.push('# Template Coverage Analysis Report\n');
  md.push(`Generated: ${new Date(analysis.overview.analyzedAt).toLocaleString()}\n`);

  // Overview
  md.push('## Overview\n');
  md.push(`- **Total Templates**: ${analysis.overview.totalTemplates.toLocaleString()}`);
  md.push(`- **Unique Node Types**: ${analysis.overview.uniqueNodeTypes.toLocaleString()}`);
  md.push(`- **Average Nodes per Workflow**: ${analysis.overview.averageNodesPerWorkflow}`);
  md.push('');

  // Complexity Distribution
  md.push('## Complexity Distribution\n');
  md.push('| Complexity | Count | Percentage | Avg Nodes |');
  md.push('|-----------|-------|-----------|-----------|');

  const total = analysis.complexity.totalTemplates;
  const dist = analysis.complexity.distribution;
  const avgNodes = analysis.complexity.averageNodeCount.byComplexity;

  md.push(`| Simple | ${dist.simple} | ${((dist.simple / total) * 100).toFixed(1)}% | ${avgNodes.simple.toFixed(1)} |`);
  md.push(`| Moderate | ${dist.moderate} | ${((dist.moderate / total) * 100).toFixed(1)}% | ${avgNodes.moderate.toFixed(1)} |`);
  md.push(`| Advanced | ${dist.advanced} | ${((dist.advanced / total) * 100).toFixed(1)}% | ${avgNodes.advanced.toFixed(1)} |`);
  md.push(`| Unknown | ${dist.unknown} | ${((dist.unknown / total) * 100).toFixed(1)}% | - |`);
  md.push('');

  // Top 20 Nodes
  md.push('## Top 20 Most Used Node Types\n');
  md.push('| Rank | Node Type | Usage Count | Percentage |');
  md.push('|------|-----------|-------------|-----------|');

  analysis.nodeCoverage.topNodes.forEach((node: any, index: number) => {
    const nodeType = node.nodeType.replace(/^[^.]+\./, '');
    md.push(`| ${index + 1} | ${nodeType} | ${node.count.toLocaleString()} | ${node.percentage.toFixed(1)}% |`);
  });
  md.push('');

  // Top Services
  md.push('## Top 20 Services\n');
  md.push('| Rank | Service | Template Count | Percentage |');
  md.push('|------|---------|---------------|-----------|');

  analysis.serviceCoverage.topServices.forEach((service: any, index: number) => {
    md.push(`| ${index + 1} | ${service.service} | ${service.count.toLocaleString()} | ${service.percentage.toFixed(1)}% |`);
  });
  md.push('');

  // Coverage Gaps
  md.push('## Coverage Gaps\n');

  if (analysis.coverageGaps.nodesWithoutTemplates.length > 0) {
    md.push(`### Nodes Without Templates (${analysis.coverageGaps.nodesWithoutTemplates.length})\n`);
    md.push('These nodes exist in the system but have no example templates:\n');

    const nodesToShow = analysis.coverageGaps.nodesWithoutTemplates.slice(0, 20);
    nodesToShow.forEach((node: string) => {
      const nodeType = node.replace(/^[^.]+\./, '');
      md.push(`- ${nodeType}`);
    });

    if (analysis.coverageGaps.nodesWithoutTemplates.length > 20) {
      md.push(`\n_...and ${analysis.coverageGaps.nodesWithoutTemplates.length - 20} more_`);
    }
    md.push('');
  }

  if (analysis.coverageGaps.underrepresentedNodes.length > 0) {
    md.push(`### Underrepresented Nodes (${analysis.coverageGaps.underrepresentedNodes.length})\n`);
    md.push('Nodes with fewer than 5 templates:\n');

    const nodesToShow = analysis.coverageGaps.underrepresentedNodes.slice(0, 15);
    nodesToShow.forEach((node: any) => {
      const nodeType = node.nodeType.replace(/^[^.]+\./, '');
      md.push(`- **${nodeType}**: ${node.count} template${node.count === 1 ? '' : 's'}`);
    });

    if (analysis.coverageGaps.underrepresentedNodes.length > 15) {
      md.push(`\n_...and ${analysis.coverageGaps.underrepresentedNodes.length - 15} more_`);
    }
    md.push('');
  }

  if (analysis.serviceCoverage.popularServicesWithFewTemplates.length > 0) {
    md.push('### Popular Services with Few Templates\n');
    md.push('These popular services need more example templates:\n');

    analysis.serviceCoverage.popularServicesWithFewTemplates.forEach((service: any) => {
      md.push(`- **${service.service}**: Only ${service.count} template${service.count === 1 ? '' : 's'}`);
    });
    md.push('');
  }

  if (analysis.coverageGaps.complexityImbalances.length > 0) {
    md.push('### Complexity Imbalances\n');
    analysis.coverageGaps.complexityImbalances.forEach((imbalance: string) => {
      md.push(`- ${imbalance}`);
    });
    md.push('');
  }

  // Outliers
  if (analysis.complexity.outliers.simpleWithManyNodes.length > 0) {
    md.push('### Simple Templates with Many Nodes\n');
    md.push('These templates might be mis-categorized:\n');

    analysis.complexity.outliers.simpleWithManyNodes.forEach((outlier: any) => {
      md.push(`- **${outlier.name}** (ID: ${outlier.id}): ${outlier.nodeCount} nodes`);
    });
    md.push('');
  }

  if (analysis.complexity.outliers.advancedWithFewNodes.length > 0) {
    md.push('### Advanced Templates with Few Nodes\n');
    md.push('These templates might be mis-categorized:\n');

    analysis.complexity.outliers.advancedWithFewNodes.forEach((outlier: any) => {
      md.push(`- **${outlier.name}** (ID: ${outlier.id}): ${outlier.nodeCount} nodes`);
    });
    md.push('');
  }

  // Use Case Coverage
  md.push('## Use Case Coverage\n');
  md.push(`Total distinct use cases identified: ${analysis.useCaseCoverage.totalUseCases}\n`);

  md.push('### Top 10 Use Case Categories\n');
  md.push('| Category | Template Count |');
  md.push('|----------|---------------|');

  analysis.useCaseCoverage.useCaseCategories.slice(0, 10).forEach((category: any) => {
    md.push(`| ${category.category} | ${category.count} |`);
  });
  md.push('');

  if (analysis.coverageGaps.missingUseCases.length > 0) {
    md.push('### Potential Missing Use Cases\n');
    analysis.coverageGaps.missingUseCases.forEach((useCase: string) => {
      md.push(`- ${useCase}`);
    });
    md.push('');
  }

  // Recommendations
  md.push('## Recommendations\n');

  const highPriority = analysis.recommendations.filter((r: any) => r.priority === 'high');
  const mediumPriority = analysis.recommendations.filter((r: any) => r.priority === 'medium');
  const lowPriority = analysis.recommendations.filter((r: any) => r.priority === 'low');

  if (highPriority.length > 0) {
    md.push('### High Priority\n');
    highPriority.forEach((rec: any, index: number) => {
      md.push(`${index + 1}. **${rec.recommendation}** (${rec.category})`);
      md.push(`   - ${rec.rationale}\n`);
    });
  }

  if (mediumPriority.length > 0) {
    md.push('### Medium Priority\n');
    mediumPriority.forEach((rec: any, index: number) => {
      md.push(`${index + 1}. **${rec.recommendation}** (${rec.category})`);
      md.push(`   - ${rec.rationale}\n`);
    });
  }

  if (lowPriority.length > 0) {
    md.push('### Low Priority\n');
    lowPriority.forEach((rec: any, index: number) => {
      md.push(`${index + 1}. **${rec.recommendation}** (${rec.category})`);
      md.push(`   - ${rec.rationale}\n`);
    });
  }

  // Statistics Summary
  md.push('## Statistics Summary\n');
  md.push('| Metric | Value |');
  md.push('|--------|-------|');
  md.push(`| Total Templates Analyzed | ${analysis.overview.totalTemplates.toLocaleString()} |`);
  md.push(`| Unique Node Types Used | ${analysis.overview.uniqueNodeTypes.toLocaleString()} |`);
  md.push(`| Total Node Usages | ${analysis.nodeCoverage.totalNodeUsages.toLocaleString()} |`);
  md.push(`| Total Services Identified | ${analysis.serviceCoverage.totalServices.toLocaleString()} |`);
  md.push(`| Nodes Without Templates | ${analysis.coverageGaps.nodesWithoutTemplates.length} |`);
  md.push(`| Underrepresented Nodes | ${analysis.coverageGaps.underrepresentedNodes.length} |`);
  md.push(`| Coverage Gaps Identified | ${analysis.recommendations.length} |`);
  md.push('');

  return md.join('\n');
}

async function main() {
  const options = parseArgs();

  logger.info('Starting template coverage analysis...');
  logger.info(`Output directory: ${options.outputDir}`);
  logger.info(`Output format: ${options.format}`);

  // Ensure output directory exists
  if (!fs.existsSync(options.outputDir)) {
    fs.mkdirSync(options.outputDir, { recursive: true });
    logger.info(`Created output directory: ${options.outputDir}`);
  }

  // Find database
  const possiblePaths = [
    path.join(process.cwd(), 'data', 'n8n-nodes.db'),
    path.join(process.cwd(), 'data', 'nodes.db'),
    path.join(process.cwd(), 'n8n-nodes.db')
  ];

  let dbPath: string | null = null;
  for (const p of possiblePaths) {
    if (fs.existsSync(p)) {
      dbPath = p;
      break;
    }
  }

  if (!dbPath) {
    logger.error('Database not found. Tried paths:', possiblePaths);
    process.exit(1);
  }

  logger.info(`Using database: ${dbPath}`);

  // Initialize database adapter
  const db = await createDatabaseAdapter(dbPath);

  // Check if templates table exists
  const tableCheck = db.prepare(`
    SELECT name FROM sqlite_master
    WHERE type='table' AND name='templates'
  `).get() as { name: string } | undefined;

  if (!tableCheck) {
    logger.error('Templates table not found in database. Run template fetcher first.');
    process.exit(1);
  }

  // Get template count
  const countResult = db.prepare('SELECT COUNT(*) as count FROM templates').get() as { count: number };
  logger.info(`Found ${countResult.count.toLocaleString()} templates in database`);

  if (countResult.count === 0) {
    logger.error('No templates found in database. Run template fetcher first.');
    process.exit(1);
  }

  // Perform analysis
  logger.info('Starting comprehensive analysis...');
  const analyzer = new TemplateAnalyzer(db);
  const analysis = analyzer.analyzeAll();

  logger.info('Analysis complete. Generating reports...');

  // Generate JSON report
  if (options.format === 'json' || options.format === 'both') {
    const jsonPath = path.join(options.outputDir, 'template-analysis.json');
    fs.writeFileSync(jsonPath, JSON.stringify(analysis, null, 2), 'utf-8');
    logger.info(`JSON report saved: ${jsonPath}`);
  }

  // Generate detailed JSON reports
  if (options.format === 'json' || options.format === 'both') {
    // Node coverage report
    const nodeCoveragePath = path.join(options.outputDir, 'node-coverage.json');
    fs.writeFileSync(
      nodeCoveragePath,
      JSON.stringify(analysis.nodeCoverage, null, 2),
      'utf-8'
    );
    logger.info(`Node coverage report saved: ${nodeCoveragePath}`);

    // Service coverage report
    const serviceCoveragePath = path.join(options.outputDir, 'service-coverage.json');
    fs.writeFileSync(
      serviceCoveragePath,
      JSON.stringify(analysis.serviceCoverage, null, 2),
      'utf-8'
    );
    logger.info(`Service coverage report saved: ${serviceCoveragePath}`);

    // Complexity report
    const complexityPath = path.join(options.outputDir, 'complexity-analysis.json');
    fs.writeFileSync(
      complexityPath,
      JSON.stringify(analysis.complexity, null, 2),
      'utf-8'
    );
    logger.info(`Complexity analysis saved: ${complexityPath}`);
  }

  // Generate Markdown report
  if (options.format === 'markdown' || options.format === 'both') {
    const markdown = generateMarkdownReport(analysis);
    const mdPath = path.join(options.outputDir, 'TEMPLATE_COVERAGE.md');
    fs.writeFileSync(mdPath, markdown, 'utf-8');
    logger.info(`Markdown report saved: ${mdPath}`);
  }

  // Print summary to console
  console.log('\n' + '='.repeat(80));
  console.log('TEMPLATE COVERAGE ANALYSIS SUMMARY');
  console.log('='.repeat(80) + '\n');

  console.log(`Total Templates: ${analysis.overview.totalTemplates.toLocaleString()}`);
  console.log(`Unique Node Types: ${analysis.overview.uniqueNodeTypes.toLocaleString()}`);
  console.log(`Average Nodes per Workflow: ${analysis.overview.averageNodesPerWorkflow}`);
  console.log('');

  console.log('Complexity Distribution:');
  console.log(`  Simple: ${analysis.complexity.distribution.simple} (${((analysis.complexity.distribution.simple / analysis.complexity.totalTemplates) * 100).toFixed(1)}%)`);
  console.log(`  Moderate: ${analysis.complexity.distribution.moderate} (${((analysis.complexity.distribution.moderate / analysis.complexity.totalTemplates) * 100).toFixed(1)}%)`);
  console.log(`  Advanced: ${analysis.complexity.distribution.advanced} (${((analysis.complexity.distribution.advanced / analysis.complexity.totalTemplates) * 100).toFixed(1)}%)`);
  console.log('');

  console.log('Top 10 Most Used Nodes:');
  analysis.nodeCoverage.topNodes.slice(0, 10).forEach((node: any, index: number) => {
    const nodeType = node.nodeType.replace(/^[^.]+\./, '');
    console.log(`  ${(index + 1).toString().padStart(2)}. ${nodeType.padEnd(30)} ${node.count.toString().padStart(5)} (${node.percentage.toFixed(1)}%)`);
  });
  console.log('');

  console.log('Coverage Gaps:');
  console.log(`  Nodes without templates: ${analysis.coverageGaps.nodesWithoutTemplates.length}`);
  console.log(`  Underrepresented nodes: ${analysis.coverageGaps.underrepresentedNodes.length}`);
  console.log(`  Popular services with few templates: ${analysis.serviceCoverage.popularServicesWithFewTemplates.length}`);
  console.log('');

  console.log('Top 5 Recommendations:');
  analysis.recommendations.slice(0, 5).forEach((rec: any, index: number) => {
    console.log(`  ${index + 1}. [${rec.priority.toUpperCase()}] ${rec.recommendation}`);
    console.log(`     ${rec.rationale}\n`);
  });

  console.log('='.repeat(80));
  console.log(`\nReports saved to: ${options.outputDir}`);

  db.close();
  logger.info('Analysis complete!');
}

// Run the script
main().catch((error) => {
  logger.error('Fatal error:', error);
  process.exit(1);
});
