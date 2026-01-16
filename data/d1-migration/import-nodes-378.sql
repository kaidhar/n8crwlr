-- Node Data Import for Cloudflare D1 (Part 378/525)
-- Generated: 2025-10-03T05:06:11.276Z
-- Nodes 378-378 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.timescaleDb', 'n8n-nodes-base', 'TimescaleDB', 'Add and update data in TimescaleDB', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "insert",
    "options": [
      {
        "name": "Execute Query",
        "value": "executeQuery",
        "description": "Execute an SQL query",
        "action": "Execute a SQL query"
      },
      {
        "name": "Insert",
        "value": "insert",
        "description": "Insert rows in database",
        "action": "Insert rows in database"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update rows in database",
        "action": "Update rows in database"
      }
    ]
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "",
    "description": "The SQL query to execute. You can use n8n expressions or $1 and $2 in conjunction with query parameters.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "executeQuery"
        ]
      }
    },
    "typeOptions": {
      "editor": "sqlEditor",
      "sqlDialect": "PostgreSQL"
    },
    "noDataExpression": true
  },
  {
    "displayName": "Schema",
    "name": "schema",
    "type": "string",
    "default": "public",
    "description": "Name of the schema the table belongs to",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "Table",
    "name": "table",
    "type": "string",
    "default": "",
    "description": "Name of the table in which to insert data to",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "insert"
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
    "displayOptions": {
      "show": {
        "operation": [
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "Schema",
    "name": "schema",
    "type": "string",
    "default": "public",
    "description": "Name of the schema the table belongs to",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Table",
    "name": "table",
    "type": "string",
    "default": "",
    "description": "Name of the table in which to update data in",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Update Key",
    "name": "updateKey",
    "type": "string",
    "default": "id",
    "description": "Name of the property which decides which rows in the database should be updated. Normally that would be \"id\".",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the properties which should used as columns for rows to update",
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Return Fields",
    "name": "returnFields",
    "type": "string",
    "default": "*",
    "description": "Comma-separated list of the fields that the operation will return",
    "displayOptions": {
      "show": {
        "operation": [
          "insert",
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Mode",
        "name": "mode",
        "type": "options",
        "options": [
          {
            "name": "Independently",
            "value": "independently",
            "description": "Execute each query independently"
          },
          {
            "name": "Multiple Queries",
            "value": "multiple",
            "description": "<b>Default</b>. Sends multiple queries at once to database."
          },
          {
            "name": "Transaction",
            "value": "transaction",
            "description": "Executes all queries in a single transaction"
          }
        ],
        "default": "multiple",
        "description": "The way queries should be sent to database. Can be used in conjunction with <b>Continue on Fail</b>. See <a href=\"https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.timescaledb/\">the docs</a> for more examples"
      },
      {
        "displayName": "Query Parameters",
        "name": "queryParams",
        "type": "string",
        "displayOptions": {
          "show": {
            "/operation": [
              "executeQuery"
            ]
          }
        },
        "default": "",
        "placeholder": "quantity,price",
        "description": "Comma-separated list of properties which should be used as query parameters"
      }
    ]
  }
]', '[
  {
    "operation": "executeQuery",
    "name": "Execute Query",
    "description": "Execute an SQL query"
  },
  {
    "operation": "insert",
    "name": "Insert",
    "description": "Insert rows in database"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update rows in database"
  }
]', '[
  {
    "name": "timescaleDb",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
