import { AIWorkflowAnalyzer } from '../../../services/ai-workflow-analyzer';
import { NodeRepository } from '../../../database/node-repository';
import { ToolDefinition } from '../types';

export const analyzeAIWorkflowTool: ToolDefinition = {
  name: 'analyze_ai_workflow',
  description: `Analyze a workflow to detect AI agent patterns, issues, and provide recommendations.

This tool is specialized for workflows that use AI nodes (LangChain, OpenAI, Anthropic, etc.) and can:
- Detect AI agent patterns (RAG, agent with tools, conversational agents, document processing)
- Identify potential issues with AI node configurations
- Provide actionable recommendations for improvement
- Calculate workflow complexity based on AI operations

Use this tool when:
- Building or reviewing workflows with AI/LLM nodes
- Implementing AI agent patterns
- Optimizing AI workflow performance
- Validating AI node connections and configurations

The analyzer recognizes these AI node types:
- ai_agent: LangChain agents and AI agents
- ai_chain: Sequential AI chains
- ai_memory: Conversation memory buffers
- ai_vector_store: Vector databases (Pinecone, Weaviate, etc.)
- ai_retrieval: Document retrieval systems
- ai_document_loader: Document loading nodes
- ai_text_splitter: Text chunking nodes
- ai_output_parser: Response parsers
- ai_tool: AI-callable tools
- ai_service_*: OpenAI, Anthropic, HuggingFace, Cohere services`,

  inputSchema: {
    type: 'object',
    properties: {
      workflow: {
        type: 'object',
        description: 'Complete workflow object to analyze (must include nodes and connections)',
        properties: {
          nodes: {
            type: 'array',
            description: 'Array of workflow nodes'
          },
          connections: {
            type: 'object',
            description: 'Node connections object'
          }
        },
        required: ['nodes']
      }
    },
    required: ['workflow']
  },

  handler: async (args: any, context: any) => {
    const { workflow } = args;

    if (!workflow || !workflow.nodes) {
      return {
        error: 'Invalid workflow: must include nodes array'
      };
    }

    try {
      // Get node repository from context
      const nodeRepository = new NodeRepository(context.db);
      const analyzer = new AIWorkflowAnalyzer(nodeRepository);

      // Analyze workflow
      const analysis = analyzer.analyzeWorkflow(workflow);

      // Format response
      const response: any = {
        hasAINodes: analysis.hasAINodes,
        summary: {
          aiNodeCount: analysis.aiNodes.length,
          patternsDetected: analysis.patterns.length,
          issuesFound: analysis.issues.length,
          recommendations: analysis.recommendations.length,
          complexity: analysis.complexity.level
        }
      };

      // Add AI nodes if present
      if (analysis.aiNodes.length > 0) {
        response.aiNodes = analysis.aiNodes.map(node => ({
          id: node.id,
          name: node.name,
          type: node.type,
          aiNodeType: node.aiNodeType,
          category: node.isAIAgent ? 'AI Agent' : 'AI Tool'
        }));
      }

      // Add detected patterns
      if (analysis.patterns.length > 0) {
        response.patterns = analysis.patterns.map(pattern => ({
          type: pattern.type,
          name: pattern.name,
          confidence: pattern.confidence,
          description: pattern.description,
          affectedNodeIds: pattern.nodes
        }));
      }

      // Add issues categorized by severity
      if (analysis.issues.length > 0) {
        response.issues = {
          errors: analysis.issues.filter(i => i.severity === 'error'),
          warnings: analysis.issues.filter(i => i.severity === 'warning'),
          suggestions: analysis.issues.filter(i => i.severity === 'suggestion'),
          info: analysis.issues.filter(i => i.severity === 'info')
        };
      }

      // Add recommendations prioritized
      if (analysis.recommendations.length > 0) {
        response.recommendations = {
          high: analysis.recommendations.filter(r => r.priority === 'high'),
          medium: analysis.recommendations.filter(r => r.priority === 'medium'),
          low: analysis.recommendations.filter(r => r.priority === 'low')
        };
      }

      // Add complexity analysis
      response.complexity = {
        score: analysis.complexity.score,
        level: analysis.complexity.level,
        breakdown: {
          totalNodes: analysis.complexity.factors.totalNodes,
          aiNodes: analysis.complexity.factors.aiNodeCount,
          patterns: analysis.complexity.factors.patternCount
        }
      };

      return response;

    } catch (error: any) {
      return {
        error: `Failed to analyze workflow: ${error.message}`,
        details: error.stack
      };
    }
  }
};

export const listAINodesTool: ToolDefinition = {
  name: 'list_ai_nodes',
  description: `List all available AI agent and AI-related nodes in the n8n instance.

Returns nodes categorized by their AI node type:
- ai_agent: LangChain agents
- ai_chain: AI chains
- ai_memory: Memory/buffer nodes
- ai_vector_store: Vector databases
- ai_retrieval: Retrieval systems
- ai_document_loader: Document loaders
- ai_text_splitter: Text splitters
- ai_output_parser: Output parsers
- ai_tool: AI-callable tools
- ai_service_*: AI service providers (OpenAI, Anthropic, etc.)

Use this tool to:
- Discover available AI nodes for workflow building
- Find specific AI node types needed for patterns
- Check which AI services are available`,

  inputSchema: {
    type: 'object',
    properties: {
      filterByType: {
        type: 'string',
        description: 'Optional: Filter by specific AI node type (e.g., "ai_agent", "ai_service_openai")',
        default: null
      }
    }
  },

  handler: async (args: any, context: any) => {
    const { filterByType } = args;

    try {
      const nodeRepository = new NodeRepository(context.db);

      let nodes;
      if (filterByType) {
        nodes = nodeRepository.getAINodesByType(filterByType);
      } else {
        nodes = nodeRepository.getAIAgentNodes();
      }

      // Group by AI node type
      const grouped: Record<string, any[]> = {};
      for (const node of nodes) {
        const type = node.aiNodeType || 'uncategorized';
        if (!grouped[type]) {
          grouped[type] = [];
        }
        grouped[type].push({
          nodeType: node.nodeType,
          displayName: node.displayName,
          description: node.description,
          package: node.package
        });
      }

      return {
        totalNodes: nodes.length,
        categories: Object.keys(grouped).length,
        nodes: grouped,
        availableTypes: Object.keys(grouped).sort()
      };

    } catch (error: any) {
      return {
        error: `Failed to list AI nodes: ${error.message}`,
        details: error.stack
      };
    }
  }
};
