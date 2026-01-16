-- Node Data Import for Cloudflare D1 (Part 307/525)
-- Generated: 2025-10-03T05:06:10.800Z
-- Nodes 307-307 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.questDb', 'n8n-nodes-base', 'QuestDB', 'Get, add and update data in QuestDB', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "insert",
    "options": [
      {
        "name": "Execute Query",
        "value": "executeQuery",
        "description": "Executes a SQL query",
        "action": "Execute a SQL query"
      },
      {
        "name": "Insert",
        "value": "insert",
        "description": "Insert rows in database",
        "action": "Insert rows in database"
      }
    ],
    "noDataExpression": true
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
    "type": "hidden",
    "default": "",
    "description": "Name of the schema the table belongs to",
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
    "displayName": "Return Fields",
    "name": "returnFields",
    "type": "string",
    "default": "*",
    "description": "Comma-separated list of the fields that the operation will return",
    "displayOptions": {
      "show": {
        "operation": [
          "insert"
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
            "name": "Transaction",
            "value": "transaction",
            "description": "Executes all queries in a single transaction"
          }
        ],
        "default": "independently",
        "description": "The way queries should be sent to database. Can be used in conjunction with <b>Continue on Fail</b>. See <a href=\"https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.questdb/\">the docs</a> for more examples."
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
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "executeQuery"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "hidden",
    "default": {},
    "displayOptions": {
      "show": {
        "operation": [
          "insert"
        ]
      }
    }
  }
]', '[
  {
    "operation": "executeQuery",
    "name": "Execute Query",
    "description": "Executes a SQL query"
  },
  {
    "operation": "insert",
    "name": "Insert",
    "description": "Insert rows in database"
  }
]', '[
  {
    "name": "questDb",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
