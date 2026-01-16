import { NodeRepository } from '../database/node-repository';

/**
 * Analyzes workflows to detect AI agent patterns and provide recommendations
 */
export class AIWorkflowAnalyzer {
  constructor(private nodeRepository: NodeRepository) {}

  /**
   * Analyze a workflow for AI agent patterns
   */
  analyzeWorkflow(workflow: any): AIWorkflowAnalysis {
    const nodes = workflow.nodes || [];
    const connections = workflow.connections || {};

    const aiNodes = this.detectAINodes(nodes);
    const patterns = this.detectAIPatterns(nodes, connections);
    const issues = this.validateAIWorkflow(nodes, connections, aiNodes);
    const recommendations = this.generateRecommendations(nodes, aiNodes, patterns, issues);

    return {
      hasAINodes: aiNodes.length > 0,
      aiNodes,
      patterns,
      issues,
      recommendations,
      complexity: this.calculateComplexity(nodes, aiNodes, patterns)
    };
  }

  /**
   * Detect AI agent nodes in workflow
   */
  private detectAINodes(nodes: any[]): AINodeInfo[] {
    const aiNodes: AINodeInfo[] = [];

    for (const node of nodes) {
      const nodeType = node.type;
      const nodeInfo = this.nodeRepository.getNode(nodeType);

      if (nodeInfo?.isAIAgent || nodeInfo?.isAITool) {
        aiNodes.push({
          id: node.id,
          name: node.name,
          type: nodeType,
          aiNodeType: nodeInfo.aiNodeType,
          isAIAgent: nodeInfo.isAIAgent,
          isAITool: nodeInfo.isAITool,
          position: node.position
        });
      }
    }

    return aiNodes;
  }

  /**
   * Detect common AI agent patterns in workflow
   */
  private detectAIPatterns(nodes: any[], connections: any): AIPattern[] {
    const patterns: AIPattern[] = [];

    // Pattern 1: RAG (Retrieval Augmented Generation)
    const hasVectorStore = nodes.some(n => this.isNodeType(n, 'ai_vector_store'));
    const hasRetrieval = nodes.some(n => this.isNodeType(n, 'ai_retrieval'));
    const hasLLM = nodes.some(n => this.isNodeType(n, ['ai_agent', 'ai_chain', 'ai_service_']));

    if ((hasVectorStore || hasRetrieval) && hasLLM) {
      patterns.push({
        type: 'rag',
        name: 'Retrieval Augmented Generation',
        confidence: (hasVectorStore && hasRetrieval && hasLLM) ? 'high' : 'medium',
        description: 'Workflow uses vector stores and retrieval to augment LLM responses',
        nodes: nodes.filter(n =>
          this.isNodeType(n, ['ai_vector_store', 'ai_retrieval', 'ai_agent', 'ai_chain'])
        ).map(n => n.id)
      });
    }

    // Pattern 2: Agent with Tools
    const hasAgent = nodes.some(n => this.isNodeType(n, 'ai_agent'));
    const hasTools = nodes.some(n => this.isNodeType(n, 'ai_tool'));

    if (hasAgent && hasTools) {
      patterns.push({
        type: 'agent_with_tools',
        name: 'AI Agent with Tools',
        confidence: 'high',
        description: 'Agent can call tools to perform actions',
        nodes: nodes.filter(n =>
          this.isNodeType(n, ['ai_agent', 'ai_tool'])
        ).map(n => n.id)
      });
    }

    // Pattern 3: Multi-step Chain
    const hasChain = nodes.some(n => this.isNodeType(n, 'ai_chain'));
    const chainNodes = nodes.filter(n => this.isNodeType(n, 'ai_chain'));

    if (chainNodes.length >= 2) {
      patterns.push({
        type: 'multi_step_chain',
        name: 'Multi-step AI Chain',
        confidence: 'high',
        description: 'Multiple AI chains orchestrated together',
        nodes: chainNodes.map(n => n.id)
      });
    }

    // Pattern 4: Conversational Agent with Memory
    const hasMemory = nodes.some(n => this.isNodeType(n, 'ai_memory'));

    if (hasAgent && hasMemory) {
      patterns.push({
        type: 'conversational_agent',
        name: 'Conversational Agent',
        confidence: 'high',
        description: 'Agent maintains conversation history with memory',
        nodes: nodes.filter(n =>
          this.isNodeType(n, ['ai_agent', 'ai_memory'])
        ).map(n => n.id)
      });
    }

    // Pattern 5: Document Processing Pipeline
    const hasLoader = nodes.some(n => this.isNodeType(n, 'ai_document_loader'));
    const hasSplitter = nodes.some(n => this.isNodeType(n, 'ai_text_splitter'));

    if (hasLoader && (hasSplitter || hasVectorStore)) {
      patterns.push({
        type: 'document_processing',
        name: 'Document Processing Pipeline',
        confidence: hasSplitter && hasVectorStore ? 'high' : 'medium',
        description: 'Pipeline for loading, splitting, and processing documents',
        nodes: nodes.filter(n =>
          this.isNodeType(n, ['ai_document_loader', 'ai_text_splitter', 'ai_vector_store'])
        ).map(n => n.id)
      });
    }

    return patterns;
  }

