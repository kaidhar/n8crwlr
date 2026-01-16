-- Node Data Import for Cloudflare D1 (Part 403/525)
-- Generated: 2025-10-03T05:06:11.534Z
-- Nodes 403-403 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.webflowTrigger', 'n8n-nodes-base', 'Webflow Trigger', 'Handle Webflow events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 1, '2', NULL, '[
  {
    "displayName": "Site Name or ID",
    "name": "site",
    "type": "options",
    "default": "",
    "description": "Site that will trigger the events. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "form_submission",
    "options": [
      {
        "name": "Collection Item Created",
        "value": "collection_item_created"
      },
      {
        "name": "Collection Item Deleted",
        "value": "collection_item_deleted"
      },
      {
        "name": "Collection Item Updated",
        "value": "collection_item_changed"
      },
      {
        "name": "Ecomm Inventory Changed",
        "value": "ecomm_inventory_changed"
      },
      {
        "name": "Ecomm New Order",
        "value": "ecomm_new_order"
      },
      {
        "name": "Ecomm Order Changed",
        "value": "ecomm_order_changed"
      },
      {
        "name": "Form Submission",
        "value": "form_submission"
      },
      {
        "name": "Site Publish",
        "value": "site_publish"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "webflowOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
