-- Node Data Import for Cloudflare D1 (Part 261/525)
-- Generated: 2025-10-03T05:06:10.472Z
-- Nodes 261-261 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.n8nTrainingCustomerMessenger', 'n8n-nodes-base', 'Customer Messenger (n8n training)', 'Dummy node used for n8n training', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "required": true
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "required": true,
    "typeOptions": {
      "rows": 4
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383153);
