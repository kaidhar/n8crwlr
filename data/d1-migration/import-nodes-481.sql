-- Node Data Import for Cloudflare D1 (Part 481/525)
-- Generated: 2025-10-03T05:06:12.441Z
-- Nodes 481-481 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.memoryManager', '@n8n/n8n-nodes-langchain', 'Chat Memory Manager', 'Manage chat messages memory and use it in the workflow', 'transform', 'programmatic', 1, 1, 'ai_memory', 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Operation Mode",
    "name": "mode",
    "type": "options",
    "default": "load",
    "options": [
      {
        "name": "Get Many Messages",
        "description": "Retrieve chat messages from connected memory",
        "value": "load"
      },
      {
        "name": "Insert Messages",
        "description": "Insert chat messages into connected memory",
        "value": "insert"
      },
      {
        "name": "Delete Messages",
        "description": "Delete chat messages from connected memory",
        "value": "delete"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Insert Mode",
    "name": "insertMode",
    "type": "options",
    "default": "insert",
    "description": "Choose how new messages are inserted into the memory",
    "options": [
      {
        "name": "Insert Messages",
        "value": "insert",
        "description": "Add messages alongside existing ones"
      },
      {
        "name": "Override All Messages",
        "value": "override",
        "description": "Replace the current memory with new messages"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "insert"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Delete Mode",
    "name": "deleteMode",
    "type": "options",
    "default": "lastN",
    "description": "How messages are deleted from memory",
    "options": [
      {
        "name": "Last N",
        "value": "lastN",
        "description": "Delete the last N messages"
      },
      {
        "name": "All Messages",
        "value": "all",
        "description": "Clear all messages from memory"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "delete"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Chat Messages",
    "name": "messages",
    "type": "fixedCollection",
    "default": {},
    "description": "Chat messages to insert into memory",
    "options": [
      {
        "name": "messageValues",
        "displayName": "Message",
        "values": [
          {
            "displayName": "Type Name or ID",
            "name": "type",
            "type": "options",
            "options": [
              {
                "name": "AI",
                "value": "ai"
              },
              {
                "name": "System",
                "value": "system"
              },
              {
                "name": "User",
                "value": "user"
              }
            ],
            "default": "system"
          },
          {
            "displayName": "Message",
            "name": "message",
            "type": "string",
            "required": true,
            "default": ""
          },
          {
            "displayName": "Hide Message in Chat",
            "name": "hideFromUI",
            "type": "boolean",
            "required": true,
            "default": false,
            "description": "Whether to hide the message from the chat UI"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "insert"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Messages Count",
    "name": "lastMessagesCount",
    "type": "number",
    "default": 2,
    "description": "The amount of last messages to delete",
    "displayOptions": {
      "show": {
        "mode": [
          "delete"
        ],
        "deleteMode": [
          "lastN"
        ]
      }
    }
  },
  {
    "displayName": "Simplify Output",
    "name": "simplifyOutput",
    "type": "boolean",
    "default": true,
    "description": "Whether to simplify the output to only include the sender and the text",
    "displayOptions": {
      "show": {
        "mode": [
          "load"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Group Messages",
        "name": "groupMessages",
        "type": "boolean",
        "default": true,
        "description": "Whether to group messages into a single item or return each message as a separate item"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "load"
        ]
      }
    }
  }
]', '[]', '[]', '[
  {
    "displayName": "",
    "type": "main"
  }
]', NULL, 1759383157);
