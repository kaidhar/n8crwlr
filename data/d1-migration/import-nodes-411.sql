-- Node Data Import for Cloudflare D1 (Part 411/525)
-- Generated: 2025-10-03T05:06:11.661Z
-- Nodes 411-411 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.wooCommerceTrigger', 'n8n-nodes-base', 'WooCommerce Trigger', 'Handle WooCommerce events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "description": "Determines which resource events the webhook is triggered for",
    "options": [
      {
        "name": "coupon.created",
        "value": "coupon.created"
      },
      {
        "name": "coupon.deleted",
        "value": "coupon.deleted"
      },
      {
        "name": "coupon.updated",
        "value": "coupon.updated"
      },
      {
        "name": "customer.created",
        "value": "customer.created"
      },
      {
        "name": "customer.deleted",
        "value": "customer.deleted"
      },
      {
        "name": "customer.updated",
        "value": "customer.updated"
      },
      {
        "name": "order.created",
        "value": "order.created"
      },
      {
        "name": "order.deleted",
        "value": "order.deleted"
      },
      {
        "name": "order.updated",
        "value": "order.updated"
      },
      {
        "name": "product.created",
        "value": "product.created"
      },
      {
        "name": "product.deleted",
        "value": "product.deleted"
      },
      {
        "name": "product.updated",
        "value": "product.updated"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "wooCommerceApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
