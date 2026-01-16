-- Node Data Import for Cloudflare D1 (Part 358/525)
-- Generated: 2025-10-03T05:06:11.162Z
-- Nodes 358-358 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.stopAndError', 'n8n-nodes-base', 'Stop and Error', 'Throw an error in the workflow', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Error Type",
    "name": "errorType",
    "type": "options",
    "default": "errorMessage",
    "description": "Type of error to throw",
    "options": [
      {
        "name": "Error Message",
        "value": "errorMessage"
      },
      {
        "name": "Error Object",
        "value": "errorObject"
      }
    ]
  },
  {
    "displayName": "Error Message",
    "name": "errorMessage",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "errorType": [
          "errorMessage"
        ]
      }
    }
  },
  {
    "displayName": "Error Object",
    "name": "errorObject",
    "type": "json",
    "default": "",
    "description": "Object containing error properties",
    "required": true,
    "displayOptions": {
      "show": {
        "errorType": [
          "errorObject"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  }
]', '[]', '[]', '[]', NULL, 1759383155);
