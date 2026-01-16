-- Node Data Import for Cloudflare D1 (Part 290/525)
-- Generated: 2025-10-03T05:06:10.679Z
-- Nodes 290-290 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.peekalink', 'n8n-nodes-base', 'Peekalink', 'Consume the Peekalink API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "preview",
    "options": [
      {
        "name": "Is Available",
        "value": "isAvailable",
        "description": "Check whether preview for a given link is available",
        "action": "Check whether the preview for a given link is available"
      },
      {
        "name": "Preview",
        "value": "preview",
        "description": "Return the preview for a link",
        "action": "Return the preview for a link"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "required": true
  }
]', '[
  {
    "operation": "isAvailable",
    "name": "Is Available",
    "description": "Check whether preview for a given link is available"
  },
  {
    "operation": "preview",
    "name": "Preview",
    "description": "Return the preview for a link"
  }
]', '[
  {
    "name": "peekalinkApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
