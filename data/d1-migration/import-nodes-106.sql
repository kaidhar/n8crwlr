-- Node Data Import for Cloudflare D1 (Part 106/525)
-- Generated: 2025-10-03T05:06:09.482Z
-- Nodes 106-106 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.executionData', 'n8n-nodes-base', 'Execution Data', 'Add execution data for search', 'input', 'programmatic', 0, 0, NULL, 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Save important data using this node. It will be displayed on each execution for easy reference and you can filter by it.<br />Filtering is available on Pro and Enterprise plans. <a href=''https://n8n.io/pricing/'' target=''_blank''>More Info</a>",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "save",
    "options": [
      {
        "name": "Save Highlight Data (for Search/review)",
        "value": "save",
        "action": "Save Highlight Data (for search/review)"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Data to Save",
    "name": "dataToSave",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Values",
        "name": "values",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": "",
            "placeholder": "e.g. myKey",
            "requiresDataPath": "single"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "placeholder": "e.g. myValue"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "save"
        ]
      }
    },
    "typeOptions": {
      "multipleValueButtonText": "Add Saved Field",
      "multipleValues": true
    }
  }
]', '[
  {
    "operation": "save",
    "name": "Save Highlight Data (for Search/review)"
  }
]', '[]', '[
  "main"
]', NULL, 1759383150);
