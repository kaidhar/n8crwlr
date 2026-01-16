-- Node Data Import for Cloudflare D1 (Part 216/525)
-- Generated: 2025-10-03T05:06:10.206Z
-- Nodes 216-216 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mailcheck', 'n8n-nodes-base', 'Mailcheck', 'Consume Mailcheck API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "email",
    "options": [
      {
        "name": "Email",
        "value": "email"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "check",
    "options": [
      {
        "name": "Check",
        "value": "check",
        "action": "Check an email"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "Email address to check",
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "check"
        ]
      }
    }
  }
]', '[
  {
    "operation": "check",
    "name": "Check"
  }
]', '[
  {
    "name": "mailcheckApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
