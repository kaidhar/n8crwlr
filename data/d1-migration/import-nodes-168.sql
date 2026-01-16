-- Node Data Import for Cloudflare D1 (Part 168/525)
-- Generated: 2025-10-03T05:06:09.913Z
-- Nodes 168-168 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.gumroadTrigger', 'n8n-nodes-base', 'Gumroad Trigger', 'Handle Gumroad events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "",
    "description": "The resource is gonna fire the event",
    "options": [
      {
        "name": "Cancellation",
        "value": "cancellation",
        "description": "When subscribed to this resource, you will be notified of cancellations of the user''s subscribers"
      },
      {
        "name": "Dispute",
        "value": "dispute",
        "description": "When subscribed to this resource, you will be notified of the disputes raised against user''s sales"
      },
      {
        "name": "Dispute Won",
        "value": "dispute_won",
        "description": "When subscribed to this resource, you will be notified of the sale disputes won"
      },
      {
        "name": "Refund",
        "value": "refund",
        "description": "When subscribed to this resource, you will be notified of refunds to the user''s sales"
      },
      {
        "name": "Sale",
        "value": "sale",
        "description": "When subscribed to this resource, you will be notified of the user''s sales"
      }
    ],
    "required": true,
    "noDataExpression": true
  }
]', '[]', '[
  {
    "name": "gumroadApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
