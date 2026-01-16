import { DatabaseAdapter } from '../database/database-adapter';
import { StoredTemplate } from '../templates/template-repository';
import { logger } from '../utils/logger';
import * as zlib from 'zlib';

export interface NodeCoverageReport {
  totalTemplates: number;
  uniqueNodeTypes: number;
  totalNodeUsages: number;
  nodeUsageStats: NodeUsageStat[];
  topNodes: NodeUsageStat[];
  underrepresentedNodes: NodeUsageStat[];
  nodesWithoutTemplates: string[];
}

export interface NodeUsageStat {
  nodeType: string;
  displayName?: string;
  count: number;
  percentage: number;
  templateIds: number[];
}

export interface ComplexityReport {
  totalTemplates: number;
  distribution: {
    simple: number;
    moderate: number;
    advanced: number;
    unknown: number;
  };
  averageNodeCount: {
    overall: number;
    byComplexity: {
      simple: number;
      moderate: number;
      advanced: number;
    };
  };
  outliers: {
    simpleWithManyNodes: TemplateOutlier[];
    advancedWithFewNodes: TemplateOutlier[];
  };
}

export interface TemplateOutlier {
  id: number;
  name: string;
  complexity: string;
  nodeCount: number;
  reason: string;
}

export interface ServiceCoverageReport {
  totalServices: number;
  serviceStats: ServiceStat[];
  topServices: ServiceStat[];
  underrepresentedServices: ServiceStat[];
  popularServicesWithFewTemplates: ServiceStat[];
}

export interface ServiceStat {
  service: string;
  count: number;
  percentage: number;
  templateIds: number[];
}

export interface UseCaseCoverageReport {
  totalUseCases: number;
  useCaseCategories: UseCaseCategory[];
  commonPatterns: string[];
  missingUseCases: string[];
}

export interface UseCaseCategory {
  category: string;
  count: number;
  examples: string[];
}

export interface CoverageGaps {
  nodesWithoutTemplates: string[];
  underrepresentedNodes: NodeUsageStat[];
  underrepresentedServices: ServiceStat[];
  complexityImbalances: string[];
  missingUseCases: string[];
}

export interface AnalysisRecommendation {
  priority: 'high' | 'medium' | 'low';
  category: string;
  recommendation: string;
  rationale: string;
}

export interface TemplateAnalysis {
  overview: {
    totalTemplates: number;
    uniqueNodeTypes: number;
    averageNodesPerWorkflow: number;
    analyzedAt: string;
  };
  nodeCoverage: NodeCoverageReport;
  complexity: ComplexityReport;
  serviceCoverage: ServiceCoverageReport;
  useCaseCoverage: UseCaseCoverageReport;
  coverageGaps: CoverageGaps;
  recommendations: AnalysisRecommendation[];
}

export class TemplateAnalyzer {
  constructor(private db: DatabaseAdapter) {}

  /**
   * Analyze node type coverage across all templates
   */
  analyzeNodeCoverage(): NodeCoverageReport {
    logger.info('Analyzing node coverage...');

    // Get all templates with their nodes_used
    const templates = this.db.prepare(`
      SELECT id, nodes_used, node_count FROM templates
    `).all() as Array<{ id: number; nodes_used: string; node_count: number | null }>;

    const totalTemplates = templates.length;
    const nodeUsageMap = new Map<string, Set<number>>();

    // Count node usage across templates
    for (const template of templates) {
      try {
        const nodes = JSON.parse(template.nodes_used) as string[];
        for (const node of nodes) {
          if (!nodeUsageMap.has(node)) {
            nodeUsageMap.set(node, new Set());
          }
          nodeUsageMap.get(node)!.add(template.id);
        }
      } catch (error) {
        logger.warn(`Failed to parse nodes_used for template ${template.id}:`, error);
      }
    }

    // Convert to stats
    const nodeUsageStats: NodeUsageStat[] = Array.from(nodeUsageMap.entries()).map(([nodeType, templateIds]) => ({
      nodeType,
      count: templateIds.size,
      percentage: (templateIds.size / totalTemplates) * 100,
      templateIds: Array.from(templateIds)
    })).sort((a, b) => b.count - a.count);

    // Get all available nodes from nodes table
    const availableNodes = this.db.prepare('SELECT node_type FROM nodes').all() as Array<{ node_type: string }>;
    const availableNodeTypes = new Set(availableNodes.map(n => n.node_type));

    // Find nodes without templates
    const nodesWithoutTemplates = Array.from(availableNodeTypes).filter(
      nodeType => !nodeUsageMap.has(nodeType)
    );

    // Top 20 nodes
    const topNodes = nodeUsageStats.slice(0, 20);

    // Underrepresented nodes (in templates but with < 5 uses)
    const underrepresentedNodes = nodeUsageStats.filter(stat => stat.count > 0 && stat.count < 5);

    return {
      totalTemplates,
      uniqueNodeTypes: nodeUsageMap.size,
      totalNodeUsages: nodeUsageStats.reduce((sum, stat) => sum + stat.count, 0),
      nodeUsageStats,
      topNodes,
      underrepresentedNodes,
      nodesWithoutTemplates
    };
  }

