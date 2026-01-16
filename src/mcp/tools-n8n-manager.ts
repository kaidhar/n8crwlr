import { ToolDefinition } from '../types';

/**
 * n8n Management Tools
 * 
 * These tools enable AI agents to manage n8n workflows through the n8n API.
 * They require N8N_API_URL and N8N_API_KEY to be configured.
 */
export const n8nManagementTools: ToolDefinition[] = [
  // Workflow Management Tools
  {
    name: 'n8n_create_workflow',
    description: `Create NEW n8n workflow automations from scratch when user wants to build a completely new automation. ONLY use for brand new workflows - NEVER use to modify existing workflows (use n8n_update_partial_workflow or n8n_update_full_workflow instead). Use when user says "create a new workflow", "build a workflow for", or describes a new automation need without mentioning an existing workflow. Automatically validates parameters, applies visual layout with color-coded grouping, and fixes common configuration errors. WARNING: Do NOT delete and recreate existing workflows - always update them instead. Returns complete workflow with ID.`,
    inputSchema: {
      type: 'object',
      properties: {
        name: { 
          type: 'string', 
          description: 'Workflow name (required)' 
        },
        nodes: { 
          type: 'array', 
          description: 'Array of workflow nodes. Each node must have: id, name, type, typeVersion, position, and parameters',
          items: {
            type: 'object',
            required: ['id', 'name', 'type', 'typeVersion', 'position', 'parameters'],
            properties: {
              id: { type: 'string' },
              name: { type: 'string' },
              type: { type: 'string' },
              typeVersion: { type: 'number' },
              position: { 
                type: 'array',
                items: { type: 'number' },
                minItems: 2,
                maxItems: 2
              },
              parameters: { type: 'object' },
              credentials: { type: 'object' },
              disabled: { type: 'boolean' },
              notes: { type: 'string' },
              continueOnFail: { type: 'boolean' },
              retryOnFail: { type: 'boolean' },
              maxTries: { type: 'number' },
              waitBetweenTries: { type: 'number' }
            }
          }
        },
        connections: { 
          type: 'object', 
          description: 'Workflow connections object. Keys are source node IDs, values define output connections' 
        },
        settings: {
          type: 'object',
          description: 'Optional workflow settings (execution order, timezone, error handling)',
          properties: {
            executionOrder: { type: 'string', enum: ['v0', 'v1'] },
            timezone: { type: 'string' },
            saveDataErrorExecution: { type: 'string', enum: ['all', 'none'] },
            saveDataSuccessExecution: { type: 'string', enum: ['all', 'none'] },
            saveManualExecutions: { type: 'boolean' },
            saveExecutionProgress: { type: 'boolean' },
            executionTimeout: { type: 'number' },
            errorWorkflow: { type: 'string' }
          }
        }
      },
      required: ['name', 'nodes', 'connections']
    }
  },
  {
    name: 'n8n_get_workflow',
    description: `Retrieve existing n8n workflow when user wants to view, inspect, modify, or understand an automation. Use when user asks to see workflow details, check configuration, review automation structure, or needs current workflow state before making updates. Essential for updating, debugging, or analyzing existing automations. Returns complete workflow with all nodes, connections, and settings.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID' 
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_get_workflow_details',
    description: `Get comprehensive workflow information when user needs metadata, version history, execution statistics, or performance data. Use when user asks about workflow performance, execution history, version tracking, or needs extended metadata beyond basic structure. Provides more details than n8n_get_workflow including stats and versioning.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID' 
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_get_workflow_structure',
    description: `Get lightweight workflow overview showing node types and connections when user wants to quickly understand automation flow without detailed configurations. Use for workflow visualization, connection analysis, or when full parameter details aren't needed. Returns only nodes and connections, no parameter details for faster responses.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID' 
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_get_workflow_minimal',
    description: `Get essential workflow metadata when user wants to quickly check workflow name, active status, or tags without loading full workflow. Use for workflow listings, status checks, or when only basic info is needed. Fastest option for simple queries. Returns only ID, name, active status, and tags.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID' 
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_update_full_workflow',
    description: `Replace entire workflow structure when user wants to completely restructure automation with major architectural changes. ONLY use when partial updates are insufficient (rare cases of complete redesign). For most modifications, use n8n_update_partial_workflow instead which preserves execution history and is more efficient. Requires providing ALL nodes and connections. WARNING: This replaces the entire workflow - do not use for simple modifications like adding/removing nodes. Use partial updates for 95% of workflow changes.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID to update' 
        },
        name: { 
          type: 'string', 
          description: 'New workflow name' 
        },
        nodes: { 
          type: 'array', 
          description: 'Complete array of workflow nodes (required if modifying workflow structure)',
          items: {
            type: 'object',
            additionalProperties: true
          }
        },
        connections: { 
          type: 'object', 
          description: 'Complete connections object (required if modifying workflow structure)' 
        },
        settings: { 
          type: 'object', 
          description: 'Workflow settings to update' 
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_update_partial_workflow',
    description: `PRIMARY METHOD for modifying existing workflows. Use this for ANY changes to existing workflows including: add/remove nodes, update connections, change settings, modify parameters, rename, add tags, or any other modification. STRONGLY PREFERRED over delete+recreate or full workflow update. Use when user mentions an existing workflow and wants to change it in any way. More efficient than full workflow updates (saves 80-90% tokens) and preserves workflow history and execution data. Supports operations: addNode, removeNode, updateNode, moveNode, enable/disableNode, addConnection, removeConnection, updateSettings, updateName, add/removeTag. Use continueOnError for best-effort updates. NEVER delete and recreate a workflow when you can update it instead.`,
    inputSchema: {
      type: 'object',
      additionalProperties: true,  // Allow any extra properties Claude Desktop might add
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID to update' 
        },
        operations: {
          type: 'array',
          description: 'Array of diff operations to apply. Each operation must have a "type" field and relevant properties for that operation type.',
          items: {
            type: 'object',
            additionalProperties: true
          }
        },
        validateOnly: {
          type: 'boolean',
          description: 'If true, only validate operations without applying them'
        },
        continueOnError: {
          type: 'boolean',
          description: 'If true, apply valid operations even if some fail (best-effort mode). Returns applied and failed operation indices. Default: false (atomic)'
        }
      },
      required: ['id', 'operations']
    }
  },
  {
    name: 'n8n_delete_workflow',
    description: `DESTRUCTIVE OPERATION - Permanently delete workflow. ONLY use when user EXPLICITLY and CLEARLY requests deletion with phrases like "delete this workflow", "remove this workflow permanently", or "I want to delete". NEVER use this tool for modifying workflows - use n8n_update_partial_workflow instead. NEVER delete and recreate workflows - always update instead. Before using this tool, ALWAYS confirm with user: "This will permanently delete the workflow and all its execution history. Are you sure you want to proceed?" Only proceed if user explicitly confirms. Cannot be undone.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID to delete' 
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_list_workflows',
    description: `Browse available workflows when user wants to see all automations, find specific workflows, or get overview of automation library. Use when user asks "what workflows exist", "show my workflows", "list automations", or needs to find workflow by name/tag/status. Supports filtering by active status, tags, and pagination. Returns minimal metadata (id, name, active, dates, tags) for quick browsing.`,
    inputSchema: {
      type: 'object',
      properties: {
        limit: { 
          type: 'number', 
          description: 'Number of workflows to return (1-100, default: 100)' 
        },
        cursor: { 
          type: 'string', 
          description: 'Pagination cursor from previous response' 
        },
        active: { 
          type: 'boolean', 
          description: 'Filter by active status' 
        },
        tags: { 
          type: 'array', 
          items: { type: 'string' },
          description: 'Filter by tags (exact match)' 
        },
        projectId: { 
          type: 'string', 
          description: 'Filter by project ID (enterprise feature)' 
        },
        excludePinnedData: { 
          type: 'boolean', 
          description: 'Exclude pinned data from response (default: true)' 
        }
      }
    }
  },
  {
    name: 'n8n_validate_workflow',
    description: `Check workflow for errors before deployment when user wants to verify automation will work correctly. Use when user asks to check, validate, test, or verify workflow configuration, or before creating/updating workflows to catch issues early. Validates node configurations, connections, expressions, and dependencies. Returns errors, warnings, and improvement suggestions. Choose validation profile based on context (minimal for quick checks, strict for production deployments).`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Workflow ID to validate' 
        },
        options: {
          type: 'object',
          description: 'Validation options',
          properties: {
            validateNodes: { 
              type: 'boolean', 
              description: 'Validate node configurations (default: true)' 
            },
            validateConnections: { 
              type: 'boolean', 
              description: 'Validate workflow connections (default: true)' 
            },
            validateExpressions: { 
              type: 'boolean', 
              description: 'Validate n8n expressions (default: true)' 
            },
            profile: { 
              type: 'string', 
              enum: ['minimal', 'runtime', 'ai-friendly', 'strict'],
              description: 'Validation profile to use (default: runtime)' 
            }
          }
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_autofix_workflow',
    description: `Automatically repair common workflow configuration errors when user encounters validation issues or broken workflows. Use after validation errors, when user asks to "fix the errors", "repair the workflow", or "make it work". Intelligently fixes expression syntax, typeVersion mismatches, error output configurations, webhook paths, and other common issues. Preview mode (default) shows fixes without applying; set applyFixes:true to update workflow. Supports confidence thresholds and fix type filtering for safe automatic repairs.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: {
          type: 'string',
          description: 'Workflow ID to fix'
        },
        applyFixes: {
          type: 'boolean',
          description: 'Apply fixes to workflow (default: false - preview mode)'
        },
        fixTypes: {
          type: 'array',
          description: 'Types of fixes to apply (default: all)',
          items: {
            type: 'string',
            enum: ['expression-format', 'typeversion-correction', 'error-output-config', 'node-type-correction', 'webhook-missing-path']
          }
        },
        confidenceThreshold: {
          type: 'string',
          enum: ['high', 'medium', 'low'],
          description: 'Minimum confidence level for fixes (default: medium)'
        },
        maxFixes: {
          type: 'number',
          description: 'Maximum number of fixes to apply (default: 50)'
        }
      },
      required: ['id']
    }
  },

  // Execution Management Tools
  {
    name: 'n8n_trigger_webhook_workflow',
    description: `Execute workflow by sending data to its webhook when user wants to run, test, or trigger automation with specific input data. Use when user asks to "run the workflow", "test with data", "trigger the automation", or "send data to workflow". Requires active workflow with Webhook trigger node. HTTP method must match webhook configuration (commonly GET or POST). Use waitForResponse to get execution results.`,
    inputSchema: {
      type: 'object',
      properties: {
        webhookUrl: { 
          type: 'string', 
          description: 'Full webhook URL from n8n workflow (e.g., https://n8n.example.com/webhook/abc-def-ghi)' 
        },
        httpMethod: { 
          type: 'string', 
          enum: ['GET', 'POST', 'PUT', 'DELETE'],
          description: 'HTTP method (must match webhook configuration, often GET)' 
        },
        data: { 
          type: 'object', 
          description: 'Data to send with the webhook request' 
        },
        headers: { 
          type: 'object', 
          description: 'Additional HTTP headers' 
        },
        waitForResponse: { 
          type: 'boolean', 
          description: 'Wait for workflow completion (default: true)' 
        }
      },
      required: ['webhookUrl']
    }
  },
  {
    name: 'n8n_get_execution',
    description: `View workflow execution results and debug information when user wants to see what happened during a specific workflow run. Use when user asks about execution results, debugging failed runs, checking execution data, or investigating workflow behavior. Returns execution status, timing, node outputs, and error details. Set includeData:true for complete execution data including all node outputs.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Execution ID' 
        },
        includeData: { 
          type: 'boolean', 
          description: 'Include full execution data (default: false)' 
        }
      },
      required: ['id']
    }
  },
  {
    name: 'n8n_list_executions',
    description: `Browse workflow execution history when user wants to see past runs, check execution patterns, monitor workflow activity, or find specific executions. Use when user asks "show recent runs", "list executions", "what failed recently", or needs to find executions by status/workflow. Supports filtering by workflow ID, status (success/error/waiting), and pagination for large result sets. Returns execution summaries (set includeData:true for detailed output).`,
    inputSchema: {
      type: 'object',
      properties: {
        limit: { 
          type: 'number', 
          description: 'Number of executions to return (1-100, default: 100)' 
        },
        cursor: { 
          type: 'string', 
          description: 'Pagination cursor from previous response' 
        },
        workflowId: { 
          type: 'string', 
          description: 'Filter by workflow ID' 
        },
        projectId: { 
          type: 'string', 
          description: 'Filter by project ID (enterprise feature)' 
        },
        status: { 
          type: 'string', 
          enum: ['success', 'error', 'waiting'],
          description: 'Filter by execution status' 
        },
        includeData: { 
          type: 'boolean', 
          description: 'Include execution data (default: false)' 
        }
      }
    }
  },
  {
    name: 'n8n_delete_execution',
    description: `Remove execution record from history when user wants to clean up old runs or delete specific execution logs. Use when user asks to delete, remove, or clean execution records. Only removes execution history; does not affect any data the workflow processed. Useful for managing execution log storage.`,
    inputSchema: {
      type: 'object',
      properties: {
        id: { 
          type: 'string', 
          description: 'Execution ID to delete' 
        }
      },
      required: ['id']
    }
  },

  // System Tools
  {
    name: 'n8n_health_check',
    description: `Verify n8n instance is running and accessible when user encounters connection issues or wants to check system status. Use when user reports errors, asks "is n8n working", "can you connect", or needs to troubleshoot connectivity. Returns instance health status, API connectivity, and available features. First step for diagnosing system issues.`,
    inputSchema: {
      type: 'object',
      properties: {}
    }
  },
  {
    name: 'n8n_list_available_tools',
    description: `Show all available MCP tools for n8n when user wants to know capabilities or asks "what can you do with n8n", "what tools are available", or needs overview of automation features. Returns complete list of tools with descriptions and categories (workflow management, execution, validation, etc.). Useful for discovering available functionality.`,
    inputSchema: {
      type: 'object',
      properties: {}
    }
  },
  {
    name: 'n8n_diagnostic',
    description: `Troubleshoot configuration and connectivity issues when tools aren't working or user reports problems. Use when tools fail unexpectedly, user asks "why isn't this working", or need to debug MCP server configuration. Shows n8n API configuration, environment variables, tool availability status, and connectivity details. Set verbose:true for detailed debugging information including full config and error traces.`,
    inputSchema: {
      type: 'object',
      properties: {
        verbose: {
          type: 'boolean',
          description: 'Include detailed debug information (default: false)'
        }
      }
    }
  }
];