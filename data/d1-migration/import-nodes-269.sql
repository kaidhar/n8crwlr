-- Node Data Import for Cloudflare D1 (Part 269/525)
-- Generated: 2025-10-03T05:06:10.516Z
-- Nodes 269-269 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.sendInBlueTrigger', 'n8n-nodes-base', 'Brevo Trigger', 'Starts the workflow when Brevo events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "type",
    "type": "options",
    "default": "transactional",
    "options": [
      {
        "name": "Inbound",
        "value": "inbound"
      },
      {
        "name": "Marketing",
        "value": "marketing"
      },
      {
        "name": "Transactional",
        "value": "transactional"
      }
    ],
    "required": true
  },
  {
    "displayName": "Trigger On",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Email Blocked",
        "value": "blocked",
        "description": "Triggers when transactional email is blocked"
      },
      {
        "name": "Email Clicked",
        "value": "click",
        "description": "Triggers when transactional email is clicked"
      },
      {
        "name": "Email Deferred",
        "value": "deferred",
        "description": "Triggers when transactional email is deferred"
      },
      {
        "name": "Email Delivered",
        "value": "delivered",
        "description": "Triggers when transactional email is delivered"
      },
      {
        "name": "Email Hard Bounce",
        "value": "hardBounce",
        "description": "Triggers when transactional email is hard bounced"
      },
      {
        "name": "Email Invalid",
        "value": "invalid",
        "description": "Triggers when transactional email is invalid"
      },
      {
        "name": "Email Marked Spam",
        "value": "spam",
        "description": "Triggers when transactional email is set to spam"
      },
      {
        "name": "Email Opened",
        "value": "opened",
        "description": "Triggers when transactional email is opened"
      },
      {
        "name": "Email Sent",
        "value": "request",
        "description": "Triggers when transactional email is sent"
      },
      {
        "name": "Email Soft-Bounce",
        "value": "softBounce",
        "description": "Triggers when transactional email is soft bounced"
      },
      {
        "name": "Email Unique Open",
        "value": "uniqueOpened",
        "description": "Triggers when transactional email is unique opened"
      },
      {
        "name": "Email Unsubscribed",
        "value": "unsubscribed",
        "description": "Triggers when transactional email is unsubscribed"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "type": [
          "transactional"
        ]
      }
    }
  },
  {
    "displayName": "Trigger On",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Marketing Email Clicked",
        "value": "click",
        "description": "Triggers when marketing email is clicked"
      },
      {
        "name": "Marketing Email Delivered",
        "value": "delivered",
        "description": "Triggers when marketing email is delivered"
      },
      {
        "name": "Marketing Email Hard Bounce",
        "value": "hardBounce",
        "description": "Triggers when marketing email is hard bounced"
      },
      {
        "name": "Marketing Email List Addition",
        "value": "listAddition",
        "description": "Triggers when marketing email is clicked"
      },
      {
        "name": "Marketing Email Opened",
        "value": "opened",
        "description": "Triggers when marketing email is opened"
      },
      {
        "name": "Marketing Email Soft Bounce",
        "value": "softBounce",
        "description": "Triggers when marketing email is soft bounced"
      },
      {
        "name": "Marketing Email Spam",
        "value": "spam",
        "description": "Triggers when marketing email is spam"
      },
      {
        "name": "Marketing Email Unsubscribed",
        "value": "unsubscribed",
        "description": "Triggers when marketing email is unsubscribed"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "type": [
          "marketing"
        ]
      }
    }
  },
  {
    "displayName": "Trigger On",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Inbound Email Processed",
        "value": "inboundEmailProcessed",
        "description": "Triggers when inbound email is processed"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "type": [
          "inbound"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "sendInBlueApi",
    "required": true,
    "displayOptions": {
      "show": {}
    }
  }
]', '[
  "main"
]', NULL, 1759383153);
