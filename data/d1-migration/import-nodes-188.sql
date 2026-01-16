-- Node Data Import for Cloudflare D1 (Part 188/525)
-- Generated: 2025-10-03T05:06:10.042Z
-- Nodes 188-188 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.invoiceNinjaTrigger', 'n8n-nodes-base', 'Invoice Ninja Trigger', 'Starts the workflow when Invoice Ninja events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 1, '2', NULL, '[
  {
    "displayName": "API Version",
    "name": "apiVersion",
    "type": "options",
    "default": "v4",
    "options": [
      {
        "name": "Version 4",
        "value": "v4"
      },
      {
        "name": "Version 5",
        "value": "v5"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "API Version",
    "name": "apiVersion",
    "type": "options",
    "default": "v5",
    "options": [
      {
        "name": "Version 4",
        "value": "v4"
      },
      {
        "name": "Version 5",
        "value": "v5"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Client Created",
        "value": "create_client"
      },
      {
        "name": "Invoice Created",
        "value": "create_invoice"
      },
      {
        "name": "Payment Created",
        "value": "create_payment"
      },
      {
        "name": "Quote Created",
        "value": "create_quote"
      },
      {
        "name": "Vendor Created",
        "value": "create_vendor"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "invoiceNinjaApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
