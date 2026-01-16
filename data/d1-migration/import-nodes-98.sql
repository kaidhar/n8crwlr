-- Node Data Import for Cloudflare D1 (Part 98/525)
-- Generated: 2025-10-03T05:06:09.444Z
-- Nodes 98-98 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.emeliaTrigger', 'n8n-nodes-base', 'Emelia Trigger', 'Handle Emelia campaign activity events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Campaign Name or ID",
    "name": "campaignId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getCampaigns"
    }
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Email Bounced",
        "value": "bounced"
      },
      {
        "name": "Email Opened",
        "value": "opened"
      },
      {
        "name": "Email Replied",
        "value": "replied"
      },
      {
        "name": "Email Sent",
        "value": "sent"
      },
      {
        "name": "Link Clicked",
        "value": "clicked"
      },
      {
        "name": "Unsubscribed Contact",
        "value": "unsubscribed"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "emeliaApi",
    "required": true,
    "testedBy": "emeliaApiTest"
  }
]', '[
  "main"
]', NULL, 1759383150);
