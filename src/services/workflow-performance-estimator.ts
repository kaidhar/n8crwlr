import { Workflow, WorkflowNode, WorkflowConnection } from '../types/n8n-api';
import { NodeRepository } from '../database/node-repository';

/**
 * Execution time estimate for a node
 */
export interface NodeExecutionEstimate {
  nodeId: string;
  nodeName: string;
  nodeType: string;
  estimatedTime: number; // in milliseconds
  confidence: 'high' | 'medium' | 'low';
  factors: string[];
}

/**
 * Resource usage estimate for a node
 */
export interface NodeResourceEstimate {
  nodeId: string;
  nodeName: string;
  nodeType: string;
  memory: {
    estimated: number; // in MB
    peak: number; // peak memory usage in MB
    confidence: 'high' | 'medium' | 'low';
  };
  cpu: {
    intensity: 'low' | 'medium' | 'high';
    parallelizable: boolean;
  };
  network: {
    bandwidth: number; // in KB/s
    requests: number; // number of HTTP requests
    confidence: 'high' | 'medium' | 'low';
  };
}

/**
 * Performance recommendation
 */
export interface PerformanceRecommendation {
  type: 'execution' | 'memory' | 'network' | 'architecture';
  priority: 'critical' | 'high' | 'medium' | 'low';
  nodeId?: string;
  nodeName?: string;
  issue: string;
  recommendation: string;
  expectedImprovement: string;
  difficulty: 'easy' | 'medium' | 'hard';
}

/**
 * Complete performance estimation result
 */
export interface PerformanceEstimation {
  executionTime: {
    total: number; // total execution time in ms
    critical: number; // longest path execution time in ms
    parallel: number; // time saved by parallelization in ms
    breakdown: NodeExecutionEstimate[];
  };
  resources: {
    memory: {
      total: number; // total memory in MB
      peak: number; // peak memory in MB
      perNode: NodeResourceEstimate[];
    };
    cpu: {
      averageIntensity: 'low' | 'medium' | 'high';
      parallelNodes: number;
      sequentialNodes: number;
    };
    network: {
      totalBandwidth: number; // total bandwidth in KB/s
      totalRequests: number;
      externalCalls: number;
    };
  };
  recommendations: PerformanceRecommendation[];
  summary: {
    overallPerformance: 'excellent' | 'good' | 'fair' | 'poor';
    bottlenecks: string[];
    quickWins: string[];
  };
}

/**
 * Service for estimating workflow performance characteristics
 * including execution time, resource usage, and optimization opportunities
 */
export class WorkflowPerformanceEstimator {
  private nodeRepository?: NodeRepository;

  // Node type execution time estimates (in milliseconds)
  private readonly executionTimes: Record<string, number> = {
    // API/HTTP nodes
    'n8n-nodes-base.httpRequest': 1000,
    'n8n-nodes-base.webhook': 50,

    // Database nodes
    'n8n-nodes-base.postgres': 500,
    'n8n-nodes-base.mysql': 500,
    'n8n-nodes-base.mongoDb': 400,
    'n8n-nodes-base.redis': 100,

    // AI nodes
    '@n8n/n8n-nodes-langchain.openAi': 3000,
    '@n8n/n8n-nodes-langchain.agent': 5000,
    '@n8n/n8n-nodes-langchain.chainLlm': 4000,
    'n8n-nodes-base.openAi': 3000,

    // Logic/Transform nodes
    'n8n-nodes-base.set': 50,
    'n8n-nodes-base.code': 100,
    'n8n-nodes-base.function': 100,
    'n8n-nodes-base.if': 50,
    'n8n-nodes-base.switch': 50,
    'n8n-nodes-base.merge': 100,
    'n8n-nodes-base.splitInBatches': 50,

    // File operations
    'n8n-nodes-base.readBinaryFile': 200,
    'n8n-nodes-base.writeBinaryFile': 300,

    // Email nodes
    'n8n-nodes-base.emailSend': 800,
    'n8n-nodes-base.gmail': 1000,

    // Default for unknown nodes
    'default': 200
  };

