-- Node Data Import for Cloudflare D1 (Part 524/525)
-- Generated: 2025-10-03T05:06:12.688Z
-- Nodes 524-524 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolExecutor', '@n8n/n8n-nodes-langchain', 'Tool Executor', 'Node to execute tools without an AI Agent', 'transform', 'programmatic', 1, 1, 'ai_tool', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Query",
    "name": "query",
    "type": "json",
    "default": "{}",
    "description": "Parameters to pass to the tool as JSON or string"
  },
  {
    "displayName": "Tool Name",
    "name": "toolName",
    "type": "string",
    "default": "",
    "description": "Name of the tool to execute if the connected tool is a toolkit"
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383158);
