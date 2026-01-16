-- Node Data Import for Cloudflare D1 (Part 398/525)
-- Generated: 2025-10-03T05:06:11.442Z
-- Nodes 398-398 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.venafiTlsProtectCloudTrigger', 'n8n-nodes-base', 'Venafi TLS Protect Cloud Trigger', 'Starts the workflow when Venafi events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": [],
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getActivityTypes"
    },
    "noDataExpression": true
  },
  {
    "displayName": "Trigger On",
    "name": "triggerOn",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getActivitySubTypes",
      "loadOptionsDependsOn": [
        "resource"
      ]
    }
  }
]', '[]', '[
  {
    "name": "venafiTlsProtectCloudApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
