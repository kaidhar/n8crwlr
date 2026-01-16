import { ToolDocumentation } from '../types';

export const estimateWorkflowPerformanceDoc: ToolDocumentation = {
  name: 'estimate_workflow_performance',
  category: 'validation',
  essentials: {
    description: 'Estimate workflow performance: execution time, memory usage, CPU/network load. Identifies bottlenecks and provides optimization recommendations.',
    keyParameters: ['workflow'],
    example: 'estimate_workflow_performance({workflow: {nodes: [...], connections: {...}}})',
    performance: 'Fast (30-150ms depending on workflow size)',
    tips: [
      'Use before deploying resource-intensive workflows',
      'Check critical path time to estimate actual runtime',
      'Review quick wins for easy performance improvements',
      'Monitor memory usage for large data processing workflows'
    ]
  },
  full: {
    description: 'Performs comprehensive performance analysis of n8n workflows. Estimates execution time using critical path analysis and parallelization detection. Predicts resource usage including memory (peak and average), CPU intensity, and network bandwidth. Identifies performance bottlenecks and provides prioritized optimization recommendations with expected improvements and implementation difficulty.',
    parameters: {
      workflow: {
        type: 'object',
        required: true,
        description: 'The complete workflow JSON to analyze. Must include nodes array and connections object for accurate path analysis.'
      }
    },
    returns: 'Object with execution time breakdown (total, critical path, parallel savings), resource usage (memory, CPU, network), prioritized recommendations, and performance summary with bottlenecks and quick wins',
    examples: [
      'estimate_workflow_performance({workflow: myWorkflow}) - Get complete performance analysis',
      'const perf = estimate_workflow_performance({workflow: myWorkflow}); console.log(perf.executionTime.critical) - Get critical path time',
      'const perf = estimate_workflow_performance({workflow: myWorkflow}); console.log(perf.recommendations.filter(r => r.priority === "critical")) - Get critical optimizations',
      'const perf = estimate_workflow_performance({workflow: myWorkflow}); console.log(perf.summary.quickWins) - Get easy optimization wins'
    ],
    useCases: [
      'Pre-deployment performance validation',
      'Identify execution bottlenecks before production',
      'Plan resource allocation for workflow execution',
      'Optimize slow workflows with targeted recommendations',
      'Estimate costs for cloud-based n8n deployments',
      'Compare performance of different workflow designs',
      'Validate SLA compliance before deployment',
      'Identify memory-intensive operations',
      'Optimize API call patterns and reduce external dependencies'
    ],
    performance: 'Fast (30-150ms). Analysis time depends on workflow size and connection complexity. Critical path calculation is O(V+E) where V = nodes, E = connections. Typical workflows complete in under 100ms.',
    bestPractices: [
      'Run performance estimation during development, not just before deployment',
      'Address critical priority recommendations first',
      'Focus on quick wins (easy difficulty + high priority)',
      'Keep critical path execution time under 30 seconds for responsive workflows',
      'Monitor peak memory usage for workflows processing large files',
      'Batch API calls when possible to reduce network overhead',
      'Use workflow splitting (sub-workflows) for long-running processes',
      'Implement caching for repeated expensive operations',
      'Profile custom code nodes separately for accurate estimates'
    ],
    pitfalls: [
      'Estimates are based on typical node behavior - actual times vary with data',
      'Network latency depends on external service performance',
      'AI node execution times vary significantly with model and prompt size',
      'Loop iterations are estimated - actual count depends on data',
      'Custom code nodes have low confidence estimates',
      'Memory estimates do not account for input data size',
      'Parallel execution depends on n8n instance configuration',
      'Database query performance depends on indexes and data volume'
    ],
    relatedTools: [
      'analyze_workflow_complexity',
      'validate_workflow',
      'validate_workflow_dependencies',
      'n8n_get_workflow_structure',
      'n8n_autofix_workflow'
    ],
    executionTimeMetrics: {
      total: 'Sum of all node execution times if run sequentially (worst case)',
      critical: 'Longest path through workflow (actual execution time with parallelization)',
      parallel: 'Time saved by parallel execution (total - critical)',
      breakdown: 'Per-node estimates with confidence levels and influencing factors',
      confidenceLevels: {
        high: 'Standard nodes with predictable behavior (Set, IF, Switch)',
        medium: 'API/database nodes with typical network latency',
        low: 'AI nodes, custom code, loops (highly variable)'
      },
      factors: 'List of factors affecting execution time (batch size, loops, timeouts, API calls)'
    },
    resourceMetrics: {
      memory: {
        total: 'Cumulative memory usage across all nodes',
        peak: 'Maximum memory usage at any point (critical for resource planning)',
        perNode: 'Individual node memory estimates with confidence'
      },
      cpu: {
        averageIntensity: 'Overall CPU load (low/medium/high)',
        parallelNodes: 'Nodes that can execute in parallel',
        sequentialNodes: 'Nodes that must execute sequentially',
        categories: {
          low: 'Logic nodes (Set, IF, Switch) - minimal CPU',
          medium: 'Code nodes, data transforms - moderate CPU',
          high: 'AI nodes, aggregations - intensive CPU'
        }
      },
      network: {
        totalBandwidth: 'Estimated bandwidth usage in KB/s',
        totalRequests: 'Number of external HTTP/API requests',
        externalCalls: 'Count of nodes making external calls'
      }
    },
    recommendations: {
      types: {
        execution: 'Optimize execution time (caching, batching, parallelization)',
        memory: 'Reduce memory usage (streaming, smaller batches)',
        network: 'Optimize network usage (batch calls, caching)',
        architecture: 'Structural improvements (sub-workflows, better parallelization)'
      },
      priorities: {
        critical: 'Must address before production (execution time > 60s)',
        high: 'Significant impact on performance (execution time > 5s per node)',
        medium: 'Notable improvements available (high memory usage)',
        low: 'Minor optimizations (general best practices)'
      },
      difficulty: {
        easy: 'Quick configuration changes (30-70% improvement)',
        medium: 'Moderate refactoring (workflow restructuring, batching)',
        hard: 'Major architectural changes (sub-workflows, redesign)'
      },
      expectedImprovement: 'Quantified improvement estimate (e.g., "30-50% faster execution")'
    },
    performanceSummary: {
      overallPerformance: {
        excellent: 'Critical path < 10s, well-optimized',
        good: 'Critical path 10-30s, acceptable performance',
        fair: 'Critical path 30-60s, needs optimization',
        poor: 'Critical path > 60s, significant issues'
      },
      bottlenecks: 'List of identified performance issues (slow nodes, high memory, many API calls)',
      quickWins: 'Easy optimizations with significant impact (prioritize these first)'
    },
    specificNodeTypes: {
      api_nodes: {
        estimatedTime: '1000ms per request',
        factors: 'Network latency, API response time, timeout settings',
        recommendations: 'Caching, batching, parallel requests, timeout optimization'
      },
      ai_nodes: {
        estimatedTime: '3000-5000ms per inference',
        factors: 'Model size, token count, context length, provider latency',
        recommendations: 'Use faster models, reduce max tokens, implement caching, prompt optimization'
      },
      database_nodes: {
        estimatedTime: '400-500ms per query',
        factors: 'Query complexity, data volume, indexes, network latency',
        recommendations: 'Optimize queries, add indexes, use connection pooling, implement caching'
      },
      loop_nodes: {
        estimatedTime: 'Base time × iteration count',
        factors: 'Number of items, batch size, loop body complexity',
        recommendations: 'Use batching, vectorized operations, limit iterations, parallel processing'
      },
      code_nodes: {
        estimatedTime: '100ms (variable)',
        factors: 'Code complexity, data volume, synchronous operations',
        recommendations: 'Optimize algorithms, use built-in nodes, avoid blocking operations'
      }
    }
  }
};
