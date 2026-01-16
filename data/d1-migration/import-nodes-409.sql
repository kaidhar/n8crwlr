-- Node Data Import for Cloudflare D1 (Part 409/525)
-- Generated: 2025-10-03T05:06:11.643Z
-- Nodes 409-409 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.wiseTrigger', 'n8n-nodes-base', 'Wise Trigger', 'Handle Wise events via webhooks', 'trigger', 'programmatic', 1, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Profile Name or ID",
    "name": "profileId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getProfiles"
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Balance Credit",
        "value": "balanceCredit",
        "description": "Triggered every time a balance account is credited"
      },
      {
        "name": "Balance Update",
        "value": "balanceUpdate",
        "description": "Triggered every time a balance account is credited or debited"
      },
      {
        "name": "Transfer Active Case",
        "value": "transferActiveCases",
        "description": "Triggered every time a transfer''s list of active cases is updated"
      },
      {
        "name": "Transfer State Changed",
        "value": "tranferStateChange",
        "description": "Triggered every time a transfer''s status is updated"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "wiseApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
