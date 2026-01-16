-- Node Data Import for Cloudflare D1 (Part 75/525)
-- Generated: 2025-10-03T05:06:09.313Z
-- Nodes 75-75 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.crowdDevTrigger', 'n8n-nodes-base', 'crowd.dev Trigger', 'Starts the workflow when crowd.dev events occur.', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Trigger",
    "name": "trigger",
    "type": "options",
    "default": "new_activity",
    "description": "What will trigger an automation",
    "options": [
      {
        "name": "New Activity",
        "value": "new_activity"
      },
      {
        "name": "New Member",
        "value": "new_member"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "crowdDevApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
