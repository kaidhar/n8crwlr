-- Node Data Import for Cloudflare D1 (Part 213/525)
-- Generated: 2025-10-03T05:06:10.185Z
-- Nodes 213-213 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.loneScaleTrigger', 'n8n-nodes-base', 'LoneScale Trigger', 'Trigger LoneScale Workflow', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Workflow Name",
    "name": "workflow",
    "type": "options",
    "default": "",
    "description": "Select one workflow. Choose from the list",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getWorkflows"
    },
    "noDataExpression": true
  }
]', '[]', '[
  {
    "name": "loneScaleApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
