-- Node Data Import for Cloudflare D1 (Part 478/525)
-- Generated: 2025-10-03T05:06:12.426Z
-- Nodes 478-478 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.memoryPostgresChat', '@n8n/n8n-nodes-langchain', 'Postgres Chat Memory', 'Stores the chat history in Postgres table.', 'transform', 'programmatic', 1, 1, 'ai_memory', 0, 0, 1, '1.3', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Session ID",
    "name": "sessionIdType",
    "type": "options",
    "default": "fromInput",
    "options": [
      {
        "name": "Connected Chat Trigger Node",
        "value": "fromInput",
        "description": "Looks for an input field called ''sessionId'' that is coming from a directly connected Chat Trigger"
      },
      {
        "name": "Define below",
        "value": "customKey",
        "description": "Use an expression to reference data in previous nodes or enter static text"
      }
    ]
  },
  {
    "displayName": "Session Key From Previous Node",
    "name": "sessionKey",
    "type": "string",
    "default": "={{ $json.sessionId }}",
    "displayOptions": {
      "show": {
        "sessionIdType": [
          "fromInput"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 1.2
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Key",
    "name": "sessionKey",
    "type": "string",
    "default": "",
    "description": "The key to use to store session ID in the memory",
    "displayOptions": {
      "show": {
        "sessionIdType": [
          "customKey"
        ]
      }
    }
  },
  {
    "displayName": "Table Name",
    "name": "tableName",
    "type": "string",
    "default": "n8n_chat_histories",
    "description": "The table name to store the chat history in. If table does not exist, it will be created."
  },
  {
    "displayName": "Context Window Length",
    "name": "contextWindowLength",
    "type": "number",
    "default": 5,
    "displayOptions": {
      "hide": {
        "@version": [
          {
            "_cnd": {
              "lt": 1.1
            }
          }
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "postgres",
    "required": true,
    "testedBy": "postgresConnectionTest"
  }
]', '[
  "ai_memory"
]', '[
  "Memory"
]', 1759383157);
