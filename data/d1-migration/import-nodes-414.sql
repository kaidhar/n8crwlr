-- Node Data Import for Cloudflare D1 (Part 414/525)
-- Generated: 2025-10-03T05:06:11.703Z
-- Nodes 414-414 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.workflowTrigger', 'n8n-nodes-base', 'Workflow Trigger', 'Triggers based on various lifecycle events, like when a workflow is activated', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "This node is deprecated and would not be updated in the future. Please use ''n8n Trigger'' node instead.",
    "name": "oldVersionNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Specifies under which conditions an execution should happen:\n\t\t\t\t\t<ul>\n\t\t\t\t\t\t<li><b>Active Workflow Updated</b>: Triggers when this workflow is updated</li>\n\t\t\t\t\t\t<li><b>Workflow Activated</b>: Triggers when this workflow is activated</li>\n\t\t\t\t\t</ul>",
    "options": [
      {
        "name": "Active Workflow Updated",
        "value": "update",
        "description": "Triggers when this workflow is updated"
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
]', NULL, 1759383156);
