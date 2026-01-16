-- Node Data Import for Cloudflare D1 (Part 218/525)
-- Generated: 2025-10-03T05:06:10.213Z
-- Nodes 218-218 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mailchimpTrigger', 'n8n-nodes-base', 'Mailchimp Trigger', 'Handle Mailchimp events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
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
    "displayName": "List Name or ID",
    "name": "list",
    "type": "options",
    "default": "",
    "description": "The list that is gonna fire the event. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getLists"
    }
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "The events that can trigger the webhook and whether they are enabled",
    "options": [
      {
        "name": "Campaign Sent",
        "value": "campaign",
        "description": "Whether the webhook is triggered when a campaign is sent or cancelled"
      },
      {
        "name": "Cleaned",
        "value": "cleaned",
        "description": "Whether the webhook is triggered when a subscriber''s email address is cleaned from the list"
      },
      {
        "name": "Email Address Updated",
        "value": "upemail",
        "description": "Whether the webhook is triggered when a subscriber''s email address is changed"
      },
      {
        "name": "Profile Updated",
        "value": "profile",
        "description": "Whether the webhook is triggered when a subscriber''s profile is updated"
      },
      {
        "name": "Subscribe",
        "value": "subscribe",
        "description": "Whether the webhook is triggered when a list subscriber is added"
      },
      {
        "name": "Unsubscribe",
        "value": "unsubscribe",
        "description": "Whether the webhook is triggered when a list member unsubscribes"
      }
    ],
    "required": true
  },
  {
    "displayName": "Sources",
    "name": "sources",
    "type": "multiOptions",
    "default": [],
    "description": "The possible sources of any events that can trigger the webhook and whether they are enabled",
    "options": [
      {
        "name": "User",
        "value": "user",
        "description": "Whether the webhook is triggered by subscriber-initiated actions"
      },
      {
        "name": "Admin",
        "value": "admin",
        "description": "Whether the webhook is triggered by admin-initiated actions in the web interface"
      },
      {
        "name": "API",
        "value": "api",
        "description": "Whether the webhook is triggered by actions initiated via the API"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "mailchimpApi",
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
    "name": "mailchimpOAuth2Api",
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
]', NULL, 1759383152);
