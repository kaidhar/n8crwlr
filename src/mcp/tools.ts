import { ToolDefinition } from '../types';

/**
 * n8n Documentation MCP Tools - FINAL OPTIMIZED VERSION
 * 
 * Incorporates all lessons learned from real workflow building.
 * Designed to help AI agents avoid common pitfalls and build workflows efficiently.
 */
export const n8nDocumentationToolsFinal: ToolDefinition[] = [
  {
    name: 'tools_documentation',
    description: `Get usage documentation for MCP tools when user needs help understanding how to use n8n-mcp server tools. Use when user asks "how do I use this tool", "what does this tool do", or needs detailed documentation. Call without parameters for quick start guide. Use topic parameter for specific tool docs (e.g., "n8n_create_workflow"). Set depth='full' for comprehensive documentation with examples and best practices. Essential for learning tool capabilities and proper usage patterns.`,
    inputSchema: {
      type: 'object',
      properties: {
        topic: {
          type: 'string',
          description: 'Tool name (e.g., "search_nodes") or "overview" for general guide. Leave empty for quick reference.',
        },
        depth: {
          type: 'string',
          enum: ['essentials', 'full'],
          description: 'Level of detail. "essentials" (default) for quick reference, "full" for comprehensive docs.',
          default: 'essentials',
        },
      },
    },
  },
  {
    name: 'list_nodes',
    description: `Browse available n8n nodes when user wants to explore automation capabilities, find node types, or discover what's available. Use when user asks "what nodes exist", "show me triggers", "list AI nodes", or needs to explore available integrations. Filter by package (n8n-nodes-base for core nodes, @n8n/n8n-nodes-langchain for AI), category (trigger/transform/output/input), or AI capabilities. Returns node listings for discovery and exploration.`,
    inputSchema: {
      type: 'object',
      properties: {
        package: {
          type: 'string',
          description: '"n8n-nodes-base" (core) or "@n8n/n8n-nodes-langchain" (AI)',
        },
        category: {
          type: 'string',
          description: 'trigger|transform|output|input|AI',
        },
        developmentStyle: {
          type: 'string',
          enum: ['declarative', 'programmatic'],
          description: 'Usually "programmatic"',
        },
        isAITool: {
          type: 'boolean',
          description: 'Filter AI-capable nodes',
        },
        limit: {
          type: 'number',
          description: 'Max results (default 50, use 200+ for all)',
          default: 50,
        },
      },
    },
  },
  {
    name: 'get_node_info',
    description: `Get complete node documentation when user needs comprehensive details including all properties, operations, credentials, and version info. Use when user asks for full documentation, complete property list, or detailed node specifications. For faster responses with essential info only, use get_node_essentials instead. Returns full node schema, properties, operations, credentials, and version information.`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'Full type: "nodes-base.{name}" or "nodes-langchain.{name}". Examples: nodes-base.httpRequest, nodes-base.webhook, nodes-base.slack',
        },
      },
      required: ['nodeType'],
    },
  },
  {
    name: 'search_nodes',
    description: `Find n8n nodes for building automations. Use when user mentions services (Google Sheets, Slack, OpenAI, databases, APIs) or describes functionality (webhooks, HTTP requests, data transformation, triggers, conditions, notifications). Search for node types that match the user's automation requirements. Essential first step before creating workflows to discover available nodes.`,
    inputSchema: {
      type: 'object',
      properties: {
        query: {
          type: 'string',
          description: 'Search terms. Use quotes for exact phrase.',
        },
        limit: {
          type: 'number',
          description: 'Max results (default 20)',
          default: 20,
        },
        mode: {
          type: 'string',
          enum: ['OR', 'AND', 'FUZZY'],
          description: 'OR=any word, AND=all words, FUZZY=typo-tolerant',
          default: 'OR',
        },
      },
      required: ['query'],
    },
  },
  {
    name: 'list_ai_tools',
    description: `Browse nodes that work as AI Agent tools when building AI-powered automations. Use when user asks about AI capabilities, wants to build AI workflows, or needs tools for AI Agents. Returns 263 AI-optimized nodes. Note: ANY n8n node can be connected to AI Agent's tools input - not just nodes marked as AI tools. Community nodes require N8N_COMMUNITY_PACKAGES_ALLOW_TOOL_USAGE=true environment variable.`,
    inputSchema: {
      type: 'object',
      properties: {},
    },
  },
  {
    name: 'get_node_documentation',
    description: `Get human-readable documentation with examples, authentication guides, and usage patterns when user needs practical guidance on using a node. Use when user asks "how do I use this node", "show me examples", or needs setup instructions. Better than raw schema for understanding node usage. Covers 87% of nodes with enhanced documentation including common patterns, authentication setup, and real-world examples.`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'Full type with prefix: "nodes-base.slack"',
        },
      },
      required: ['nodeType'],
    },
  },
  {
    name: 'get_database_statistics',
    description: `Get MCP server statistics and verify it's working correctly when troubleshooting or checking server health. Use when user asks about available nodes count, AI capabilities, documentation coverage, or wants to verify MCP server is functioning. Returns database statistics including total nodes (525+), AI-capable nodes (263+), trigger nodes (104+), and documentation coverage (87%). Quick health check for MCP server status.`,
    inputSchema: {
      type: 'object',
      properties: {},
    },
  },
  {
    name: 'get_node_essentials',
    description: `Get essential node configuration info when building workflows. Use after search_nodes to get the minimal required parameters, common operations, and configuration essentials for a node. Essential for workflow creation - provides only what's needed to configure nodes correctly without overwhelming detail. Use this instead of get_node_info for faster, focused responses during workflow building. Returns essential properties, operations, working examples, and common configurations.`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'Full type: "nodes-base.httpRequest"',
        },
      },
      required: ['nodeType'],
    },
  },
  {
    name: 'normalize_automation_request',
    description: `Convert natural language automation request into structured workflow spec. Returns trigger, actions, conditions with confidence. 80%+ handled without LLM. Example: "Send Slack when webhook received"`,
    inputSchema: {
      type: 'object',
      properties: {
        request: {
          type: 'string',
          description: 'Natural language automation description (e.g., "Send Slack message when webhook is received")',
        },
      },
      required: ['request'],
    },
  },
  {
    name: 'search_node_properties',
    description: `Find specific properties in a node (auth, headers, body, etc). Returns paths and descriptions.`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'Full type with prefix',
        },
        query: {
          type: 'string',
          description: 'Property to find: "auth", "header", "body", "json"',
        },
        maxResults: {
          type: 'number',
          description: 'Max results (default 20)',
          default: 20,
        },
      },
      required: ['nodeType', 'query'],
    },
  },
  {
    name: 'get_node_for_task',
    description: `Get ready-to-use pre-configured node for common tasks when user needs quick start with standard operations. Use when user describes common tasks like "make API request", "receive webhook", "query database", "send Slack message". Saves time by providing nodes with sensible defaults and proper configuration. Use list_tasks to see all available task templates. Returns fully configured node ready to use in workflow.`,
    inputSchema: {
      type: 'object',
      properties: {
        task: {
          type: 'string',
          description: 'Task name. See list_tasks for options.',
        },
      },
      required: ['task'],
    },
  },
  {
    name: 'list_tasks',
    description: `List task templates by category: HTTP/API, Webhooks, Database, AI, Data Processing, Communication.`,
    inputSchema: {
      type: 'object',
      properties: {
        category: {
          type: 'string',
          description: 'Filter by category (optional)',
        },
      },
    },
  },
  {
    name: 'validate_node_operation',
    description: `Validate individual node configuration when building workflows or troubleshooting node issues. Use to check if a node's parameters are correct, verify operation/resource combinations, or diagnose configuration problems. Returns detailed validation results with errors, warnings, suggestions, and fixes. Choose validation profile based on context: 'ai-friendly' (default, permissive), 'runtime' (deployment readiness), 'strict' (comprehensive checks).`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'Node type as string. Example: "nodes-base.slack"',
        },
        config: {
          type: 'object',
          description: 'Configuration as object. For simple nodes use {}. For complex nodes include fields like {resource:"channel",operation:"create"}',
        },
        profile: {
          type: 'string',
          enum: ['strict', 'runtime', 'ai-friendly', 'minimal'],
          description: 'Profile string: "minimal", "runtime", "ai-friendly", or "strict". Default is "ai-friendly"',
          default: 'ai-friendly',
        },
      },
      required: ['nodeType', 'config'],
      additionalProperties: false,
    },
    outputSchema: {
      type: 'object',
      properties: {
        nodeType: { type: 'string' },
        workflowNodeType: { type: 'string' },
        displayName: { type: 'string' },
        valid: { type: 'boolean' },
        errors: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              type: { type: 'string' },
              property: { type: 'string' },
              message: { type: 'string' },
              fix: { type: 'string' }
            }
          }
        },
        warnings: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              type: { type: 'string' },
              property: { type: 'string' },
              message: { type: 'string' },
              suggestion: { type: 'string' }
            }
          }
        },
        suggestions: { type: 'array', items: { type: 'string' } },
        summary: {
          type: 'object',
          properties: {
            hasErrors: { type: 'boolean' },
            errorCount: { type: 'number' },
            warningCount: { type: 'number' },
            suggestionCount: { type: 'number' }
          }
        }
      },
      required: ['nodeType', 'displayName', 'valid', 'errors', 'warnings', 'suggestions', 'summary']
    },
  },
  {
    name: 'validate_node_minimal',
    description: `Check n8n node required fields. Pass nodeType as string and config as empty object {}. Example: nodeType="nodes-base.webhook", config={}`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'Node type as string. Example: "nodes-base.slack"',
        },
        config: {
          type: 'object',
          description: 'Configuration object. Always pass {} for empty config',
        },
      },
      required: ['nodeType', 'config'],
      additionalProperties: false,
    },
    outputSchema: {
      type: 'object',
      properties: {
        nodeType: { type: 'string' },
        displayName: { type: 'string' },
        valid: { type: 'boolean' },
        missingRequiredFields: {
          type: 'array',
          items: { type: 'string' }
        }
      },
      required: ['nodeType', 'displayName', 'valid', 'missingRequiredFields']
    },
  },
  {
    name: 'get_property_dependencies',
    description: `Shows property dependencies and visibility rules. Example: sendBody=true reveals body fields. Test visibility with optional config.`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'The node type to analyze (e.g., "nodes-base.httpRequest")',
        },
        config: {
          type: 'object',
          description: 'Optional partial configuration to check visibility impact',
        },
      },
      required: ['nodeType'],
    },
  },
  {
    name: 'get_node_as_tool_info',
    description: `How to use ANY node as AI tool. Shows requirements, use cases, examples. Works for all nodes, not just AI-marked ones.`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeType: {
          type: 'string',
          description: 'Full node type WITH prefix: "nodes-base.slack", "nodes-base.googleSheets", etc.',
        },
      },
      required: ['nodeType'],
    },
  },
  {
    name: 'list_templates',
    description: `List all templates with minimal data (id, name, description, views, node count). Optionally include AI-generated metadata for smart filtering.`,
    inputSchema: {
      type: 'object',
      properties: {
        limit: {
          type: 'number',
          description: 'Number of results (1-100). Default 10.',
          default: 10,
          minimum: 1,
          maximum: 100,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
        sortBy: {
          type: 'string',
          enum: ['views', 'created_at', 'name'],
          description: 'Sort field. Default: views (popularity).',
          default: 'views',
        },
        includeMetadata: {
          type: 'boolean',
          description: 'Include AI-generated metadata (categories, complexity, setup time, etc.). Default false.',
          default: false,
        },
      },
    },
  },
  {
    name: 'list_node_templates',
    description: `Find templates using specific nodes. Returns paginated results. Use FULL types: "n8n-nodes-base.httpRequest".`,
    inputSchema: {
      type: 'object',
      properties: {
        nodeTypes: {
          type: 'array',
          items: { type: 'string' },
          description: 'Array of node types to search for (e.g., ["n8n-nodes-base.httpRequest", "n8n-nodes-base.openAi"])',
        },
        limit: {
          type: 'number',
          description: 'Maximum number of templates to return. Default 10.',
          default: 10,
          minimum: 1,
          maximum: 100,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      required: ['nodeTypes'],
    },
  },
  {
    name: 'get_template',
    description: `Get template by ID. Use mode to control response size: nodes_only (minimal), structure (nodes+connections), full (complete workflow).`,
    inputSchema: {
      type: 'object',
      properties: {
        templateId: {
          type: 'number',
          description: 'The template ID to retrieve',
        },
        mode: {
          type: 'string',
          enum: ['nodes_only', 'structure', 'full'],
          description: 'Response detail level. nodes_only: just node list, structure: nodes+connections, full: complete workflow JSON.',
          default: 'full',
        },
      },
      required: ['templateId'],
    },
  },
  {
    name: 'search_templates',
    description: `Search templates by name/description keywords. Returns paginated results. NOT for node types! For nodes use list_node_templates.`,
    inputSchema: {
      type: 'object',
      properties: {
        query: {
          type: 'string',
          description: 'Search keyword as string. Example: "chatbot"',
        },
        fields: {
          type: 'array',
          items: {
            type: 'string',
            enum: ['id', 'name', 'description', 'author', 'nodes', 'views', 'created', 'url', 'metadata'],
          },
          description: 'Fields to include in response. Default: all fields. Example: ["id", "name"] for minimal response.',
        },
        limit: {
          type: 'number',
          description: 'Maximum number of results. Default 20.',
          default: 20,
          minimum: 1,
          maximum: 100,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      required: ['query'],
    },
  },
  {
    name: 'get_templates_for_task',
    description: `Curated templates by task. Returns paginated results sorted by popularity.`,
    inputSchema: {
      type: 'object',
      properties: {
        task: {
          type: 'string',
          enum: [
            'ai_automation',
            'data_sync', 
            'webhook_processing',
            'email_automation',
            'slack_integration',
            'data_transformation',
            'file_processing',
            'scheduling',
            'api_integration',
            'database_operations'
          ],
          description: 'The type of task to get templates for',
        },
        limit: {
          type: 'number',
          description: 'Maximum number of results. Default 10.',
          default: 10,
          minimum: 1,
          maximum: 100,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      required: ['task'],
    },
  },
  {
    name: 'search_templates_by_metadata',
    description: `Search templates by AI-generated metadata. Filter by category, complexity, setup time, services, or audience. Returns rich metadata for smart template discovery.`,
    inputSchema: {
      type: 'object',
      properties: {
        category: {
          type: 'string',
          description: 'Filter by category (e.g., "automation", "integration", "data processing")',
        },
        complexity: {
          type: 'string',
          enum: ['simple', 'medium', 'complex'],
          description: 'Filter by complexity level',
        },
        maxSetupMinutes: {
          type: 'number',
          description: 'Maximum setup time in minutes',
          minimum: 5,
          maximum: 480,
        },
        minSetupMinutes: {
          type: 'number',
          description: 'Minimum setup time in minutes',
          minimum: 5,
          maximum: 480,
        },
        requiredService: {
          type: 'string',
          description: 'Filter by required service (e.g., "openai", "slack", "google")',
        },
        targetAudience: {
          type: 'string',
          description: 'Filter by target audience (e.g., "developers", "marketers", "analysts")',
        },
        limit: {
          type: 'number',
          description: 'Maximum number of results. Default 20.',
          default: 20,
          minimum: 1,
          maximum: 100,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      additionalProperties: false,
    },
  },
  // Phase 2.1G: Curated template collections
  {
    name: 'get_featured_templates',
    description: `Get top 50 curated templates. Handpicked for quality, diversity, and practical value. Best starting point for workflow discovery.`,
    inputSchema: {
      type: 'object',
      properties: {
        limit: {
          type: 'number',
          description: 'Maximum templates to return (1-50). Default 50.',
          default: 50,
          minimum: 1,
          maximum: 50,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      additionalProperties: false,
    },
  },
  {
    name: 'get_beginner_templates',
    description: `Get 50 beginner-friendly templates. Simple workflows (2-5 nodes), clear docs, common use cases. Perfect for learning n8n.`,
    inputSchema: {
      type: 'object',
      properties: {
        limit: {
          type: 'number',
          description: 'Maximum templates to return (1-50). Default 50.',
          default: 50,
          minimum: 1,
          maximum: 50,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      additionalProperties: false,
    },
  },
  {
    name: 'get_advanced_templates',
    description: `Get 50 advanced templates. Complex workflows (10+ nodes) with loops, error handling, AI agents. Production-ready examples.`,
    inputSchema: {
      type: 'object',
      properties: {
        limit: {
          type: 'number',
          description: 'Maximum templates to return (1-50). Default 50.',
          default: 50,
          minimum: 1,
          maximum: 50,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      additionalProperties: false,
    },
  },
  {
    name: 'get_ai_templates',
    description: `Get 30 AI automation templates. Uses OpenAI, LangChain, AI agents. Learn AI integration patterns and prompt engineering.`,
    inputSchema: {
      type: 'object',
      properties: {
        limit: {
          type: 'number',
          description: 'Maximum templates to return (1-30). Default 30.',
          default: 30,
          minimum: 1,
          maximum: 30,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      additionalProperties: false,
    },
  },
  {
    name: 'get_templates_by_service',
    description: `Get templates for specific service (slack, google-sheets, airtable, discord, notion, github, gmail). Find integration examples.`,
    inputSchema: {
      type: 'object',
      properties: {
        service: {
          type: 'string',
          enum: ['slack', 'google-sheets', 'airtable', 'discord', 'notion', 'github', 'gmail'],
          description: 'Service name to get templates for',
        },
        limit: {
          type: 'number',
          description: 'Maximum templates to return. Default 20.',
          default: 20,
          minimum: 1,
          maximum: 50,
        },
        offset: {
          type: 'number',
          description: 'Pagination offset. Default 0.',
          default: 0,
          minimum: 0,
        },
      },
      required: ['service'],
      additionalProperties: false,
    },
  },
  {
    name: 'list_collections',
    description: `List all available template collections. Shows collection names and sizes. Use to discover available curated collections.`,
    inputSchema: {
      type: 'object',
      properties: {},
      additionalProperties: false,
    },
  },
  {
    name: 'validate_workflow',
    description: `Validate complete workflow before deployment when user wants to check if automation will work correctly. Use after building workflows, before creating in n8n, or when user asks to "check the workflow", "validate this", or "will this work". Validates workflow structure, node connections, n8n expression syntax, AI tool configurations, and identifies potential issues. Essential quality check before deployment. Returns detailed errors, warnings, and suggested fixes.`,
    inputSchema: {
      type: 'object',
      properties: {
        workflow: {
          type: 'object',
          description: 'The complete workflow JSON to validate. Must include nodes array and connections object.',
        },
        options: {
          type: 'object',
          properties: {
            validateNodes: {
              type: 'boolean',
              description: 'Validate individual node configurations. Default true.',
              default: true,
            },
            validateConnections: {
              type: 'boolean',
              description: 'Validate node connections and flow. Default true.',
              default: true,
            },
            validateExpressions: {
              type: 'boolean',
              description: 'Validate n8n expressions syntax and references. Default true.',
              default: true,
            },
            profile: {
              type: 'string',
              enum: ['minimal', 'runtime', 'ai-friendly', 'strict'],
              description: 'Validation profile for node validation. Default "runtime".',
              default: 'runtime',
            },
          },
          description: 'Optional validation settings',
        },
      },
      required: ['workflow'],
      additionalProperties: false,
    },
    outputSchema: {
      type: 'object',
      properties: {
        valid: { type: 'boolean' },
        summary: {
          type: 'object',
          properties: {
            totalNodes: { type: 'number' },
            enabledNodes: { type: 'number' },
            triggerNodes: { type: 'number' },
            validConnections: { type: 'number' },
            invalidConnections: { type: 'number' },
            expressionsValidated: { type: 'number' },
            errorCount: { type: 'number' },
            warningCount: { type: 'number' }
          }
        },
        errors: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              node: { type: 'string' },
              message: { type: 'string' },
              details: { type: 'string' }
            }
          }
        },
        warnings: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              node: { type: 'string' },
              message: { type: 'string' },
              details: { type: 'string' }
            }
          }
        },
        suggestions: { type: 'array', items: { type: 'string' } }
      },
      required: ['valid', 'summary']
    },
  },
  {
    name: 'validate_workflow_connections',
    description: `Check workflow connections only: valid nodes, no cycles, proper triggers, AI tool links. Fast structure validation.`,
    inputSchema: {
      type: 'object',
      properties: {
        workflow: {
          type: 'object',
          description: 'The workflow JSON with nodes array and connections object.',
        },
      },
      required: ['workflow'],
      additionalProperties: false,
    },
    outputSchema: {
      type: 'object',
      properties: {
        valid: { type: 'boolean' },
        statistics: {
          type: 'object',
          properties: {
            totalNodes: { type: 'number' },
            triggerNodes: { type: 'number' },
            validConnections: { type: 'number' },
            invalidConnections: { type: 'number' }
          }
        },
        errors: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              node: { type: 'string' },
              message: { type: 'string' }
            }
          }
        },
        warnings: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              node: { type: 'string' },
              message: { type: 'string' }
            }
          }
        }
      },
      required: ['valid', 'statistics']
    },
  },
  {
    name: 'analyze_ai_workflow',
    description: `Analyze workflows containing AI nodes to detect patterns, issues, and provide recommendations. Identifies RAG patterns, agent configurations, document processing pipelines, and more.`,
    inputSchema: {
      type: 'object',
      properties: {
        workflow: {
          type: 'object',
          description: 'Complete workflow object with nodes and connections',
          properties: {
            nodes: { type: 'array' },
            connections: { type: 'object' }
          },
          required: ['nodes']
        }
      },
      required: ['workflow']
    },
    outputSchema: {
      type: 'object',
      properties: {
        hasAINodes: { type: 'boolean' },
        summary: {
          type: 'object',
          properties: {
            aiNodeCount: { type: 'number' },
            patternsDetected: { type: 'number' },
            issuesFound: { type: 'number' },
            recommendations: { type: 'number' },
            complexity: { type: 'string', enum: ['simple', 'moderate', 'complex', 'advanced'] }
          }
        },
        aiNodes: { type: 'array' },
        patterns: { type: 'array' },
        issues: { type: 'object' },
        recommendations: { type: 'object' },
        complexity: { type: 'object' }
      }
    }
  },
  {
    name: 'list_ai_nodes_by_type',
    description: `List all available AI agent and AI-related nodes, optionally filtered by type (e.g., "ai_agent", "ai_vector_store").`,
    inputSchema: {
      type: 'object',
      properties: {
        filterByType: {
          type: 'string',
          description: 'Optional AI node type filter: ai_agent, ai_chain, ai_memory, ai_vector_store, ai_retrieval, ai_document_loader, ai_text_splitter, ai_output_parser, ai_tool, ai_service_*'
        }
      }
    },
    outputSchema: {
      type: 'object',
      properties: {
        totalNodes: { type: 'number' },
        categories: { type: 'number' },
        nodes: { type: 'object' },
        availableTypes: { type: 'array' }
      }
    }
  },
  {
    name: 'validate_sub_workflow_chain',
    description: `Validate workflows that call other workflows (sub-workflows). Detects circular references, analyzes data flow, and checks for performance issues.`,
    inputSchema: {
      type: 'object',
      properties: {
        workflow: {
          type: 'object',
          description: 'The parent workflow JSON containing Execute Workflow nodes',
          properties: {
            id: { type: 'string' },
            name: { type: 'string' },
            nodes: { type: 'array' },
            connections: { type: 'object' }
          },
          required: ['nodes']
        },
        checkDepth: {
          type: 'boolean',
          description: 'Whether to analyze sub-workflow nesting depth (default: true)'
        },
        maxDepth: {
          type: 'number',
          description: 'Maximum allowed sub-workflow depth (default: 10)'
        }
      },
      required: ['workflow']
    },
    outputSchema: {
      type: 'object',
      properties: {
        success: { type: 'boolean' },
        workflow: {
          type: 'object',
          properties: {
            id: { type: 'string' },
            name: { type: 'string' },
            totalNodes: { type: 'number' },
            executeWorkflowNodes: { type: 'number' }
          }
        },
        validation: {
          type: 'object',
          properties: {
            valid: { type: 'boolean' },
            hasCircularReferences: { type: 'boolean' },
            circularReferenceCount: { type: 'number' },
            errorCount: { type: 'number' },
            warningCount: { type: 'number' }
          }
        },
        errors: { type: 'array' },
        warnings: { type: 'array' },
        circularReferences: { type: 'array' },
        dataFlowIssues: { type: 'array' },
        recommendations: { type: 'array' }
      },
      required: ['success', 'validation']
    }
  },
  {
    name: 'validate_workflow_expressions',
    description: `Validate n8n expressions: syntax {{}}, variables ($json/$node), references. Returns errors with locations.`,
    inputSchema: {
      type: 'object',
      properties: {
        workflow: {
          type: 'object',
          description: 'The workflow JSON to check for expression errors.',
        },
      },
      required: ['workflow'],
      additionalProperties: false,
    },
    outputSchema: {
      type: 'object',
      properties: {
        valid: { type: 'boolean' },
        statistics: {
          type: 'object',
          properties: {
            totalNodes: { type: 'number' },
            expressionsValidated: { type: 'number' }
          }
        },
        errors: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              node: { type: 'string' },
              message: { type: 'string' }
            }
          }
        },
        warnings: {
          type: 'array',
          items: {
            type: 'object',
            properties: {
              node: { type: 'string' },
              message: { type: 'string' }
            }
          }
        },
        tips: { type: 'array', items: { type: 'string' } }
      },
      required: ['valid', 'statistics']
    },
  },
];

/**
 * QUICK REFERENCE for AI Agents:
 * 
 * 1. RECOMMENDED WORKFLOW:
 *    - Start: search_nodes → get_node_essentials → get_node_for_task → validate_node_operation
 *    - Discovery: list_nodes({category:"trigger"}) for browsing categories
 *    - Quick Config: get_node_essentials("nodes-base.httpRequest") - only essential properties
 *    - Full Details: get_node_info only when essentials aren't enough
 *    - Validation: Use validate_node_operation for complex nodes (Slack, Google Sheets, etc.)
 * 
 * 2. COMMON NODE TYPES:
 *    Triggers: webhook, schedule, emailReadImap, slackTrigger
 *    Core: httpRequest, code, set, if, merge, splitInBatches
 *    Integrations: slack, gmail, googleSheets, postgres, mongodb
 *    AI: agent, openAi, chainLlm, documentLoader
 * 
 * 3. SEARCH TIPS:
 *    - search_nodes returns ANY word match (OR logic)
 *    - Single words more precise, multiple words broader
 *    - If no results: use list_nodes with category filter
 * 
 * 4. TEMPLATE SEARCHING:
 *    - search_templates("slack") searches template names/descriptions, NOT node types!
 *    - To find templates using Slack node: list_node_templates(["n8n-nodes-base.slack"])
 *    - For task-based templates: get_templates_for_task("slack_integration")
 *    - 399 templates available from the last year
 * 
 * 5. KNOWN ISSUES:
 *    - Some nodes have duplicate properties with different conditions
 *    - Package names: use 'n8n-nodes-base' not '@n8n/n8n-nodes-base'
 *    - Check showWhen/hideWhen to identify the right property variant
 * 
 * 6. PERFORMANCE:
 *    - get_node_essentials: Fast (<5KB)
 *    - get_node_info: Slow (100KB+) - use sparingly
 *    - search_nodes/list_nodes: Fast, cached
 */