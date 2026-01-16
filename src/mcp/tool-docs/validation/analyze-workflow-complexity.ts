import { ToolDocumentation } from '../types';

export const analyzeWorkflowComplexityDoc: ToolDocumentation = {
  name: 'analyze_workflow_complexity',
  category: 'validation',
  essentials: {
    description: 'Analyze workflow complexity: node count, connections, expressions, nesting. Returns score (0-100), complexity level, and actionable recommendations.',
    keyParameters: ['workflow'],
    example: 'analyze_workflow_complexity({workflow: {nodes: [...], connections: {...}}})',
    performance: 'Fast (10-50ms)',
    tips: [
      'Use to assess workflow maintainability before expanding',
      'Review recommendations to identify optimization opportunities',
      'Complex workflows (score > 50) benefit from sub-workflows',
      'Monitor estimated execution time for performance planning'
    ]
  },
  full: {
    description: 'Performs comprehensive complexity analysis of n8n workflows. Calculates a complexity score (0-100) based on node count, connection patterns, expression complexity, and nesting depth. Provides detailed breakdown of workflow structure and actionable recommendations for optimization, simplification, and improved maintainability.',
    parameters: {
      workflow: {
        type: 'object',
        required: true,
        description: 'The complete workflow JSON to analyze. Must include nodes array and connections object.'
      }
    },
    returns: 'Object with metrics (scores and breakdown), recommendations (array of suggestions), and summary (human-readable description)',
    examples: [
      'analyze_workflow_complexity({workflow: myWorkflow}) - Get complexity analysis with recommendations',
      'const analysis = analyze_workflow_complexity({workflow: myWorkflow}); console.log(analysis.metrics.overallScore) - Check complexity score',
      'const analysis = analyze_workflow_complexity({workflow: myWorkflow}); console.log(analysis.recommendations.filter(r => r.impact === "high")) - Get high-impact recommendations'
    ],
    useCases: [
      'Assess workflow maintainability before adding more nodes',
      'Identify when to split workflows into sub-workflows',
      'Optimize complex workflows by following recommendations',
      'Estimate workflow execution time for planning',
      'Review workflow structure during development',
      'Identify performance bottlenecks (loops, AI nodes, sub-workflows)',
      'Track workflow complexity trends over time'
    ],
    performance: 'Fast (10-50ms). Analysis time is proportional to workflow size. Typical workflows complete in under 30ms.',
    bestPractices: [
      'Run analysis periodically as workflows grow',
      'Keep complexity score below 50 for better maintainability',
      'Address high-impact recommendations first',
      'Use sub-workflows when node count exceeds 30',
      'Break nested expressions into multiple Set nodes',
      'Limit loops to 3 or fewer for predictable performance',
      'Add error handling if workflow is complex (score > 40)'
    ],
    pitfalls: [
      'Score is relative - simple workflows may still fail without error handling',
      'Execution time is estimated - actual time depends on API responses',
      'Nesting depth cannot be determined for sub-workflows without execution',
      'Recommendations are suggestions - use judgment based on use case',
      'Very simple workflows (< 5 nodes) may not need all recommendations'
    ],
    relatedTools: ['validate_workflow', 'n8n_get_workflow_structure', 'analyze_ai_workflow', 'n8n_autofix_workflow'],
    metrics: {
      overallScore: 'Combined complexity score (0-100). Higher = more complex. Based on node count (30%), connections (30%), expressions (20%), nesting (20%).',
      complexity: 'Classification: simple (< 25), moderate (25-49), complex (50-74), very complex (75-100).',
      nodeCount: 'Number of nodes contributes 0-30 points to overall score.',
      connectionComplexity: 'Branches, loops, and parallel paths contribute 0-30 points.',
      expressionComplexity: 'Simple, complex, and nested expressions contribute 0-20 points.',
      nestingDepth: 'Sub-workflows and nesting levels contribute 0-20 points.',
      estimatedExecutionTime: 'Rough estimate in seconds based on node types. HTTP: ~1s, Database: ~0.5s, AI: ~3s, Logic: ~0.05s.'
    },
    breakdown: {
      nodes: 'Total nodes, triggers, actions, logic nodes, and AI nodes.',
      connections: 'Total connections, branches (IF/Switch outputs), loops (backwards connections), parallel paths.',
      expressions: 'Total expressions, simple (property access), complex (functions/operators), nested (expressions in expressions).',
      subWorkflows: 'Count of Execute Workflow nodes and maximum detected nesting depth.'
    },
    recommendations: {
      types: 'warning (address soon), suggestion (consider), best-practice (follow when possible).',
      categories: 'performance, maintainability, reliability, simplification.',
      impact: 'low, medium, high - indicates importance of addressing the recommendation.',
      actionable: 'Boolean indicating if recommendation includes specific action steps.'
    }
  }
};
