-- Node Data Import for Cloudflare D1 (Part 357/525)
-- Generated: 2025-10-03T05:06:11.156Z
-- Nodes 357-357 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.start', 'n8n-nodes-base', 'Start', 'Starts the workflow execution from this node', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node is where a manual workflow execution starts. To make one, go back to the canvas and click ‘execute workflow’",
    "name": "notice",
    "type": "notice",
    "default": ""
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383155);
