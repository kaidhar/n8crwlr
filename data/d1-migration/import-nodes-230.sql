-- Node Data Import for Cloudflare D1 (Part 230/525)
-- Generated: 2025-10-03T05:06:10.279Z
-- Nodes 230-230 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mauticTrigger', 'n8n-nodes-base', 'Mautic Trigger', 'Handle Mautic events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "credentials",
    "options": [
      {
        "name": "Credentials",
        "value": "credentials"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Event Names or IDs",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getEvents"
    }
  },
  {
    "displayName": "Events Order",
    "name": "eventsOrder",
    "type": "options",
    "default": "ASC",
    "description": "Order direction for queued events in one webhook. Can be “DESC” or “ASC”.",
    "options": [
      {
        "name": "ASC",
        "value": "ASC"
      },
      {
        "name": "DESC",
        "value": "DESC"
      }
    ]
  }
]', '[]', '[
  {
    "name": "mauticApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "credentials"
        ]
      }
    }
  },
  {
    "name": "mauticOAuth2Api",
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
