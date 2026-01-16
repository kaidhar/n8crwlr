/**
 * Workflow Complexity Analyzer
 *
 * Analyzes n8n workflows to determine complexity metrics and provide recommendations.
 * Helps users understand workflow complexity and identify potential issues.
 */

export interface ComplexityMetrics {
  // Overall score (0-100, where 100 is most complex)
  overallScore: number;
  complexity: 'simple' | 'moderate' | 'complex' | 'very complex';

  // Individual metrics
  nodeCount: number;
  connectionComplexity: number;
  expressionComplexity: number;
  nestingDepth: number;
  estimatedExecutionTime: number; // in seconds

  // Detailed breakdown
  breakdown: {
    nodes: {
      total: number;
      triggers: number;
      actions: number;
      logic: number;
      aiNodes: number;
    };
    connections: {
      total: number;
      branches: number;
      loops: number;
      parallelPaths: number;
    };
    expressions: {
      total: number;
      simple: number;
      complex: number;
      nested: number;
    };
    subWorkflows: {
      count: number;
      maxDepth: number;
    };
  };
}

export interface ComplexityRecommendation {
  type: 'warning' | 'suggestion' | 'best-practice';
  category: 'performance' | 'maintainability' | 'reliability' | 'simplification';
  message: string;
  impact: 'low' | 'medium' | 'high';
  actionable: boolean;
  suggestion?: string;
}

export interface ComplexityAnalysis {
  metrics: ComplexityMetrics;
  recommendations: ComplexityRecommendation[];
  summary: string;
}

interface WorkflowNode {
  id: string;
  name: string;
  type: string;
  typeVersion?: number;
  position: [number, number];
  parameters: Record<string, any>;
  credentials?: Record<string, string>;
  disabled?: boolean;
}

interface WorkflowConnection {
  [outputIndex: string]: Array<{
    node: string;
    type: string;
    index: number;
  }>;
}

interface Workflow {
  nodes: WorkflowNode[];
  connections: Record<string, WorkflowConnection>;
  settings?: Record<string, any>;
}

export class WorkflowComplexityAnalyzer {

  /**
   * Analyze workflow complexity
   */
  analyze(workflow: Workflow): ComplexityAnalysis {
    const metrics = this.calculateMetrics(workflow);
    const recommendations = this.generateRecommendations(metrics, workflow);
    const summary = this.generateSummary(metrics);

    return {
      metrics,
      recommendations,
      summary
    };
  }

  /**
   * Calculate all complexity metrics
   */
  private calculateMetrics(workflow: Workflow): ComplexityMetrics {
    const nodeCount = this.calculateNodeCount(workflow);
    const connectionComplexity = this.calculateConnectionComplexity(workflow);
    const expressionComplexity = this.calculateExpressionComplexity(workflow);
    const nestingDepth = this.calculateNestingDepth(workflow);
    const estimatedExecutionTime = this.estimateExecutionTime(workflow);

    const breakdown = this.generateBreakdown(workflow);

    // Calculate overall score (0-100)
    const overallScore = this.calculateOverallScore({
      nodeCount,
      connectionComplexity,
      expressionComplexity,
      nestingDepth
    });

    // Determine complexity level
    let complexity: 'simple' | 'moderate' | 'complex' | 'very complex';
    if (overallScore < 25) complexity = 'simple';
    else if (overallScore < 50) complexity = 'moderate';
    else if (overallScore < 75) complexity = 'complex';
    else complexity = 'very complex';

    return {
      overallScore,
      complexity,
      nodeCount,
      connectionComplexity,
      expressionComplexity,
      nestingDepth,
      estimatedExecutionTime,
      breakdown
    };
  }

  /**
   * Calculate node count metric (0-30 points)
   */
  private calculateNodeCount(workflow: Workflow): number {
    const count = workflow.nodes?.length || 0;

    // Score calculation:
    // 1-5 nodes: 0-5 points
    // 6-15 nodes: 6-15 points
    // 16-30 nodes: 16-25 points
    // 31+ nodes: 26-30 points

    if (count <= 5) return count;
    if (count <= 15) return 5 + Math.min(count - 5, 10);
    if (count <= 30) return 15 + Math.min((count - 15) / 2, 10);
    return 25 + Math.min((count - 30) / 10, 5);
  }

