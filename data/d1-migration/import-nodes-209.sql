-- Node Data Import for Cloudflare D1 (Part 209/525)
-- Generated: 2025-10-03T05:06:10.158Z
-- Nodes 209-209 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.linearTrigger', 'n8n-nodes-base', 'Linear Trigger', 'Starts the workflow when Linear events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "apiToken",
    "options": [
      {
        "name": "API Token",
        "value": "apiToken"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Make sure your credential has the \"Admin\" scope to create webhooks.",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Team Name or ID",
    "name": "teamId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "typeOptions": {
      "loadOptionsMethod": "getTeams"
    }
  },
  {
    "displayName": "Listen to Resources",
    "name": "resources",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Comment Reaction",
        "value": "reaction"
      },
      {
        "name": "Cycle",
        "value": "cycle"
      },
      {
        "name": "Issue",
        "value": "issue"
      },
      {
        "name": "Issue Comment",
        "value": "comment"
      },
      {
        "name": "Issue Label",
        "value": "issueLabel"
      },
      {
        "name": "Project",
        "value": "project"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "linearApi",
    "required": true,
    "testedBy": "linearApiTest",
    "displayOptions": {
      "show": {
        "authentication": [
          "apiToken"
        ]
      }
    }
  },
  {
    "name": "linearOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383152);