  // Memory usage estimates (in MB)
  private readonly memoryUsage: Record<string, number> = {
    // Large data processing
    'n8n-nodes-base.readBinaryFile': 50,
    'n8n-nodes-base.spreadsheetFile': 30,
    'n8n-nodes-base.aggregate': 40,

    // AI nodes (need memory for context)
    '@n8n/n8n-nodes-langchain.openAi': 100,
    '@n8n/n8n-nodes-langchain.agent': 150,

    // Database nodes
    'n8n-nodes-base.postgres': 20,
    'n8n-nodes-base.mysql': 20,
    'n8n-nodes-base.mongoDb': 25,

    // Default small memory footprint
    'default': 10
  };

  constructor(nodeRepository?: NodeRepository) {
    this.nodeRepository = nodeRepository;
  }

  /**
   * Estimate complete performance characteristics of a workflow
   */
  async estimatePerformance(workflow: Workflow): Promise<PerformanceEstimation> {
    // Estimate execution times
    const executionBreakdown = this.estimateExecutionTimes(workflow);
    const executionTime = this.calculateTotalExecutionTime(workflow, executionBreakdown);

    // Estimate resource usage
    const resourceBreakdown = this.estimateResourceUsage(workflow);
    const resources = this.aggregateResourceUsage(resourceBreakdown);

    // Generate recommendations
    const recommendations = this.generateRecommendations(
      workflow,
      executionBreakdown,
      resourceBreakdown,
      executionTime
    );

    // Generate summary
    const summary = this.generateSummary(executionTime, resources, recommendations);

    return {
      executionTime,
      resources,
      recommendations,
      summary
    };
  }

  /**
   * Estimate execution time for each node
   */
  private estimateExecutionTimes(workflow: Workflow): NodeExecutionEstimate[] {
    const estimates: NodeExecutionEstimate[] = [];

    for (const node of workflow.nodes) {
      const estimate = this.estimateNodeExecutionTime(node);
      estimates.push(estimate);
    }

    return estimates;
  }

  /**
   * Estimate execution time for a single node
   */
  private estimateNodeExecutionTime(node: WorkflowNode): NodeExecutionEstimate {
    const baseTime = this.getBaseExecutionTime(node.type);
    const factors: string[] = [];
    let multiplier = 1.0;
    let confidence: 'high' | 'medium' | 'low' = 'medium';

    // Check for batch operations
    if (node.parameters?.batchSize || node.parameters?.splitInBatches) {
      const batchSize = Number(node.parameters.batchSize) || 10;
      multiplier *= Math.max(1, batchSize / 10);
      factors.push(`Batch processing (size: ${batchSize})`);
      confidence = 'low';
    }

    // Check for loops
    if (node.type.includes('Split') || node.type.includes('Loop')) {
      multiplier *= 5; // Assume 5 iterations on average
      factors.push('Loop/iteration node (5x estimate)');
      confidence = 'low';
    }

    // Check for file operations
    if (node.type.includes('File') || node.type.includes('Binary')) {
      factors.push('File I/O operations');
      multiplier *= 1.5;
    }

    // Check for API rate limits
    if (this.isApiNode(node)) {
      factors.push('External API call (network latency)');
      const options = node.parameters?.options as any;
      if (options?.timeout) {
        const timeout = Number(options.timeout);
        if (timeout > baseTime) {
          multiplier *= 1.2;
          factors.push(`Custom timeout: ${timeout}ms`);
        }
      }
    }

    // Check for AI nodes with large context
    if (this.isAiNode(node)) {
      factors.push('AI inference (variable based on model and context)');
      confidence = 'low';

      if (node.parameters?.maxTokens) {
        const tokens = Number(node.parameters.maxTokens);
        if (tokens > 1000) {
          multiplier *= 1.5;
          factors.push(`Large token limit: ${tokens}`);
        }
      }
    }

    // Code nodes confidence
    if (node.type.includes('Code') || node.type.includes('Function')) {
      factors.push('Custom code execution (depends on implementation)');
      confidence = 'low';
    }

    const estimatedTime = Math.round(baseTime * multiplier);

    return {
      nodeId: node.id,
      nodeName: node.name,
      nodeType: node.type,
      estimatedTime,
      confidence,
      factors: factors.length > 0 ? factors : ['Standard node execution']
    };
  }

