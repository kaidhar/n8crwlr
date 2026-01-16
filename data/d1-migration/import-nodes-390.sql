-- Node Data Import for Cloudflare D1 (Part 390/525)
-- Generated: 2025-10-03T05:06:11.360Z
-- Nodes 390-390 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.typeformTrigger', 'n8n-nodes-base', 'Typeform Trigger', 'Starts the workflow on a Typeform form submission', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 1, '1.1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "accessToken",
    "options": [
      {
        "name": "Access Token",
        "value": "accessToken"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Form which should trigger workflow on submission. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getForms"
    }
  },
  {
    "displayName": "Simplify Answers",
    "name": "simplifyAnswers",
    "type": "boolean",
    "default": true,
    "description": "Whether to convert the answers to a key:value pair (\"FIELD_TITLE\":\"USER_ANSER\") to be easily processable"
  },
  {
    "displayName": "Only Answers",
    "name": "onlyAnswers",
    "type": "boolean",
    "default": true,
    "description": "Whether to return only the answers of the form and not any of the other data"
  }
]', '[]', '[
  {
    "name": "typeformApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "accessToken"
        ]
      }
    },
    "testedBy": "testTypeformTokenAuth"
  },
  {
    "name": "typeformOAuth2Api",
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
]', NULL, 1759383155);
