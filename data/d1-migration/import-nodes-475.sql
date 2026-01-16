-- Node Data Import for Cloudflare D1 (Part 475/525)
-- Generated: 2025-10-03T05:06:12.407Z
-- Nodes 475-475 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.mcpTrigger', '@n8n/n8n-nodes-langchain', 'MCP Server Trigger', 'Expose n8n tools as an MCP Server endpoint', 'trigger', 'programmatic', 1, 1, NULL, 1, 1, 1, '2', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "none",
    "description": "The way to authenticate",
    "options": [
      {
        "name": "None",
        "value": "none"
      },
      {
        "name": "Bearer Auth",
        "value": "bearerAuth"
      },
      {
        "name": "Header Auth",
        "value": "headerAuth"
      }
    ]
  },
  {
    "displayName": "Path",
    "name": "path",
    "type": "string",
    "default": "",
    "description": "The base path for this MCP server",
    "required": true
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
]', '[]', NULL, 1759383157);