  /**
   * Calculate connection complexity (0-30 points)
   */
  private calculateConnectionComplexity(workflow: Workflow): number {
    let score = 0;

    const analysis = this.analyzeConnections(workflow);

    // Base connection count (0-10 points)
    score += Math.min(analysis.total / 2, 10);

    // Branches add complexity (0-10 points)
    score += Math.min(analysis.branches * 2, 10);

    // Loops add significant complexity (0-10 points)
    score += Math.min(analysis.loops * 5, 10);

    return Math.min(score, 30);
  }

  /**
   * Calculate expression complexity (0-20 points)
   */
  private calculateExpressionComplexity(workflow: Workflow): number {
    const analysis = this.analyzeExpressions(workflow);

    let score = 0;

    // Simple expressions (0-5 points)
    score += Math.min(analysis.simple * 0.5, 5);

    // Complex expressions (0-10 points)
    score += Math.min(analysis.complex * 2, 10);

    // Nested expressions (0-5 points)
    score += Math.min(analysis.nested * 3, 5);

    return Math.min(score, 20);
  }

  /**
   * Calculate nesting depth (0-20 points)
   */
  private calculateNestingDepth(workflow: Workflow): number {
    const subWorkflowCount = this.countSubWorkflows(workflow);
    const maxDepth = this.calculateMaxDepth(workflow);

    let score = 0;

    // Sub-workflow count (0-10 points)
    score += Math.min(subWorkflowCount * 3, 10);

    // Nesting depth (0-10 points)
    score += Math.min(maxDepth * 5, 10);

    return Math.min(score, 20);
  }

  /**
   * Calculate overall complexity score
   */
  private calculateOverallScore(metrics: {
    nodeCount: number;
    connectionComplexity: number;
    expressionComplexity: number;
    nestingDepth: number;
  }): number {
    return Math.min(
      metrics.nodeCount +
      metrics.connectionComplexity +
      metrics.expressionComplexity +
      metrics.nestingDepth,
      100
    );
  }

  /**
   * Analyze connections to detect branches, loops, and parallel paths
   */
  private analyzeConnections(workflow: Workflow): {
    total: number;
    branches: number;
    loops: number;
    parallelPaths: number;
  } {
    const connections = workflow.connections || {};
    let totalConnections = 0;
    let branches = 0;
    let loops = 0;

    // Count connections and detect branches
    for (const [sourceNode, outputs] of Object.entries(connections)) {
      for (const [outputIndex, targets] of Object.entries(outputs)) {
        totalConnections += targets.length;

        // Branch detected: multiple connections from same output
        if (targets.length > 1) {
          branches += targets.length - 1;
        }

        // Simple loop detection: connection back to earlier node
        for (const target of targets) {
          const sourceIdx = workflow.nodes.findIndex(n => n.name === sourceNode);
          const targetIdx = workflow.nodes.findIndex(n => n.name === target.node);
          if (targetIdx !== -1 && targetIdx < sourceIdx) {
            loops++;
          }
        }
      }
    }

    // Estimate parallel paths
    const parallelPaths = branches > 0 ? Math.ceil(branches / 2) : 0;

    return {
      total: totalConnections,
      branches,
      loops,
      parallelPaths
    };
  }

  /**
   * Analyze expressions in workflow
   */
  private analyzeExpressions(workflow: Workflow): {
    total: number;
    simple: number;
    complex: number;
    nested: number;
  } {
    let simple = 0;
    let complex = 0;
    let nested = 0;

    const expressionPattern = /\{\{[^}]+\}\}/g;

    for (const node of workflow.nodes || []) {
      const paramStr = JSON.stringify(node.parameters || {});
      const expressions = paramStr.match(expressionPattern) || [];

      for (const expr of expressions) {
        // Remove {{ }}
        const content = expr.slice(2, -2).trim();

        // Nested if contains multiple {{ }}
        if (content.includes('{{')) {
          nested++;
        }
        // Complex if has function calls, ternary, or multiple operators
        else if (
          content.includes('(') ||
          content.includes('?') ||
          (content.match(/[+\-*/%<>=!&|]/g) || []).length > 2
        ) {
          complex++;
        }
        // Simple property access
        else {
          simple++;
        }
      }
    }

