-- Node Data Import for Cloudflare D1 (Part 48/525)
-- Generated: 2025-10-03T05:06:09.169Z
-- Nodes 48-48 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.calendlyTrigger', 'n8n-nodes-base', 'Calendly Trigger', 'Starts the workflow when Calendly events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "apiKey",
    "options": [
      {
        "name": "OAuth2 (recommended)",
        "value": "oAuth2"
      },
      {
        "name": "API Key or Personal Access Token",
        "value": "apiKey"
      }
    ]
  },
  {
    "displayName": "Action required: Calendly will discontinue API Key authentication on May 31, 2025. Update node to use OAuth2 authentication now to ensure your workflows continue to work.",
    "name": "deprecationNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "authentication": [
          "apiKey"
        ]
      }
    }
  },
  {
    "displayName": "Scope",
    "name": "scope",
    "type": "options",
    "default": "user",
    "options": [
      {
        "name": "Organization",
        "value": "organization",
        "description": "Triggers the webhook for all subscribed events within the organization"
      },
      {
        "name": "User",
        "value": "user",
        "description": "Triggers the webhook for subscribed events that belong to the current user"
      }
    ],
    "required": true
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Event Created",
        "value": "invitee.created",
        "description": "Receive notifications when a new Calendly event is created"
      },
      {
        "name": "Event Canceled",
        "value": "invitee.canceled",
        "description": "Receive notifications when a Calendly event is canceled"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "calendlyApi",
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
    "name": "calendlyOAuth2Api",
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
]', NULL, 1759383149);
