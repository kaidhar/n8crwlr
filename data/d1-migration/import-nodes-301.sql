-- Node Data Import for Cloudflare D1 (Part 301/525)
-- Generated: 2025-10-03T05:06:10.755Z
-- Nodes 301-301 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.postmarkTrigger', 'n8n-nodes-base', 'Postmark Trigger', 'Starts the workflow when Postmark events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Webhook events that will be enabled for that endpoint",
    "options": [
      {
        "name": "Bounce",
        "value": "bounce",
        "description": "Trigger on bounce"
      },
      {
        "name": "Click",
        "value": "click",
        "description": "Trigger on click"
      },
      {
        "name": "Delivery",
        "value": "delivery",
        "description": "Trigger on delivery"
      },
      {
        "name": "Open",
        "value": "open",
        "description": "Trigger webhook on open"
      },
      {
        "name": "Spam Complaint",
        "value": "spamComplaint",
        "description": "Trigger on spam complaint"
      },
      {
        "name": "Subscription Change",
        "value": "subscriptionChange",
        "description": "Trigger on subscription change"
      }
    ],
    "required": true
  },
  {
    "displayName": "First Open",
    "name": "firstOpen",
    "type": "boolean",
    "default": false,
    "description": "Only fires on first open for event \"Open\"",
    "displayOptions": {
      "show": {
        "events": [
          "open"
        ]
      }
    }
  },
  {
    "displayName": "Include Content",
    "name": "includeContent",
    "type": "boolean",
    "default": false,
    "description": "Whether to include message content for events \"Bounce\" and \"Spam Complaint\"",
    "displayOptions": {
      "show": {
        "events": [
          "bounce",
          "spamComplaint"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "postmarkApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
