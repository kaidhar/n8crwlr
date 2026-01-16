-- Node Data Import for Cloudflare D1 (Part 150/525)
-- Generated: 2025-10-03T05:06:09.807Z
-- Nodes 150-150 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleFirebaseRealtimeDatabase', 'n8n-nodes-base', 'Google Cloud Realtime Database', 'Interact with Google Firebase - Realtime Database API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Project Name or ID",
    "name": "projectId",
    "type": "options",
    "default": "",
    "description": "As displayed in firebase console URL. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getProjects"
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Write data to a database",
        "action": "Write data to a database"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete data from a database",
        "action": "Delete data from a database"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a record from a database",
        "action": "Get a record from a database"
      },
      {
        "name": "Push",
        "value": "push",
        "description": "Append to a list of data",
        "action": "Append to a list of data"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update item on a database",
        "action": "Update item in a database"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Object Path",
    "name": "path",
    "type": "string",
    "default": "",
    "description": "Object path on database. Do not append .json.",
    "required": true,
    "displayOptions": {
      "hide": {
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Object Path",
    "name": "path",
    "type": "string",
    "default": "",
    "description": "Object path on database. Do not append .json.",
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Columns / Attributes",
    "name": "attributes",
    "type": "string",
    "default": "",
    "description": "Attributes to save",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create",
          "push",
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Write data to a database"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete data from a database"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a record from a database"
  },
  {
    "operation": "push",
    "name": "Push",
    "description": "Append to a list of data"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update item on a database"
  }
]', '[
  {
    "name": "googleFirebaseRealtimeDatabaseOAuth2Api"
  }
]', '[
  "main"
]', NULL, 1759383151);
