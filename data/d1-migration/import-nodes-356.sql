-- Node Data Import for Cloudflare D1 (Part 356/525)
-- Generated: 2025-10-03T05:06:11.152Z
-- Nodes 356-356 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.stackby', 'n8n-nodes-base', 'Stackby', 'Read, write, and delete data in Stackby', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "append",
    "options": [
      {
        "name": "Append",
        "value": "append"
      },
      {
        "name": "Delete",
        "value": "delete"
      },
      {
        "name": "List",
        "value": "list"
      },
      {
        "name": "Read",
        "value": "read"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Stack ID",
    "name": "stackId",
    "type": "string",
    "default": "",
    "description": "The ID of the stack to access",
    "required": true
  },
  {
    "displayName": "Table",
    "name": "table",
    "type": "string",
    "default": "",
    "description": "Enter Table Name",
    "required": true
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "ID of the record to return",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "read",
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": true,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "operation": [
          "list"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 1000,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "list"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 1000
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "View",
        "name": "view",
        "type": "string",
        "default": "",
        "placeholder": "All Stories",
        "description": "The name or ID of a view in the Stories table. If set, only the records in that view will be returned. The records will be sorted according to the order of the view."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "list"
        ]
      }
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the properties which should used as columns for the new rows",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "append"
        ]
      }
    }
  }
]', '[
  {
    "operation": "append",
    "name": "Append"
  },
  {
    "operation": "delete",
    "name": "Delete"
  },
  {
    "operation": "list",
    "name": "List"
  },
  {
    "operation": "read",
    "name": "Read"
  }
]', '[
  {
    "name": "stackbyApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
