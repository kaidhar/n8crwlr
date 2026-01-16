-- Node Data Import for Cloudflare D1 (Part 289/525)
-- Generated: 2025-10-03T05:06:10.671Z
-- Nodes 289-289 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.payPalTrigger', 'n8n-nodes-base', 'PayPal Trigger', 'Handle PayPal events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event Names or IDs",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "The event to listen to. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getEvents"
    }
  }
]', '[]', '[
  {
    "name": "payPalApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