  /**
   * Get base execution time for a node type
   */
  private getBaseExecutionTime(nodeType: string): number {
    // Direct match
    if (this.executionTimes[nodeType]) {
      return this.executionTimes[nodeType];
    }

    // Pattern matching
    if (nodeType.includes('Http') || nodeType.includes('Api')) {
      return 1000;
    }
    if (nodeType.includes('Database') || nodeType.includes('Sql')) {
      return 500;
    }
    if (nodeType.includes('Ai') || nodeType.includes('OpenAi') || nodeType.includes('LangChain')) {
      return 3000;
    }
    if (nodeType.includes('File') || nodeType.includes('Binary')) {
      return 200;
    }
    if (nodeType.includes('Set') || nodeType.includes('If') || nodeType.includes('Switch')) {
      return 50;
    }

    return this.executionTimes.default;
  }

  /**
   * Calculate total execution time considering parallelization
   */
  private calculateTotalExecutionTime(
    workflow: Workflow,
    estimates: NodeExecutionEstimate[]
  ): PerformanceEstimation['executionTime'] {
    const nodeTimeMap = new Map<string, number>();
    estimates.forEach(est => nodeTimeMap.set(est.nodeId, est.estimatedTime));

    // Build execution graph
    const graph = this.buildExecutionGraph(workflow);

    // Calculate critical path (longest execution path)
    const critical = this.calculateCriticalPath(graph, nodeTimeMap);

    // Calculate total if all nodes ran sequentially
    const total = estimates.reduce((sum, est) => sum + est.estimatedTime, 0);

    // Calculate parallel savings
    const parallel = total - critical;

    return {
      total,
      critical,
      parallel,
      breakdown: estimates
    };
  }

  /**
   * Build execution graph from workflow connections
   */
  private buildExecutionGraph(workflow: Workflow): Map<string, string[]> {
    const graph = new Map<string, string[]>();

    // Initialize all nodes
    for (const node of workflow.nodes) {
      graph.set(node.id, []);
    }

    // Build adjacency list
    const connections = workflow.connections || {};
    for (const [sourceId, outputs] of Object.entries(connections)) {
      for (const output of Object.values(outputs as Record<string, any>)) {
        if (Array.isArray(output)) {
          for (const conn of output) {
            if (Array.isArray(conn)) {
              for (const c of conn) {
                const targetId = c.node;
                const children = graph.get(sourceId) || [];
                children.push(targetId);
                graph.set(sourceId, children);
              }
            }
          }
        }
      }
    }

    return graph;
  }

  /**
   * Calculate critical path (longest path) through the workflow
   */
  private calculateCriticalPath(
    graph: Map<string, string[]>,
    nodeTimeMap: Map<string, number>
  ): number {
    const memo = new Map<string, number>();

    const dfs = (nodeId: string): number => {
      if (memo.has(nodeId)) {
        return memo.get(nodeId)!;
      }

      const nodeTime = nodeTimeMap.get(nodeId) || 0;
      const children = graph.get(nodeId) || [];

      if (children.length === 0) {
        memo.set(nodeId, nodeTime);
        return nodeTime;
      }

      const maxChildTime = Math.max(...children.map(child => dfs(child)));
      const totalTime = nodeTime + maxChildTime;
      memo.set(nodeId, totalTime);
      return totalTime;
    };

    // Find all root nodes (nodes with no incoming connections)
    const allNodes = Array.from(graph.keys());
    const childNodes = new Set<string>();
    for (const children of graph.values()) {
      children.forEach(child => childNodes.add(child));
    }
    const rootNodes = allNodes.filter(node => !childNodes.has(node));

    // Calculate critical path from each root
    const criticalPaths = rootNodes.map(root => dfs(root));
    return Math.max(...criticalPaths, 0);
  }