  /**
   * Validate AI workflow for common issues
   */
  private validateAIWorkflow(nodes: any[], connections: any, aiNodes: AINodeInfo[]): AIWorkflowIssue[] {
    const issues: AIWorkflowIssue[] = [];

    // Check for agent without output parser
    const agents = aiNodes.filter(n => n.aiNodeType === 'ai_agent');
    const hasParser = nodes.some(n => this.isNodeType(n, 'ai_output_parser'));

    if (agents.length > 0 && !hasParser) {
      issues.push({
        severity: 'suggestion',
        type: 'missing_output_parser',
        message: 'Consider adding an output parser to structure AI agent responses',
        affectedNodes: agents.map(a => a.id)
      });
    }

    // Check for vector store without retrieval configuration
    const vectorStores = aiNodes.filter(n => n.aiNodeType === 'ai_vector_store');

    for (const vectorStore of vectorStores) {
      const connectedNodes = this.getConnectedNodes(vectorStore.id, connections);
      const hasRetrievalConnection = connectedNodes.some(nodeId => {
        const node = nodes.find(n => n.id === nodeId);
        return node && this.isNodeType(node, 'ai_retrieval');
      });

      if (!hasRetrievalConnection) {
        issues.push({
          severity: 'warning',
          type: 'disconnected_vector_store',
          message: `Vector store "${vectorStore.name}" should be connected to a retrieval node`,
          affectedNodes: [vectorStore.id]
        });
      }
    }

    // Check for memory in non-conversational workflows
    const memoryNodes = aiNodes.filter(n => n.aiNodeType === 'ai_memory');
    const conversationalAgents = aiNodes.filter(n =>
      n.aiNodeType === 'ai_agent' && n.name?.toLowerCase().includes('chat')
    );

    if (memoryNodes.length > 0 && conversationalAgents.length === 0) {
      issues.push({
        severity: 'suggestion',
        type: 'unused_memory',
        message: 'Memory nodes are typically used with conversational agents',
        affectedNodes: memoryNodes.map(m => m.id)
      });
    }

    // Check for document loader without text splitter
    const loaders = aiNodes.filter(n => n.aiNodeType === 'ai_document_loader');
    const splitters = aiNodes.filter(n => n.aiNodeType === 'ai_text_splitter');

    if (loaders.length > 0 && splitters.length === 0) {
      issues.push({
        severity: 'suggestion',
        type: 'missing_text_splitter',
        message: 'Document loaders should typically be followed by text splitters for better chunking',
        affectedNodes: loaders.map(l => l.id)
      });
    }

    // Check for multiple AI service providers (cost consideration)
    const serviceTypes = new Set(
      aiNodes
        .filter(n => n.aiNodeType?.startsWith('ai_service_'))
        .map(n => n.aiNodeType)
    );

    if (serviceTypes.size > 1) {
      issues.push({
        severity: 'info',
        type: 'multiple_ai_services',
        message: 'Workflow uses multiple AI service providers, which may impact cost and consistency',
        affectedNodes: aiNodes.filter(n => n.aiNodeType?.startsWith('ai_service_')).map(n => n.id)
      });
    }

    return issues;
  }

  /**
   * Generate recommendations for AI workflow improvements
   */
  private generateRecommendations(
    nodes: any[],
    aiNodes: AINodeInfo[],
    patterns: AIPattern[],
    issues: AIWorkflowIssue[]
  ): AIRecommendation[] {
    const recommendations: AIRecommendation[] = [];

    // Recommend error handling for AI nodes
    const aiNodesWithoutErrorHandling = aiNodes.filter(aiNode => {
      const node = nodes.find(n => n.id === aiNode.id);
      return !node?.onError;
    });

    if (aiNodesWithoutErrorHandling.length > 0) {
      recommendations.push({
        priority: 'high',
        category: 'reliability',
        title: 'Add error handling to AI nodes',
        description: 'AI operations can fail due to rate limits, API errors, or invalid responses. Configure error handling.',
        implementation: 'Set onError to "continueRegularOutput" or "continueErrorOutput" and configure retry logic',
        affectedNodes: aiNodesWithoutErrorHandling.map(n => n.id)
      });
    }

    // Recommend adding caching for expensive AI operations
    if (aiNodes.length > 2) {
      recommendations.push({
        priority: 'medium',
        category: 'performance',
        title: 'Consider caching AI responses',
        description: 'Multiple AI operations can be expensive. Cache responses for repeated queries.',
        implementation: 'Use a database or cache node before AI operations to store and retrieve previous responses',
        affectedNodes: []
      });
    }

    // Recommend prompt templates for consistency
    const hasAgent = aiNodes.some(n => n.aiNodeType === 'ai_agent');
    const hasPromptTemplate = nodes.some(n => n.type?.toLowerCase().includes('prompt'));

    if (hasAgent && !hasPromptTemplate) {
      recommendations.push({
        priority: 'medium',
        category: 'maintainability',
        title: 'Use prompt templates for consistency',
        description: 'Structured prompts improve AI response quality and make workflows easier to maintain',
        implementation: 'Add prompt template nodes or use template literals in agent configuration',
        affectedNodes: aiNodes.filter(n => n.aiNodeType === 'ai_agent').map(n => n.id)
      });
    }

    // Recommend monitoring for AI workflows
    recommendations.push({
      priority: 'low',
      category: 'observability',
      title: 'Add monitoring and logging',
      description: 'Track AI operation costs, latency, and errors for optimization',
      implementation: 'Add logging nodes after AI operations to track tokens used, response times, and costs',
      affectedNodes: []
    });

    return recommendations;
  }

