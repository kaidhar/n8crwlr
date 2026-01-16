-- Node Data Import for Cloudflare D1 (Part 68/525)
-- Generated: 2025-10-03T05:06:09.273Z
-- Nodes 68-68 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.convertKitTrigger', 'n8n-nodes-base', 'ConvertKit Trigger', 'Handle ConvertKit events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "description": "The events that can trigger the webhook and whether they are enabled",
    "options": [
      {
        "name": "Form Subscribe",
        "value": "formSubscribe"
      },
      {
        "name": "Link Click",
        "value": "linkClick"
      },
      {
        "name": "Product Purchase",
        "value": "productPurchase"
      },
      {
        "name": "Purchase Created",
        "value": "purchaseCreate"
      },
      {
        "name": "Sequence Complete",
        "value": "courseComplete"
      },
      {
        "name": "Sequence Subscribe",
        "value": "courseSubscribe"
      },
      {
        "name": "Subscriber Activated",
        "value": "subscriberActivate"
      },
      {
        "name": "Subscriber Unsubscribe",
        "value": "subscriberUnsubscribe"
      },
      {
        "name": "Tag Add",
        "value": "tagAdd"
      },
      {
        "name": "Tag Remove",
        "value": "tagRemove"
      }
    ],
    "required": true
  },
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "formSubscribe"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getForms"
    }
  },
  {
    "displayName": "Sequence Name or ID",
    "name": "courseId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "courseSubscribe",
          "courseComplete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSequences"
    }
  },
  {
    "displayName": "Initiating Link",
    "name": "link",
    "type": "string",
    "default": "",
    "description": "The URL of the initiating link",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "linkClick"
        ]
      }
    }
  },
  {
    "displayName": "Product ID",
    "name": "productId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "productPurchase"
        ]
      }
    }
  },
  {
    "displayName": "Tag Name or ID",
    "name": "tagId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "tagAdd",
          "tagRemove"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTags"
    }
  }
]', '[]', '[
  {
    "name": "convertKitApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