  /**
   * Analyze complexity distribution
   */
  analyzeComplexityDistribution(): ComplexityReport {
    logger.info('Analyzing complexity distribution...');

    const templates = this.db.prepare(`
      SELECT id, name, complexity, node_count, nodes_used
      FROM templates
    `).all() as Array<{
      id: number;
      name: string;
      complexity: string | null;
      node_count: number | null;
      nodes_used: string;
    }>;

    const totalTemplates = templates.length;
    const distribution = {
      simple: 0,
      moderate: 0,
      advanced: 0,
      unknown: 0
    };

    const nodeCountsByComplexity: Record<string, number[]> = {
      simple: [],
      moderate: [],
      advanced: []
    };

    // Count distribution and collect node counts
    for (const template of templates) {
      const complexity = template.complexity || 'unknown';

      if (complexity === 'simple') distribution.simple++;
      else if (complexity === 'moderate') distribution.moderate++;
      else if (complexity === 'advanced') distribution.advanced++;
      else distribution.unknown++;

      // Get actual node count
      let nodeCount = template.node_count;
      if (!nodeCount) {
        try {
          const nodes = JSON.parse(template.nodes_used) as string[];
          nodeCount = nodes.length;
        } catch {
          nodeCount = 0;
        }
      }

      if (complexity === 'simple' || complexity === 'moderate' || complexity === 'advanced') {
        nodeCountsByComplexity[complexity].push(nodeCount);
      }
    }

    // Calculate averages
    const calculateAvg = (arr: number[]) => arr.length > 0 ? arr.reduce((a, b) => a + b, 0) / arr.length : 0;

    const allNodeCounts = [
      ...nodeCountsByComplexity.simple,
      ...nodeCountsByComplexity.moderate,
      ...nodeCountsByComplexity.advanced
    ];

    const averageNodeCount = {
      overall: calculateAvg(allNodeCounts),
      byComplexity: {
        simple: calculateAvg(nodeCountsByComplexity.simple),
        moderate: calculateAvg(nodeCountsByComplexity.moderate),
        advanced: calculateAvg(nodeCountsByComplexity.advanced)
      }
    };

    // Find outliers
    const simpleWithManyNodes: TemplateOutlier[] = [];
    const advancedWithFewNodes: TemplateOutlier[] = [];

    for (const template of templates) {
      let nodeCount = template.node_count;
      if (!nodeCount) {
        try {
          const nodes = JSON.parse(template.nodes_used) as string[];
          nodeCount = nodes.length;
        } catch {
          continue;
        }
      }

      // Simple templates with more than 10 nodes
      if (template.complexity === 'simple' && nodeCount > 10) {
        simpleWithManyNodes.push({
          id: template.id,
          name: template.name,
          complexity: 'simple',
          nodeCount,
          reason: `Simple template with ${nodeCount} nodes (expected < 10)`
        });
      }

      // Advanced templates with fewer than 5 nodes
      if (template.complexity === 'advanced' && nodeCount < 5) {
        advancedWithFewNodes.push({
          id: template.id,
          name: template.name,
          complexity: 'advanced',
          nodeCount,
          reason: `Advanced template with only ${nodeCount} nodes (expected > 10)`
        });
      }
    }

    return {
      totalTemplates,
      distribution,
      averageNodeCount,
      outliers: {
        simpleWithManyNodes: simpleWithManyNodes.slice(0, 10),
        advancedWithFewNodes: advancedWithFewNodes.slice(0, 10)
      }
    };
  }