    return {
      total: simple + complex + nested,
      simple,
      complex,
      nested
    };
  }

  /**
   * Count sub-workflows (Execute Workflow nodes)
   */
  private countSubWorkflows(workflow: Workflow): number {
    return workflow.nodes?.filter(n =>
      n.type === 'n8n-nodes-base.executeWorkflow'
    ).length || 0;
  }

  /**
   * Calculate maximum nesting depth (currently just checks for sub-workflows)
   */
  private calculateMaxDepth(workflow: Workflow): number {
    const subWorkflows = this.countSubWorkflows(workflow);
    // For now, assume depth = 1 per sub-workflow (can't analyze nested without execution)
    return subWorkflows > 0 ? 1 : 0;
  }

  /**
   * Estimate execution time in seconds
   */
  private estimateExecutionTime(workflow: Workflow): number {
    let totalTime = 0;

    for (const node of workflow.nodes || []) {
      // Base time per node type
      if (node.type.includes('trigger')) {
        totalTime += 0; // Triggers don't add to execution time
      } else if (node.type.includes('httpRequest') || node.type.includes('Webhook')) {
        totalTime += 1.0; // HTTP requests: ~1 second
      } else if (node.type.includes('postgres') || node.type.includes('mysql') || node.type.includes('mongo')) {
        totalTime += 0.5; // Database: ~0.5 seconds
      } else if (node.type.includes('code') || node.type.includes('function')) {
        totalTime += 0.1; // Code execution: ~0.1 seconds
      } else if (node.type.includes('set') || node.type.includes('if') || node.type.includes('switch')) {
        totalTime += 0.05; // Logic nodes: ~0.05 seconds
      } else if (node.type.includes('langchain') || node.type.includes('openAi') || node.type.includes('anthropic')) {
        totalTime += 3.0; // AI nodes: ~3 seconds
      } else {
        totalTime += 0.2; // Default: ~0.2 seconds
      }
    }

    return Math.round(totalTime * 10) / 10; // Round to 1 decimal
  }

  /**
   * Generate detailed breakdown
   */
  private generateBreakdown(workflow: Workflow): ComplexityMetrics['breakdown'] {
    const nodes = workflow.nodes || [];

    // Categorize nodes
    const triggers = nodes.filter(n => n.type.includes('trigger')).length;
    const logic = nodes.filter(n =>
      n.type.includes('if') ||
      n.type.includes('switch') ||
      n.type.includes('merge') ||
      n.type.includes('filter')
    ).length;
    const aiNodes = nodes.filter(n =>
      n.type.includes('langchain') ||
      n.type.includes('openAi') ||
      n.type.includes('anthropic')
    ).length;

    const connections = this.analyzeConnections(workflow);
    const expressions = this.analyzeExpressions(workflow);

    return {
      nodes: {
        total: nodes.length,
        triggers,
        actions: nodes.length - triggers - logic,
        logic,
        aiNodes
      },
      connections: {
        total: connections.total,
        branches: connections.branches,
        loops: connections.loops,
        parallelPaths: connections.parallelPaths
      },
      expressions: {
        total: expressions.total,
        simple: expressions.simple,
        complex: expressions.complex,
        nested: expressions.nested
      },
      subWorkflows: {
        count: this.countSubWorkflows(workflow),
        maxDepth: this.calculateMaxDepth(workflow)
      }
    };
  }

  /**
   * Generate recommendations based on metrics
   */
  private generateRecommendations(metrics: ComplexityMetrics, workflow: Workflow): ComplexityRecommendation[] {
    const recommendations: ComplexityRecommendation[] = [];

    // Node count recommendations
    if (metrics.breakdown.nodes.total > 50) {
      recommendations.push({
        type: 'warning',
        category: 'maintainability',
        message: `Workflow has ${metrics.breakdown.nodes.total} nodes, which may be difficult to maintain`,
        impact: 'high',
        actionable: true,
        suggestion: 'Consider splitting into multiple sub-workflows for better organization'
      });
    } else if (metrics.breakdown.nodes.total > 30) {
      recommendations.push({
        type: 'suggestion',
        category: 'maintainability',
        message: `Workflow has ${metrics.breakdown.nodes.total} nodes`,
        impact: 'medium',
        actionable: true,
        suggestion: 'Consider grouping related nodes into sub-workflows'
      });
    }

    // Connection complexity recommendations
    if (metrics.breakdown.connections.loops > 3) {
      recommendations.push({
        type: 'warning',
        category: 'performance',
        message: `Workflow contains ${metrics.breakdown.connections.loops} loops which may impact performance`,
        impact: 'high',
        actionable: true,
        suggestion: 'Ensure loops have proper exit conditions and consider batch processing'
      });
    }

    if (metrics.breakdown.connections.branches > 10) {
      recommendations.push({
        type: 'suggestion',
        category: 'maintainability',
        message: `Workflow has ${metrics.breakdown.connections.branches} branches`,
        impact: 'medium',
        actionable: true,
        suggestion: 'Use Switch node instead of multiple IF nodes for better organization'
      });
    }

    // Expression complexity recommendations
    if (metrics.breakdown.expressions.nested > 5) {
      recommendations.push({
        type: 'warning',
        category: 'maintainability',
        message: `${metrics.breakdown.expressions.nested} nested expressions detected`,
        impact: 'high',
        actionable: true,
        suggestion: 'Break complex expressions into multiple Set nodes for better readability'
      });
    }

    if (metrics.breakdown.expressions.complex > 20) {
      recommendations.push({
        type: 'suggestion',
        category: 'maintainability',
        message: `${metrics.breakdown.expressions.complex} complex expressions detected`,
        impact: 'medium',
        actionable: true,
        suggestion: 'Consider using Code node for complex logic instead of expressions'
      });
    }

    // Sub-workflow recommendations
    if (metrics.breakdown.subWorkflows.count > 5) {
      recommendations.push({
        type: 'suggestion',
        category: 'performance',
        message: `Workflow calls ${metrics.breakdown.subWorkflows.count} sub-workflows`,
        impact: 'medium',
        actionable: true,
        suggestion: 'Ensure sub-workflows are necessary and consider inline alternatives for simple operations'
      });
    }

    // AI node recommendations
    if (metrics.breakdown.nodes.aiNodes > 0) {
      recommendations.push({
        type: 'best-practice',
        category: 'reliability',
        message: `Workflow uses ${metrics.breakdown.nodes.aiNodes} AI nodes`,
        impact: 'medium',
        actionable: true,
        suggestion: 'Add error handling and retry logic for AI nodes due to potential rate limits and failures'
      });
    }

    // Execution time recommendations
    if (metrics.estimatedExecutionTime > 60) {
      recommendations.push({
        type: 'warning',
        category: 'performance',
        message: `Estimated execution time is ${metrics.estimatedExecutionTime} seconds`,
        impact: 'high',
        actionable: true,
        suggestion: 'Consider using queue-based processing or breaking into smaller workflows'
      });
    } else if (metrics.estimatedExecutionTime > 30) {
      recommendations.push({
        type: 'suggestion',
        category: 'performance',
        message: `Estimated execution time is ${metrics.estimatedExecutionTime} seconds`,
        impact: 'medium',
        actionable: true,
        suggestion: 'Monitor execution time and optimize slow nodes if needed'
      });
    }

    // Best practices
    if (metrics.breakdown.nodes.total > 10 && metrics.breakdown.connections.loops === 0) {
      const hasErrorHandling = workflow.nodes?.some(n =>
        n.parameters?.onError || n.parameters?.continueOnFail
      );

      if (!hasErrorHandling) {
        recommendations.push({
          type: 'best-practice',
          category: 'reliability',
          message: 'No error handling detected in workflow',
          impact: 'high',
          actionable: true,
          suggestion: 'Add error handling (continueOnFail, retryOnFail) to critical nodes'
        });
      }
    }

    return recommendations;
  }

  /**
   * Generate human-readable summary
   */
  private generateSummary(metrics: ComplexityMetrics): string {
    const { complexity, breakdown } = metrics;

    let summary = `This workflow is ${complexity} `;
    summary += `with ${breakdown.nodes.total} nodes, `;
    summary += `${breakdown.connections.total} connections`;

    if (breakdown.expressions.total > 0) {
      summary += `, and ${breakdown.expressions.total} expressions`;
    }

    summary += `. `;

    if (breakdown.connections.branches > 0) {
      summary += `It includes ${breakdown.connections.branches} conditional branches `;
    }

    if (breakdown.connections.loops > 0) {
      summary += `and ${breakdown.connections.loops} loops `;
    }

    if (breakdown.subWorkflows.count > 0) {
      summary += `and calls ${breakdown.subWorkflows.count} sub-workflows `;
    }

    summary += `. Estimated execution time: ${metrics.estimatedExecutionTime}s.`;

    return summary;
  }
}
