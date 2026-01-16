-- Node Data Import for Cloudflare D1 (Part 427/525)
-- Generated: 2025-10-03T05:06:11.907Z
-- Nodes 427-427 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.limit', 'n8n-nodes-base', 'Limit', 'Restrict the number of items', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Max Items",
    "name": "maxItems",
    "type": "number",
    "default": 1,
    "description": "If there are more items than this number, some are removed",
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Keep",
    "name": "keep",
    "type": "options",
    "default": "firstItems",
    "description": "When removing items, whether to keep the ones at the start or the ending",
    "options": [
      {
        "name": "First Items",
        "value": "firstItems"
      },
      {
        "name": "Last Items",
        "value": "lastItems"
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383156);
