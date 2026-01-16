-- Node Data Import for Cloudflare D1 (Part 47/525)
-- Generated: 2025-10-03T05:06:09.158Z
-- Nodes 47-47 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.calTrigger', 'n8n-nodes-base', 'Cal.com Trigger', 'Handle Cal.com events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 1, '2', NULL, '[
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Booking Cancelled",
        "value": "BOOKING_CANCELLED",
        "description": "Receive notifications when a Cal event is canceled"
      },
      {
        "name": "Booking Created",
        "value": "BOOKING_CREATED",
        "description": "Receive notifications when a new Cal event is created"
      },
      {
        "name": "Booking Rescheduled",
        "value": "BOOKING_RESCHEDULED",
        "description": "Receive notifications when a Cal event is rescheduled"
      },
      {
        "name": "Meeting Ended",
        "value": "MEETING_ENDED",
        "description": "Receive notifications when a Cal event or meeting has ended"
      }
    ],
    "required": true
  },
  {
    "displayName": "API Version",
    "name": "version",
    "type": "options",
    "default": 1,
    "options": [
      {
        "name": "Before v2.0",
        "value": 1
      },
      {
        "name": "v2.0 Onwards",
        "value": 2
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "API Version",
    "name": "version",
    "type": "options",
    "default": 2,
    "options": [
      {
        "name": "Before v2.0",
        "value": 1
      },
      {
        "name": "v2.0 Onwards",
        "value": 2
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "App ID",
        "name": "appId",
        "type": "string",
        "description": "The ID of the App to monitor",
        "default": ""
      },
      {
        "displayName": "EventType Name or ID",
        "name": "eventTypeId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getEventTypes"
        },
        "description": "The EventType to monitor. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "default": ""
      },
      {
        "displayName": "Payload Template",
        "name": "payloadTemplate",
        "type": "string",
        "description": "Template to customize the webhook payload",
        "default": "",
        "typeOptions": {
          "rows": 4
        }
      }
    ]
  }
]', '[]', '[
  {
    "name": "calApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