  /**
   * Analyze service coverage (extract services from node types)
   */
  analyzeServiceCoverage(): ServiceCoverageReport {
    logger.info('Analyzing service coverage...');

    const templates = this.db.prepare(`
      SELECT id, nodes_used FROM templates
    `).all() as Array<{ id: number; nodes_used: string }>;

    const serviceUsageMap = new Map<string, Set<number>>();

    // Extract services from node types
    for (const template of templates) {
      try {
        const nodes = JSON.parse(template.nodes_used) as string[];
        const services = this.extractServicesFromNodes(nodes);

        for (const service of services) {
          if (!serviceUsageMap.has(service)) {
            serviceUsageMap.set(service, new Set());
          }
          serviceUsageMap.get(service)!.add(template.id);
        }
      } catch (error) {
        logger.warn(`Failed to parse nodes_used for template ${template.id}:`, error);
      }
    }

    const totalTemplates = templates.length;
    const serviceStats: ServiceStat[] = Array.from(serviceUsageMap.entries()).map(([service, templateIds]) => ({
      service,
      count: templateIds.size,
      percentage: (templateIds.size / totalTemplates) * 100,
      templateIds: Array.from(templateIds)
    })).sort((a, b) => b.count - a.count);

    // Top services
    const topServices = serviceStats.slice(0, 20);

    // Underrepresented services (< 5 templates)
    const underrepresentedServices = serviceStats.filter(stat => stat.count > 0 && stat.count < 5);

    // Popular services that should have more templates (heuristic based)
    const popularServiceNames = ['Slack', 'Discord', 'Notion', 'Airtable', 'Telegram', 'GitHub', 'Gmail', 'Google Sheets'];
    const popularServicesWithFewTemplates = serviceStats.filter(
      stat => popularServiceNames.some(name => stat.service.toLowerCase().includes(name.toLowerCase())) && stat.count < 10
    );

    return {
      totalServices: serviceUsageMap.size,
      serviceStats,
      topServices,
      underrepresentedServices,
      popularServicesWithFewTemplates
    };
  }

  /**
   * Analyze use case coverage from prompts and descriptions
   */
  analyzeUseCaseCoverage(): UseCaseCoverageReport {
    logger.info('Analyzing use case coverage...');

    const templates = this.db.prepare(`
      SELECT id, name, description, prompt_cleaned, use_cases
      FROM templates
    `).all() as Array<{
      id: number;
      name: string;
      description: string;
      prompt_cleaned: string | null;
      use_cases: string | null;
    }>;

    const useCaseCategories = new Map<string, string[]>();

    // Analyze descriptions and prompts for patterns
    for (const template of templates) {
      const text = `${template.name} ${template.description} ${template.prompt_cleaned || ''}`.toLowerCase();

      // Extract use case categories based on keywords
      const categories = this.categorizeUseCase(text);
      for (const category of categories) {
        if (!useCaseCategories.has(category)) {
          useCaseCategories.set(category, []);
        }
        useCaseCategories.get(category)!.push(template.name.substring(0, 100));
      }

      // Also include explicit use_cases if available
      if (template.use_cases) {
        try {
          const cases = JSON.parse(template.use_cases) as string[];
          for (const useCase of cases) {
            if (!useCaseCategories.has(useCase)) {
              useCaseCategories.set(useCase, []);
            }
            useCaseCategories.get(useCase)!.push(template.name.substring(0, 100));
          }
        } catch {
          // Ignore parse errors
        }
      }
    }

    const useCaseStats = Array.from(useCaseCategories.entries()).map(([category, examples]) => ({
      category,
      count: examples.length,
      examples: examples.slice(0, 5) // Keep first 5 examples
    })).sort((a, b) => b.count - a.count);

    // Identify common patterns
    const commonPatterns = useCaseStats.slice(0, 10).map(stat =>
      `${stat.category} (${stat.count} templates)`
    );

    // Identify potential missing use cases (heuristic)
    const missingUseCases = this.identifyMissingUseCases(useCaseCategories);

    return {
      totalUseCases: useCaseCategories.size,
      useCaseCategories: useCaseStats,
      commonPatterns,
      missingUseCases
    };
  }

