-- Node Data Import for Cloudflare D1 (Part 387/525)
-- Generated: 2025-10-03T05:06:11.335Z
-- Nodes 387-387 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.twilioTrigger', 'n8n-nodes-base', 'Twilio Trigger', 'Starts the workflow on a Twilio update', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 1, '1', NULL, '[
  {
    "displayName": "Trigger On",
    "name": "updates",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "New SMS",
        "value": "com.twilio.messaging.inbound-message.received",
        "description": "When an SMS message is received"
      },
      {
        "name": "New Call",
        "value": "com.twilio.voice.insights.call-summary.complete",
        "description": "When a call is received"
      }
    ],
    "required": true
  },
  {
    "displayName": "The ''New Call'' event may take up to thirty minutes to be triggered",
    "name": "callTriggerNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "updates": [
          "com.twilio.voice.insights.call-summary.complete"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "twilioApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
