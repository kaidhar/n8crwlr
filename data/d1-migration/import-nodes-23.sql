-- Node Data Import for Cloudflare D1 (Part 23/525)
-- Generated: 2025-10-03T05:06:09.033Z
-- Nodes 23-23 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsSnsTrigger', 'n8n-nodes-base', 'AWS SNS Trigger', 'Handle AWS SNS events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Topic",
    "name": "topic",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true
  }
]', '[]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