  /**
   * Estimate resource usage for each node
   */
  private estimateResourceUsage(workflow: Workflow): NodeResourceEstimate[] {
    const estimates: NodeResourceEstimate[] = [];

    for (const node of workflow.nodes) {
      const estimate = this.estimateNodeResources(node);
      estimates.push(estimate);
    }

    return estimates;
  }

  /**
   * Estimate resources for a single node
   */
  private estimateNodeResources(node: WorkflowNode): NodeResourceEstimate {
    const baseMemory = this.getBaseMemoryUsage(node.type);
    let estimatedMemory = baseMemory;
    let peakMemory = baseMemory * 1.5;
    let memoryConfidence: 'high' | 'medium' | 'low' = 'medium';

    // Check for large data operations
    if (node.type.includes('Aggregate') || node.type.includes('Merge')) {
      estimatedMemory *= 2;
      peakMemory *= 2;
      memoryConfidence = 'low';
    }

    // Check for batch operations
    if (node.parameters?.batchSize) {
      const batchSize = Number(node.parameters.batchSize);
      estimatedMemory *= Math.max(1, batchSize / 10);
      peakMemory *= Math.max(1, batchSize / 10);
    }

    // CPU intensity
    let cpuIntensity: 'low' | 'medium' | 'high' = 'low';
    if (node.type.includes('Code') || node.type.includes('Function')) {
      cpuIntensity = 'medium';
    }
    if (node.type.includes('Ai') || node.type.includes('Aggregate')) {
      cpuIntensity = 'high';
    }

    // Parallelizability
    const parallelizable = !node.type.includes('Loop') &&
                          !node.type.includes('Split') &&
                          !this.hasStateDependency(node);

    // Network usage
    const isNetworkNode = this.isApiNode(node);
    const bandwidth = isNetworkNode ? 50 : 1; // KB/s
    const requests = isNetworkNode ? 1 : 0;
    const networkConfidence: 'high' | 'medium' | 'low' = isNetworkNode ? 'medium' : 'high';

    return {
      nodeId: node.id,
      nodeName: node.name,
      nodeType: node.type,
      memory: {
        estimated: Math.round(estimatedMemory),
        peak: Math.round(peakMemory),
        confidence: memoryConfidence
      },
      cpu: {
        intensity: cpuIntensity,
        parallelizable
      },
      network: {
        bandwidth,
        requests,
        confidence: networkConfidence
      }
    };
  }

  /**
   * Get base memory usage for a node type
   */
  private getBaseMemoryUsage(nodeType: string): number {
    if (this.memoryUsage[nodeType]) {
      return this.memoryUsage[nodeType];
    }

    // Pattern matching
    if (nodeType.includes('Ai') || nodeType.includes('LangChain')) {
      return 100;
    }
    if (nodeType.includes('File') || nodeType.includes('Binary')) {
      return 50;
    }
    if (nodeType.includes('Database') || nodeType.includes('Sql')) {
      return 20;
    }

    return this.memoryUsage.default;
  }

  /**
   * Check if node has state dependency (cannot be parallelized easily)
   */
  private hasStateDependency(node: WorkflowNode): boolean {
    const statefulPatterns = ['Loop', 'Split', 'Counter', 'State'];
    return statefulPatterns.some(pattern => node.type.includes(pattern));
  }

