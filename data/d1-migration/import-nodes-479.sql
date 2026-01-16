-- Node Data Import for Cloudflare D1 (Part 479/525)
-- Generated: 2025-10-03T05:06:12.431Z
-- Nodes 479-479 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.memoryMongoDbChat', '@n8n/n8n-nodes-langchain', 'MongoDB Chat Memory', 'Stores the chat history in MongoDB collection.', 'transform', 'programmatic', 1, 1, 'ai_memory', 0, 0, 1, '1', NULL, '[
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
              "gte": 1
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
    "displayName": "Collection Name",
    "name": "collectionName",
    "type": "string",
    "default": "n8n_chat_histories",
    "description": "The collection name to store the chat history in. If collection does not exist, it will be created."
  },
  {
    "displayName": "Database Name",
    "name": "databaseName",
    "type": "string",
    "default": "",
    "description": "The database name to store the chat history in. If not provided, the database from credentials will be used."
  },
  {
    "displayName": "Context Window Length",
    "name": "contextWindowLength",
    "type": "number",
    "default": 5
  }
]', '[]', '[
  {
    "name": "mongoDb",
    "required": true
  }
]', '[
  "ai_memory"
]', '[
  "Memory"
]', 1759383157);