  /**
   * Identify coverage gaps
   */
  identifyGaps(): CoverageGaps {
    logger.info('Identifying coverage gaps...');

    const nodeCoverage = this.analyzeNodeCoverage();
    const complexity = this.analyzeComplexityDistribution();
    const serviceCoverage = this.analyzeServiceCoverage();
    const useCaseCoverage = this.analyzeUseCaseCoverage();

    const complexityImbalances: string[] = [];

    // Check for complexity imbalances
    if (complexity.distribution.simple < 10) {
      complexityImbalances.push(`Very few simple templates (${complexity.distribution.simple}) - need more beginner-friendly examples`);
    }
    if (complexity.distribution.advanced > complexity.distribution.simple * 100) {
      complexityImbalances.push(`Too many advanced templates compared to simple ones - beginners may be overwhelmed`);
    }
    if (complexity.distribution.moderate < complexity.distribution.advanced) {
      complexityImbalances.push(`Fewer moderate templates than advanced - missing intermediate learning path`);
    }

    return {
      nodesWithoutTemplates: nodeCoverage.nodesWithoutTemplates,
      underrepresentedNodes: nodeCoverage.underrepresentedNodes,
      underrepresentedServices: serviceCoverage.underrepresentedServices,
      complexityImbalances,
      missingUseCases: useCaseCoverage.missingUseCases
    };
  }

  /**
   * Generate recommendations based on analysis
   */
  generateRecommendations(): AnalysisRecommendation[] {
    logger.info('Generating recommendations...');

    const gaps = this.identifyGaps();
    const complexity = this.analyzeComplexityDistribution();
    const serviceCoverage = this.analyzeServiceCoverage();
    const recommendations: AnalysisRecommendation[] = [];

    // Complexity recommendations
    if (complexity.distribution.simple < 10) {
      recommendations.push({
        priority: 'high',
        category: 'Complexity Balance',
        recommendation: 'Create more simple/beginner templates',
        rationale: `Only ${complexity.distribution.simple} simple templates exist. Beginners need more accessible examples to get started.`
      });
    }

    // Service coverage recommendations
    for (const service of serviceCoverage.popularServicesWithFewTemplates.slice(0, 5)) {
      recommendations.push({
        priority: 'high',
        category: 'Service Coverage',
        recommendation: `Add more ${service.service} integration templates`,
        rationale: `Popular service with only ${service.count} templates. High demand for integration examples.`
      });
    }

    // Node coverage recommendations
    const criticalNodes = gaps.underrepresentedNodes
      .filter(node => this.isCriticalNode(node.nodeType))
      .slice(0, 5);

    for (const node of criticalNodes) {
      recommendations.push({
        priority: 'medium',
        category: 'Node Coverage',
        recommendation: `Create templates using ${this.formatNodeType(node.nodeType)}`,
        rationale: `Important node with only ${node.count} templates. More examples would help users understand its capabilities.`
      });
    }

    // Missing use cases
    for (const useCase of gaps.missingUseCases.slice(0, 3)) {
      recommendations.push({
        priority: 'medium',
        category: 'Use Case Coverage',
        recommendation: `Create templates for ${useCase}`,
        rationale: 'Common automation pattern not well represented in current template collection.'
      });
    }

    // General recommendations
    if (gaps.complexityImbalances.length > 0) {
      recommendations.push({
        priority: 'high',
        category: 'Learning Path',
        recommendation: 'Balance template complexity distribution',
        rationale: gaps.complexityImbalances.join(' ')
      });
    }

    return recommendations.sort((a, b) => {
      const priorityOrder = { high: 0, medium: 1, low: 2 };
      return priorityOrder[a.priority] - priorityOrder[b.priority];
    });
  }

  /**
   * Perform complete analysis
   */
  analyzeAll(): TemplateAnalysis {
    logger.info('Starting comprehensive template analysis...');

    const nodeCoverage = this.analyzeNodeCoverage();
    const complexity = this.analyzeComplexityDistribution();
    const serviceCoverage = this.analyzeServiceCoverage();
    const useCaseCoverage = this.analyzeUseCaseCoverage();
    const coverageGaps = this.identifyGaps();
    const recommendations = this.generateRecommendations();

    const analysis: TemplateAnalysis = {
      overview: {
        totalTemplates: nodeCoverage.totalTemplates,
        uniqueNodeTypes: nodeCoverage.uniqueNodeTypes,
        averageNodesPerWorkflow: Math.round(complexity.averageNodeCount.overall * 10) / 10,
        analyzedAt: new Date().toISOString()
      },
      nodeCoverage,
      complexity,
      serviceCoverage,
      useCaseCoverage,
      coverageGaps,
      recommendations
    };

    logger.info('Template analysis complete');
    return analysis;
  }