  /**
   * Aggregate resource usage across all nodes
   */
  private aggregateResourceUsage(
    estimates: NodeResourceEstimate[]
  ): PerformanceEstimation['resources'] {
    const totalMemory = estimates.reduce((sum, est) => sum + est.memory.estimated, 0);
    const peakMemory = Math.max(...estimates.map(est => est.memory.peak));

    const cpuIntensities = estimates.map(est => est.cpu.intensity);
    const highCount = cpuIntensities.filter(i => i === 'high').length;
    const mediumCount = cpuIntensities.filter(i => i === 'medium').length;

    let averageIntensity: 'low' | 'medium' | 'high' = 'low';
    if (highCount > estimates.length / 3) {
      averageIntensity = 'high';
    } else if (mediumCount + highCount > estimates.length / 2) {
      averageIntensity = 'medium';
    }

    const parallelNodes = estimates.filter(est => est.cpu.parallelizable).length;
    const sequentialNodes = estimates.length - parallelNodes;

    const totalBandwidth = estimates.reduce((sum, est) => sum + est.network.bandwidth, 0);
    const totalRequests = estimates.reduce((sum, est) => sum + est.network.requests, 0);
    const externalCalls = estimates.filter(est => est.network.requests > 0).length;

    return {
      memory: {
        total: Math.round(totalMemory),
        peak: Math.round(peakMemory),
        perNode: estimates
      },
      cpu: {
        averageIntensity,
        parallelNodes,
        sequentialNodes
      },
      network: {
        totalBandwidth: Math.round(totalBandwidth),
        totalRequests,
        externalCalls
      }
    };
  }

  /**
   * Generate performance recommendations
   */
  private generateRecommendations(
    workflow: Workflow,
    executionEstimates: NodeExecutionEstimate[],
    resourceEstimates: NodeResourceEstimate[],
    executionTime: PerformanceEstimation['executionTime']
  ): PerformanceRecommendation[] {
    const recommendations: PerformanceRecommendation[] = [];

    // Execution time recommendations
    if (executionTime.critical > 30000) {
      recommendations.push({
        type: 'execution',
        priority: 'critical',
        issue: `Critical path execution time is ${Math.round(executionTime.critical / 1000)}s`,
        recommendation: 'Consider breaking workflow into sub-workflows or using queue-based processing',
        expectedImprovement: 'Can reduce execution time by 50-70% through parallelization',
        difficulty: 'medium'
      });
    }

    // Find slowest nodes
    const slowNodes = executionEstimates
      .filter(est => est.estimatedTime > 5000)
      .sort((a, b) => b.estimatedTime - a.estimatedTime);

    for (const slowNode of slowNodes.slice(0, 3)) {
      recommendations.push({
        type: 'execution',
        priority: 'high',
        nodeId: slowNode.nodeId,
        nodeName: slowNode.nodeName,
        issue: `Node ${slowNode.nodeName} takes ~${Math.round(slowNode.estimatedTime / 1000)}s`,
        recommendation: this.getSlowNodeRecommendation(slowNode),
        expectedImprovement: '30-50% faster execution',
        difficulty: 'easy'
      });
    }

    // Memory recommendations
    const highMemoryNodes = resourceEstimates.filter(est => est.memory.peak > 100);
    if (highMemoryNodes.length > 0) {
      for (const node of highMemoryNodes) {
        recommendations.push({
          type: 'memory',
          priority: 'medium',
          nodeId: node.nodeId,
          nodeName: node.nodeName,
          issue: `Node ${node.nodeName} uses ${node.memory.peak}MB peak memory`,
          recommendation: 'Process data in smaller batches or use streaming where possible',
          expectedImprovement: 'Reduce memory usage by 60-80%',
          difficulty: 'medium'
        });
      }
    }

    // Network recommendations
    const apiNodes = executionEstimates.filter(est => this.isApiNode({ type: est.nodeType } as WorkflowNode));
    if (apiNodes.length > 10) {
      recommendations.push({
        type: 'network',
        priority: 'high',
        issue: `Workflow makes ${apiNodes.length} external API calls`,
        recommendation: 'Batch API requests where possible or implement caching for repeated calls',
        expectedImprovement: 'Reduce API calls by 40-60%',
        difficulty: 'medium'
      });
    }

    // Parallelization opportunities
    const parallelizableNodes = resourceEstimates.filter(est => est.cpu.parallelizable).length;
    const sequentialNodes = resourceEstimates.length - parallelizableNodes;

    if (sequentialNodes > parallelizableNodes && sequentialNodes > 5) {
      recommendations.push({
        type: 'architecture',
        priority: 'medium',
        issue: `${sequentialNodes} nodes cannot be parallelized effectively`,
        recommendation: 'Review workflow structure to enable more parallel processing',
        expectedImprovement: 'Potential 2-3x speedup with better parallelization',
        difficulty: 'hard'
      });
    }

    // Loop optimization
    const loopNodes = workflow.nodes.filter((node: WorkflowNode) =>
      node.type.includes('Loop') || node.type.includes('Split')
    );
    if (loopNodes.length > 2) {
      recommendations.push({
        type: 'execution',
        priority: 'high',
        issue: `Workflow has ${loopNodes.length} loop/iteration nodes`,
        recommendation: 'Consider vectorized operations or batch processing instead of loops',
        expectedImprovement: '5-10x faster for large datasets',
        difficulty: 'medium'
      });
    }

    return recommendations;
  }

