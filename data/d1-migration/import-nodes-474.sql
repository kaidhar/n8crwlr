-- Node Data Import for Cloudflare D1 (Part 474/525)
-- Generated: 2025-10-03T05:06:12.401Z
-- Nodes 474-474 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.mcpClientTool', '@n8n/n8n-nodes-langchain', 'MCP Client Tool', 'Connect tools from an MCP Server', 'output', 'programmatic', 1, 1, 'ai_tool', 0, 0, 1, '1.2', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "SSE Endpoint",
    "name": "sseEndpoint",
    "type": "string",
    "default": "",
    "description": "SSE Endpoint of your MCP server",
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Endpoint",
    "name": "endpointUrl",
    "type": "string",
    "default": "",
    "description": "Endpoint of your MCP server",
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Server Transport",
    "name": "serverTransport",
    "type": "options",
    "default": "sse",
    "description": "The transport used by your endpoint",
    "options": [
      {
        "name": "HTTP Streamable",
        "value": "httpStreamable"
      },
      {
        "name": "Server Sent Events (Deprecated)",
        "value": "sse"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1.1
        ]
      }
    }
  },
  {
    "displayName": "Server Transport",
    "name": "serverTransport",
    "type": "options",
    "default": "httpStreamable",
    "description": "The transport used by your endpoint",
    "options": [
      {
        "name": "HTTP Streamable",
        "value": "httpStreamable"
      },
      {
        "name": "Server Sent Events (Deprecated)",
        "value": "sse"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.2
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "none",
    "description": "The way to authenticate with your endpoint",
    "options": [
      {
        "name": "Bearer Auth",
        "value": "bearerAuth"
      },
      {
        "name": "Header Auth",
        "value": "headerAuth"
      },
      {
        "name": "None",
        "value": "none"
      }
    ]
  },
  {
    "displayName": "Credentials",
    "name": "credentials",
    "type": "credentials",
    "default": "",
    "displayOptions": {
      "show": {
        "authentication": [
          "headerAuth",
          "bearerAuth"
        ]
      }
    }
  },
  {
    "displayName": "Tools to Include",
    "name": "include",
    "type": "options",
    "default": "all",
    "description": "How to select the tools you want to be exposed to the AI Agent",
    "options": [
      {
        "name": "All",
        "value": "all",
        "description": "Also include all unchanged fields from the input"
      },
      {
        "name": "Selected",
        "value": "selected",
        "description": "Also include the tools listed in the parameter \"Tools to Include\""
      },
      {
        "name": "All Except",
        "value": "except",
        "description": "Exclude the tools listed in the parameter \"Tools to Exclude\""
      }
    ]
  },
  {
    "displayName": "Tools to Include",
    "name": "includeTools",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "displayOptions": {
      "show": {
        "include": [
          "selected"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTools",
      "loadOptionsDependsOn": [
        "sseEndpoint"
      ]
    }
  },
  {
    "displayName": "Tools to Exclude",
    "name": "excludeTools",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "displayOptions": {
      "show": {
        "include": [
          "except"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTools"
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "description": "Additional options to add",
    "options": [
      {
        "displayName": "Timeout",
        "name": "timeout",
        "type": "number",
        "typeOptions": {
          "minValue": 1
        },
        "default": 60000,
        "description": "Time in ms to wait for tool calls to finish"
      }
    ]
  }
]', '[]', '[
  {
    "name": "httpBearerAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "bearerAuth"
        ]
      }
    }
  },
  {
    "name": "httpHeaderAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "headerAuth"
        ]
      }
    }
  }
]', '[
  {
    "type": "ai_tool",
    "displayName": "Tools"
  }
]', NULL, 1759383157);
