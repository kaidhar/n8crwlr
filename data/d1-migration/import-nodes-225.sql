-- Node Data Import for Cloudflare D1 (Part 225/525)
-- Generated: 2025-10-03T05:06:10.255Z
-- Nodes 225-225 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.manualTrigger', 'n8n-nodes-base', 'Manual Trigger', 'Runs the flow on clicking a button in n8n', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "This node is where the workflow execution starts (when you click the ‘test’ button on the canvas).<br><br> <a data-action=\"showNodeCreator\">Explore other ways to trigger your workflow</a> (e.g on a schedule, or a webhook)",
    "name": "notice",
    "type": "notice",
    "default": ""
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383152);