  /**
   * Extract service names from node types
   */
  private extractServicesFromNodes(nodeTypes: string[]): string[] {
    const services = new Set<string>();

    for (const nodeType of nodeTypes) {
      // Remove package prefix
      const withoutPackage = nodeType.replace(/^[^.]+\./, '');

      // Skip generic nodes
      if (this.isGenericNode(withoutPackage)) {
        continue;
      }

      // Extract service name (capitalize first letter)
      const service = withoutPackage.charAt(0).toUpperCase() + withoutPackage.slice(1);
      services.add(service);
    }

    return Array.from(services);
  }

  /**
   * Check if a node is generic (not a service integration)
   */
  private isGenericNode(nodeType: string): boolean {
    const genericNodes = [
      'webhook', 'code', 'function', 'set', 'if', 'switch', 'merge', 'split',
      'aggregate', 'loop', 'schedule', 'cron', 'manual', 'execute', 'http',
      'item', 'batch', 'filter', 'sort', 'limit', 'wait', 'error'
    ];

    return genericNodes.some(generic => nodeType.toLowerCase().includes(generic));
  }

  /**
   * Categorize use case based on text analysis
   */
  private categorizeUseCase(text: string): string[] {
    const categories = new Set<string>();

    const categoryKeywords: Record<string, string[]> = {
      'Data Sync': ['sync', 'synchronize', 'update', 'refresh'],
      'Notifications': ['notify', 'alert', 'notification', 'message', 'send email'],
      'Data Processing': ['process', 'transform', 'parse', 'extract', 'format'],
      'Automation': ['automate', 'automatic', 'trigger', 'schedule'],
      'AI/ML': ['ai', 'openai', 'gpt', 'machine learning', 'llm', 'agent', 'langchain'],
      'Webhooks': ['webhook', 'api', 'endpoint', 'http request'],
      'Database': ['database', 'sql', 'postgres', 'mysql', 'mongodb'],
      'File Management': ['file', 'upload', 'download', 'storage', 'drive'],
      'Content Creation': ['create', 'generate', 'write', 'compose'],
      'Monitoring': ['monitor', 'track', 'watch', 'check', 'status'],
      'Integration': ['integrate', 'connect', 'link', 'bridge'],
      'Reporting': ['report', 'dashboard', 'analytics', 'metrics']
    };

    for (const [category, keywords] of Object.entries(categoryKeywords)) {
      if (keywords.some(keyword => text.includes(keyword))) {
        categories.add(category);
      }
    }

    return Array.from(categories);
  }

  /**
   * Identify potential missing use cases
   */
  private identifyMissingUseCases(existingCategories: Map<string, string[]>): string[] {
    const commonUseCases = [
      'E-commerce order processing',
      'Customer support automation',
      'Lead generation and nurturing',
      'Social media management',
      'Invoice and billing automation',
      'Inventory management',
      'Employee onboarding',
      'Meeting scheduling',
      'Document generation',
      'Quality assurance automation'
    ];

    const missing: string[] = [];
    for (const useCase of commonUseCases) {
      const found = Array.from(existingCategories.keys()).some(
        category => category.toLowerCase().includes(useCase.toLowerCase().split(' ')[0])
      );
      if (!found) {
        missing.push(useCase);
      }
    }

    return missing;
  }

  /**
   * Check if a node type is critical (commonly used or important)
   */
  private isCriticalNode(nodeType: string): boolean {
    const criticalNodes = [
      'slack', 'discord', 'notion', 'airtable', 'gmail', 'sheets',
      'github', 'jira', 'trello', 'asana', 'stripe', 'shopify'
    ];

    const lowerType = nodeType.toLowerCase();
    return criticalNodes.some(critical => lowerType.includes(critical));
  }

  /**
   * Format node type for display
   */
  private formatNodeType(nodeType: string): string {
    // Remove package prefix
    const withoutPackage = nodeType.replace(/^[^.]+\./, '');

    // Add spaces before capitals
    const withSpaces = withoutPackage.replace(/([A-Z])/g, ' $1').trim();

    // Capitalize first letter
    return withSpaces.charAt(0).toUpperCase() + withSpaces.slice(1);
  }
}
