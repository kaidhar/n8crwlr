-- Node Data Import for Cloudflare D1 (Part 128/525)
-- Generated: 2025-10-03T05:06:09.651Z
-- Nodes 128-128 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.getResponseTrigger', 'n8n-nodes-base', 'GetResponse Trigger', 'Starts the workflow when GetResponse events occur', 'trigger', 'programmatic', 1, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "apiKey",
    "options": [
      {
        "name": "API Key",
        "value": "apiKey"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Customer Subscribed",
        "value": "subscribe",
        "description": "Receive notifications when a customer is subscribed to a list"
      },
      {
        "name": "Customer Unsubscribed",
        "value": "unsubscribe",
        "description": "Receive notifications when a customer is unsubscribed from a list"
      },
      {
        "name": "Email Clicked",
        "value": "click",
        "description": "Receive notifications when a email is clicked"
      },
      {
        "name": "Email Opened",
        "value": "open",
        "description": "Receive notifications when a email is opened"
      },
      {
        "name": "Survey Submitted",
        "value": "survey",
        "description": "Receive notifications when a survey is submitted"
      }
    ],
    "required": true
  },
  {
    "displayName": "List Names or IDs",
    "name": "listIds",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "typeOptions": {
      "loadOptionsMethod": "getLists"
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Delete Current Subscription",
        "name": "delete",
        "type": "boolean",
        "default": false,
        "description": "Whether to delete the current subscription"
      }
    ]
  }
]', '[]', '[
  {
    "name": "getResponseApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "apiKey"
        ]
      }
    }
  },
  {
    "name": "getResponseOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383151);
