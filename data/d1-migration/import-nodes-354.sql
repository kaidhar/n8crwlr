-- Node Data Import for Cloudflare D1 (Part 354/525)
-- Generated: 2025-10-03T05:06:11.139Z
-- Nodes 354-354 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.sseTrigger', 'n8n-nodes-base', 'SSE Trigger', 'Triggers the workflow when Server-Sent Events occur', 'trigger', 'programmatic', 1, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "description": "The URL to receive the SSE from",
    "required": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383155);
