-- Node Data Import for Cloudflare D1 (Part 265/525)
-- Generated: 2025-10-03T05:06:10.494Z
-- Nodes 265-265 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.netlifyTrigger', 'n8n-nodes-base', 'Netlify Trigger', 'Handle netlify events via webhooks', 'trigger', 'programmatic', 1, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "Select the Site ID. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Deploy Building",
        "value": "deployBuilding"
      },
      {
        "name": "Deploy Failed",
        "value": "deployFailed"
      },
      {
        "name": "Deploy Created",
        "value": "deployCreated"
      },
      {
        "name": "Form Submitted",
        "value": "submissionCreated"
      }
    ],
    "required": true
  },
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Select a form. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "submissionCreated"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getForms"
    }
  },
  {
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "event": [
          "submissionCreated"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "netlifyApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
