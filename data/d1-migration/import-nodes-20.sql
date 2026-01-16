-- Node Data Import for Cloudflare D1 (Part 20/525)
-- Generated: 2025-10-03T05:06:09.014Z
-- Nodes 20-20 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.autopilotTrigger', 'n8n-nodes-base', 'Autopilot Trigger', 'Handle Autopilot events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Contact Added",
        "value": "contactAdded"
      },
      {
        "name": "Contact Added To List",
        "value": "contactAddedToList"
      },
      {
        "name": "Contact Entered Segment",
        "value": "contactEnteredSegment"
      },
      {
        "name": "Contact Left Segment",
        "value": "contactLeftSegment"
      },
      {
        "name": "Contact Removed From List",
        "value": "contactRemovedFromList"
      },
      {
        "name": "Contact Unsubscribed",
        "value": "contactUnsubscribed"
      },
      {
        "name": "Contact Updated",
        "value": "contactUpdated"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "autopilotApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
