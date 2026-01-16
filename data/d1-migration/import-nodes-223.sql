-- Node Data Import for Cloudflare D1 (Part 223/525)
-- Generated: 2025-10-03T05:06:10.241Z
-- Nodes 223-223 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mailjetTrigger', 'n8n-nodes-base', 'Mailjet Trigger', 'Handle Mailjet events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "open",
    "description": "Determines which resource events the webhook is triggered for",
    "options": [
      {
        "name": "email.blocked",
        "value": "blocked"
      },
      {
        "name": "email.bounce",
        "value": "bounce"
      },
      {
        "name": "email.open",
        "value": "open"
      },
      {
        "name": "email.sent",
        "value": "sent"
      },
      {
        "name": "email.spam",
        "value": "spam"
      },
      {
        "name": "email.unsub",
        "value": "unsub"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "mailjetEmailApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
