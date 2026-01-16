-- Node Data Import for Cloudflare D1 (Part 100/525)
-- Generated: 2025-10-03T05:06:09.451Z
-- Nodes 100-100 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.errorTrigger', 'n8n-nodes-base', 'Error Trigger', 'Triggers the workflow when another workflow has an error', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "This node will trigger when there is an error in another workflow, as long as that workflow is set up to do so. <a href=\"https://docs.n8n.io/integrations/core-nodes/n8n-nodes-base.errortrigger\" target=\"_blank\">More info<a>",
    "name": "notice",
    "type": "notice",
    "default": ""
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383150);
