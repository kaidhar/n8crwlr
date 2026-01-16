-- Node Data Import for Cloudflare D1 (Part 304/525)
-- Generated: 2025-10-03T05:06:10.778Z
-- Nodes 304-304 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.pushcut', 'n8n-nodes-base', 'Pushcut', 'Consume Pushcut API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "notification",
    "options": [
      {
        "name": "Notification",
        "value": "notification"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "send",
    "options": [
      {
        "name": "Send",
        "value": "send",
        "description": "Send a notification",
        "action": "Send a notification"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "notification"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Notification Name or ID",
    "name": "notificationName",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "notification"
        ],
        "operation": [
          "send"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getNotifications"
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Device Names or IDs",
        "name": "devices",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getDevices"
        },
        "default": [],
        "description": "List of devices this notification is sent to. (default is all devices). Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Input",
        "name": "input",
        "type": "string",
        "default": "",
        "description": "Value that is passed as input to the notification action"
      },
      {
        "displayName": "Text",
        "name": "text",
        "type": "string",
        "default": "",
        "description": "Text that is used instead of the one defined in the app"
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Title that is used instead of the one defined in the app"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "notification"
        ]
      }
    }
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send a notification"
  }
]', '[
  {
    "name": "pushcutApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
