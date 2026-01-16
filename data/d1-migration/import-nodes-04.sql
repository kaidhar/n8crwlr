-- Node Data Import for Cloudflare D1 (Part 4/525)
-- Generated: 2025-10-03T05:06:08.931Z
-- Nodes 4-4 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.acuitySchedulingTrigger', 'n8n-nodes-base', 'Acuity Scheduling Trigger', 'Handle Acuity Scheduling events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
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
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "appointment.canceled",
        "value": "appointment.canceled",
        "description": "Is called whenever an appointment is canceled"
      },
      {
        "name": "appointment.changed",
        "value": "appointment.changed",
        "description": "Is called when the appointment is changed in any way"
      },
      {
        "name": "appointment.rescheduled",
        "value": "appointment.rescheduled",
        "description": "Is called when the appointment is rescheduled to a new time"
      },
      {
        "name": "appointment.scheduled",
        "value": "appointment.scheduled",
        "description": "Is called once when an appointment is initially booked"
      },
      {
        "name": "order.completed",
        "value": "order.completed",
        "description": "Is called when an order is completed"
      }
    ],
    "required": true
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default does the webhook-data only contain the ID of the object. If this option gets activated, it will resolve the data automatically."
  }
]', '[]', '[
  {
    "name": "acuitySchedulingApi",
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
    "name": "acuitySchedulingOAuth2Api",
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