  /**
   * Calculate workflow complexity score
   */
  private calculateComplexity(nodes: any[], aiNodes: AINodeInfo[], patterns: AIPattern[]): WorkflowComplexity {
    const totalNodes = nodes.length;
    const aiNodeCount = aiNodes.length;
    const patternCount = patterns.length;

    // Calculate base complexity score
    let score = 0;

    // Node count factor
    score += Math.min(totalNodes * 0.5, 20);

    // AI node factor (weighted higher)
    score += aiNodeCount * 3;

    // Pattern factor
    score += patternCount * 5;

    // Determine complexity level
    let level: 'simple' | 'moderate' | 'complex' | 'advanced';
    if (score < 15) level = 'simple';
    else if (score < 35) level = 'moderate';
    else if (score < 60) level = 'complex';
    else level = 'advanced';

    return {
      score: Math.round(score),
      level,
      factors: {
        totalNodes,
        aiNodeCount,
        patternCount
      }
    };
  }

  /**
   * Check if node matches AI node type(s)
   */
  private isNodeType(node: any, types: string | string[]): boolean {
    const nodeInfo = this.nodeRepository.getNode(node.type);
    if (!nodeInfo?.aiNodeType) return false;

    const typeArray = Array.isArray(types) ? types : [types];
    return typeArray.some(type => {
      if (type.endsWith('_')) {
        // Prefix match (e.g., 'ai_service_' matches 'ai_service_openai')
        return nodeInfo.aiNodeType?.startsWith(type);
      }
      return nodeInfo.aiNodeType === type;
    });
  }

  /**
   * Get nodes connected to a specific node
   */
  private getConnectedNodes(nodeId: string, connections: any): string[] {
    const connectedNodes: string[] = [];

    for (const [sourceNode, outputs] of Object.entries(connections)) {
      if (sourceNode === nodeId) {
        // This node's outputs
        const mainOutputs = (outputs as any).main || [];
        for (const outputConnections of mainOutputs) {
          if (Array.isArray(outputConnections)) {
            connectedNodes.push(...outputConnections.map((c: any) => c.node));
          }
        }
      } else {
        // Check if any outputs connect to this node
        const mainOutputs = (outputs as any).main || [];
        for (const outputConnections of mainOutputs) {
          if (Array.isArray(outputConnections)) {
            const hasConnection = outputConnections.some((c: any) => c.node === nodeId);
            if (hasConnection) {
              connectedNodes.push(sourceNode);
            }
          }
        }
      }
    }

    return connectedNodes;
  }
}

// Types

export interface AIWorkflowAnalysis {
  hasAINodes: boolean;
  aiNodes: AINodeInfo[];
  patterns: AIPattern[];
  issues: AIWorkflowIssue[];
  recommendations: AIRecommendation[];
  complexity: WorkflowComplexity;
}

export interface AINodeInfo {
  id: string;
  name: string;
  type: string;
  aiNodeType: string | null;
  isAIAgent: boolean;
  isAITool: boolean;
  position?: [number, number];
}

export interface AIPattern {
  type: 'rag' | 'agent_with_tools' | 'multi_step_chain' | 'conversational_agent' | 'document_processing';
  name: string;
  confidence: 'low' | 'medium' | 'high';
  description: string;
  nodes: string[];
}

export interface AIWorkflowIssue {
  severity: 'error' | 'warning' | 'suggestion' | 'info';
  type: string;
  message: string;
  affectedNodes: string[];
}

export interface AIRecommendation {
  priority: 'low' | 'medium' | 'high';
  category: 'performance' | 'reliability' | 'maintainability' | 'observability' | 'cost';
  title: string;
  description: string;
  implementation: string;
  affectedNodes: string[];
}

export interface WorkflowComplexity {
  score: number;
  level: 'simple' | 'moderate' | 'complex' | 'advanced';
  factors: {
    totalNodes: number;
    aiNodeCount: number;
    patternCount: number;
  };
}
