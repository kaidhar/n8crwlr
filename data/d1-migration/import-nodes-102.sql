-- Node Data Import for Cloudflare D1 (Part 102/525)
-- Generated: 2025-10-03T05:06:09.462Z
-- Nodes 102-102 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.eventbriteTrigger', 'n8n-nodes-base', 'Eventbrite Trigger', 'Handle Eventbrite events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "privateKey",
    "options": [
      {
        "name": "Private Key",
        "value": "privateKey"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Organization Name or ID",
    "name": "organization",
    "type": "options",
    "default": "",
    "description": "The Eventbrite Organization to work on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Event Name or ID",
    "name": "event",
    "type": "options",
    "default": "",
    "description": "Limit the triggers to this event. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsDependsOn": [
        "organization"
      ],
      "loadOptionsMethod": "getEvents"
    }
  },
  {
    "displayName": "Actions",
    "name": "actions",
    "type": "multiOptions",
    "default": [],
    "description": "One or more action to subscribe to",
    "options": [
      {
        "name": "attendee.checked_in",
        "value": "attendee.checked_in"
      },
      {
        "name": "attendee.checked_out",
        "value": "attendee.checked_out"
      },
      {
        "name": "attendee.updated",
        "value": "attendee.updated"
      },
      {
        "name": "event.created",
        "value": "event.created"
      },
      {
        "name": "event.published",
        "value": "event.published"
      },
      {
        "name": "event.unpublished",
        "value": "event.unpublished"
      },
      {
        "name": "event.updated",
        "value": "event.updated"
      },
      {
        "name": "order.placed",
        "value": "order.placed"
      },
      {
        "name": "order.refunded",
        "value": "order.refunded"
      },
      {
        "name": "order.updated",
        "value": "order.updated"
      },
      {
        "name": "organizer.updated",
        "value": "organizer.updated"
      },
      {
        "name": "ticket_class.created",
        "value": "ticket_class.created"
      },
      {
        "name": "ticket_class.deleted",
        "value": "ticket_class.deleted"
      },
      {
        "name": "ticket_class.updated",
        "value": "ticket_class.updated"
      },
      {
        "name": "venue.updated",
        "value": "venue.updated"
      }
    ],
    "required": true
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default does the webhook-data only contain the URL to receive the object data manually. If this option gets activated, it will resolve the data automatically."
  }
]', '[]', '[
  {
    "name": "eventbriteApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "privateKey"
        ]
      }
    }
  },
  {
    "name": "eventbriteOAuth2Api",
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
]', NULL, 1759383150);