  /**
   * Get recommendation for a slow node
   */
  private getSlowNodeRecommendation(estimate: NodeExecutionEstimate): string {
    if (this.isAiNode({ type: estimate.nodeType } as WorkflowNode)) {
      return 'Use faster AI models, reduce token limits, or implement response caching';
    }
    if (this.isApiNode({ type: estimate.nodeType } as WorkflowNode)) {
      return 'Implement response caching, reduce timeout values, or batch API calls';
    }
    if (estimate.nodeType.includes('Database')) {
      return 'Optimize queries, add database indexes, or implement query result caching';
    }
    if (estimate.nodeType.includes('Loop')) {
      return 'Process items in batches or use vectorized operations';
    }
    return 'Review node configuration and consider alternative approaches';
  }

  /**
   * Generate performance summary
   */
  private generateSummary(
    executionTime: PerformanceEstimation['executionTime'],
    resources: PerformanceEstimation['resources'],
    recommendations: PerformanceRecommendation[]
  ): PerformanceEstimation['summary'] {
    // Determine overall performance
    let overallPerformance: 'excellent' | 'good' | 'fair' | 'poor' = 'excellent';
    if (executionTime.critical > 60000) {
      overallPerformance = 'poor';
    } else if (executionTime.critical > 30000) {
      overallPerformance = 'fair';
    } else if (executionTime.critical > 10000) {
      overallPerformance = 'good';
    }

    // Identify bottlenecks
    const bottlenecks: string[] = [];
    if (executionTime.critical > 30000) {
      bottlenecks.push(`Long critical path: ${Math.round(executionTime.critical / 1000)}s`);
    }
    if (resources.memory.peak > 500) {
      bottlenecks.push(`High memory usage: ${resources.memory.peak}MB peak`);
    }
    if (resources.cpu.averageIntensity === 'high') {
      bottlenecks.push('High CPU intensity workload');
    }
    if (resources.network.totalRequests > 20) {
      bottlenecks.push(`Many external calls: ${resources.network.totalRequests} API requests`);
    }

    // Identify quick wins
    const quickWins: string[] = [];
    const easyRecommendations = recommendations.filter(r => r.difficulty === 'easy');
    for (const rec of easyRecommendations.slice(0, 3)) {
      quickWins.push(rec.recommendation);
    }

    return {
      overallPerformance,
      bottlenecks: bottlenecks.length > 0 ? bottlenecks : ['No significant bottlenecks detected'],
      quickWins: quickWins.length > 0 ? quickWins : ['Workflow is well-optimized']
    };
  }

  /**
   * Check if node is an API/HTTP node
   */
  private isApiNode(node: WorkflowNode): boolean {
    return node.type.includes('Http') ||
           node.type.includes('Api') ||
           node.type.includes('Request');
  }

  /**
   * Check if node is an AI node
   */
  private isAiNode(node: WorkflowNode): boolean {
    return node.type.includes('Ai') ||
           node.type.includes('OpenAi') ||
           node.type.includes('LangChain') ||
           node.type.includes('Anthropic');
  }
}
