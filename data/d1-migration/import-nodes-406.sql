-- Node Data Import for Cloudflare D1 (Part 406/525)
-- Generated: 2025-10-03T05:06:11.583Z
-- Nodes 406-406 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.whatsAppTrigger', 'n8n-nodes-base', 'WhatsApp Trigger', 'Handle WhatsApp events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Due to Facebook API limitations, you can use just one WhatsApp trigger for each Facebook App",
    "name": "whatsAppNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Trigger On",
    "name": "updates",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Account Review Update",
        "value": "account_review_update"
      },
      {
        "name": "Account Update",
        "value": "account_update"
      },
      {
        "name": "Business Capability Update",
        "value": "business_capability_update"
      },
      {
        "name": "Message Template Quality Update",
        "value": "message_template_quality_update"
      },
      {
        "name": "Message Template Status Update",
        "value": "message_template_status_update"
      },
      {
        "name": "Messages",
        "value": "messages"
      },
      {
        "name": "Phone Number Name Update",
        "value": "phone_number_name_update"
      },
      {
        "name": "Phone Number Quality Update",
        "value": "phone_number_quality_update"
      },
      {
        "name": "Security",
        "value": "security"
      },
      {
        "name": "Template Category Update",
        "value": "template_category_update"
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
        "displayName": "Receive Message Status Updates",
        "name": "messageStatusUpdates",
        "type": "multiOptions",
        "default": [
          "all"
        ],
        "description": "WhatsApp sends notifications to the Trigger when the status of a message changes (for example from Sent to Delivered and from Delivered to Read). To avoid multiple executions for one WhatsApp message, you can set the Trigger to execute only on selected message status updates.",
        "options": [
          {
            "name": "All",
            "value": "all"
          },
          {
            "name": "Deleted",
            "value": "deleted"
          },
          {
            "name": "Delivered",
            "value": "delivered"
          },
          {
            "name": "Failed",
            "value": "failed"
          },
          {
            "name": "Read",
            "value": "read"
          },
          {
            "name": "Sent",
            "value": "sent"
          }
        ]
      }
    ]
  }
]', '[]', '[
  {
    "name": "whatsAppTriggerApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
