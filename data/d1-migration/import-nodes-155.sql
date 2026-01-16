-- Node Data Import for Cloudflare D1 (Part 155/525)
-- Generated: 2025-10-03T05:06:09.836Z
-- Nodes 155-155 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleBusinessProfileTrigger', 'n8n-nodes-base', 'Google Business Profile Trigger', 'Fetches reviews from Google Business Profile and starts the workflow on specified polling intervals.', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "reviewAdded",
    "options": [
      {
        "name": "Review Added",
        "value": "reviewAdded"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "reviewAdded"
        ]
      }
    }
  },
  {
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "reviewAdded"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "googleBusinessProfileOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
