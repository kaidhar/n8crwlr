-- Node Data Import for Cloudflare D1 (Part 348/525)
-- Generated: 2025-10-03T05:06:11.103Z
-- Nodes 348-348 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.snowflake', 'n8n-nodes-base', 'Snowflake', 'Get, add and update data in Snowflake', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "",
    "description": "The SQL query to execute",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "executeQuery"
        ]
      }
    },
    "typeOptions": {
      "editor": "sqlEditor"
    },
    "noDataExpression": true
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
    "name": "snowflake",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
