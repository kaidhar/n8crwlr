-- Node Data Import for Cloudflare D1 (Part 262/525)
-- Generated: 2025-10-03T05:06:10.477Z
-- Nodes 262-262 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.n8nTrigger', 'n8n-nodes-base', 'n8n Trigger', 'Handle events and perform actions on your n8n instance', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Specifies under which conditions an execution should happen:\n\t\t\t\t<ul>\n\t\t\t\t\t<li><b>Active Workflow Updated</b>: Triggers when this workflow is updated</li>\n\t\t\t\t\t<li><b>Instance Started</b>:  Triggers when this n8n instance is started or re-started</li>\n\t\t\t\t\t<li><b>Workflow Activated</b>: Triggers when this workflow is activated</li>\n\t\t\t\t</ul>",
    "options": [
      {
        "name": "Active Workflow Updated",
        "value": "update",
        "description": "Triggers when this workflow is updated"
      },
      {
        "name": "Instance Started",
        "value": "init",
        "description": "Triggers when this n8n instance is started or re-started"
      },
      {
        "name": "Workflow Activated",
        "value": "activate",
        "description": "Triggers when this workflow is activated"
      }
    ],
    "required": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383153);
