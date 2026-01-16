-- Node Data Import for Cloudflare D1 (Part 141/525)
-- Generated: 2025-10-03T05:06:09.750Z
-- Nodes 141-141 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleCalendarTrigger', 'n8n-nodes-base', 'Google Calendar Trigger', 'Starts the workflow when Google Calendar events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Calendar",
    "name": "calendarId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Google Calendar to operate on",
    "required": true
  },
  {
    "displayName": "Trigger On",
    "name": "triggerOn",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Event Cancelled",
        "value": "eventCancelled"
      },
      {
        "name": "Event Created",
        "value": "eventCreated"
      },
      {
        "name": "Event Ended",
        "value": "eventEnded"
      },
      {
        "name": "Event Started",
        "value": "eventStarted"
      },
      {
        "name": "Event Updated",
        "value": "eventUpdated"
      }
    ],
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Match Term",
        "name": "matchTerm",
        "type": "string",
        "default": "",
        "description": "Free text search terms to filter events that match these terms in any field, except for extended properties"
      }
    ]
  }
]', '[]', '[
  {
    "name": "googleCalendarOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
