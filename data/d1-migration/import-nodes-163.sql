-- Node Data Import for Cloudflare D1 (Part 163/525)
-- Generated: 2025-10-03T05:06:09.883Z
-- Nodes 163-163 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.gotify', 'n8n-nodes-base', 'Gotify', 'Consume Gotify API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "message",
    "options": [
      {
        "name": "Message",
        "value": "message"
      }
    ],
    "noDataExpression": true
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
        "action": "Create a message"
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a message"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many messages"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The message to send, If using Markdown add the Content Type option",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "create"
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
        "displayName": "Priority",
        "name": "priority",
        "type": "number",
        "default": 1,
        "description": "The priority of the message"
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "The title of the message"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "create"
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
        "displayName": "Content Type",
        "name": "contentType",
        "type": "options",
        "default": "text/plain",
        "description": "The message content type",
        "options": [
          {
            "name": "Plain",
            "value": "text/plain"
          },
          {
            "name": "Markdown",
            "value": "text/markdown"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Message ID",
    "name": "messageId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 20,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create"
  },
  {
    "operation": "delete",
    "name": "Delete"
  },
  {
    "operation": "getAll",
    "name": "Get Many"
  }
]', '[
  {
    "name": "gotifyApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
