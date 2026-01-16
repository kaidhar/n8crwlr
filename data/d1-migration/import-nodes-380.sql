-- Node Data Import for Cloudflare D1 (Part 380/525)
-- Generated: 2025-10-03T05:06:11.293Z
-- Nodes 380-380 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.togglTrigger', 'n8n-nodes-base', 'Toggl Trigger', 'Starts the workflow when Toggl events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "newTimeEntry",
    "options": [
      {
        "name": "New Time Entry",
        "value": "newTimeEntry"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "togglApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
