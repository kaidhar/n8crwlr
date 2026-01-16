-- Node Data Import for Cloudflare D1 (Part 220/525)
-- Generated: 2025-10-03T05:06:10.226Z
-- Nodes 220-220 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mailerLiteTrigger', 'n8n-nodes-base', 'MailerLite Trigger', 'Starts the workflow when MailerLite events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 1, '2', NULL, '[
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "The events to listen to",
    "options": [
      {
        "name": "Campaign Sent",
        "value": "campaign.sent",
        "description": "Fired when campaign is sent"
      },
      {
        "name": "Subscriber Added to Group",
        "value": "subscriber.added_to_group",
        "description": "Fired when a subscriber is added to a group"
      },
      {
        "name": "Subscriber Automation Completed",
        "value": "subscriber.automation_completed",
        "description": "Fired when subscriber finishes automation"
      },
      {
        "name": "Subscriber Automation Triggered",
        "value": "subscriber.automation_triggered",
        "description": "Fired when subscriber starts automation"
      },
      {
        "name": "Subscriber Bounced",
        "value": "subscriber.bounced",
        "description": "Fired when an email address bounces"
      },
      {
        "name": "Subscriber Created",
        "value": "subscriber.created",
        "description": "Fired when a new subscriber is added to an account"
      },
      {
        "name": "Subscriber Removed From Group",
        "value": "subscriber.removed_from_group",
        "description": "Fired when a subscriber is removed from a group"
      },
      {
        "name": "Subscriber Spam Reported",
        "value": "subscriber.spam_reported",
        "description": "Fired when subscriber marks a campaign as a spam"
      },
      {
        "name": "Subscriber Unsubscribe",
        "value": "subscriber.unsubscribed",
        "description": "Fired when a subscriber becomes unsubscribed"
      },
      {
        "name": "Subscriber Updated",
        "value": "subscriber.updated",
        "description": "Fired when any of the subscriber''s custom fields are updated"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "mailerLiteApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
