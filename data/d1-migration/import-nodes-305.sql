-- Node Data Import for Cloudflare D1 (Part 305/525)
-- Generated: 2025-10-03T05:06:10.788Z
-- Nodes 305-305 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.pushcutTrigger', 'n8n-nodes-base', 'Pushcut Trigger', 'Starts the workflow when Pushcut events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Action Name",
    "name": "actionName",
    "type": "string",
    "default": "",
    "description": "Choose any name you would like. It will show up as a server action in the app."
  }
]', '[]', '[
  {
    "name": "pushcutApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
