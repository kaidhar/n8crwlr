-- Node Data Import for Cloudflare D1 (Part 103/525)
-- Generated: 2025-10-03T05:06:09.466Z
-- Nodes 103-103 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.executeCommand', 'n8n-nodes-base', 'Execute Command', 'Executes a command on the host', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Execute Once",
    "name": "executeOnce",
    "type": "boolean",
    "default": true,
    "description": "Whether to execute only once instead of once for each entry"
  },
  {
    "displayName": "Command",
    "name": "command",
    "type": "string",
    "default": "",
    "description": "The command to execute",
    "required": true,
    "typeOptions": {
      "rows": 5
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383150);
