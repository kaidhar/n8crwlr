-- Node Data Import for Cloudflare D1 (Part 332/525)
-- Generated: 2025-10-03T05:06:10.964Z
-- Nodes 332-332 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.seaTableTrigger', 'n8n-nodes-base', 'SeaTable Trigger', 'Starts the workflow when SeaTable events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 1, '2', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "newRow",
    "options": [
      {
        "name": "New Row",
        "value": "newRow",
        "description": "Trigger on newly created rows"
      },
      {
        "name": "New or Updated Row",
        "value": "updatedRow",
        "description": "Trigger has recently created or modified rows"
      },
      {
        "name": "New Signature",
        "value": "newAsset",
        "description": "Trigger on new signatures"
      }
    ]
  },
  {
    "displayName": "Table Name",
    "name": "tableName",
    "type": "options",
    "default": "",
    "description": "The name of SeaTable table to access. Choose from the list, or specify the name using an <a href=\"https://docs.n8n.io/code-examples/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getTableNames"
    }
  },
  {
    "displayName": "View Name",
    "name": "viewName",
    "type": "options",
    "default": "",
    "description": "The name of SeaTable view to access. Choose from the list, or specify the name using an <a href=\"https://docs.n8n.io/code-examples/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "event": [
          "newRow",
          "updatedRow"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "tableName"
      ],
      "loadOptionsMethod": "getTableViews"
    }
  },
  {
    "displayName": "Signature Column",
    "name": "assetColumn",
    "type": "options",
    "default": "",
    "description": "Select the digital-signature column that should be tracked. Choose from the list, or specify the name using an <a href=\"https://docs.n8n.io/code-examples/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "newAsset"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "tableName"
      ],
      "loadOptionsMethod": "getSignatureColumns"
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Simplify",
        "name": "simple",
        "type": "boolean",
        "default": true,
        "description": "Whether to return a simplified version of the response instead of the raw data"
      },
      {
        "displayName": "Return Column Names",
        "name": "convert",
        "type": "boolean",
        "default": true,
        "description": "Whether to return the column keys (false) or the column names (true)",
        "displayOptions": {
          "show": {
            "/event": [
              "newRow",
              "updatedRow"
            ]
          }
        }
      }
    ]
  },
  {
    "displayName": "\"Fetch Test Event\" returns max. three items of the last hour.",
    "name": "notice",
    "type": "notice",
    "default": ""
  }
]', '[]', '[
  {
    "name": "seaTableApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
