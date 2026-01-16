-- Node Data Import for Cloudflare D1 (Part 59/525)
-- Generated: 2025-10-03T05:06:09.228Z
-- Nodes 59-59 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.clockifyTrigger', 'n8n-nodes-base', 'Clockify Trigger', 'Listens to Clockify events', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Workspace Name or ID",
    "name": "workspaceId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "listWorkspaces"
    }
  },
  {
    "displayName": "Trigger",
    "name": "watchField",
    "type": "options",
    "default": 0,
    "options": [
      {
        "name": "New Time Entry",
        "value": 0
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "clockifyApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
