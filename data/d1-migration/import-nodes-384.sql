-- Node Data Import for Cloudflare D1 (Part 384/525)
-- Generated: 2025-10-03T05:06:11.317Z
-- Nodes 384-384 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.trelloTrigger', 'n8n-nodes-base', 'Trello Trigger', 'Starts the workflow when Trello events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Model ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "ID of the model of which to subscribe to events",
    "required": true
  }
]', '[]', '[
  {
    "name": "trelloApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
