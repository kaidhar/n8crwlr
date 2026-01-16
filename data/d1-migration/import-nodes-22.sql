-- Node Data Import for Cloudflare D1 (Part 22/525)
-- Generated: 2025-10-03T05:06:09.029Z
-- Nodes 22-22 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsSns', 'n8n-nodes-base', 'AWS SNS', 'Sends data to AWS SNS', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "publish",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a topic",
        "action": "Create a topic"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a topic",
        "action": "Delete a topic"
      },
      {
        "name": "Publish",
        "value": "publish",
        "description": "Publish a message to a topic",
        "action": "Publish a message to a topic"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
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
        "displayName": "Display Name",
        "name": "displayName",
        "type": "string",
        "default": "",
        "description": "The display name to use for a topic with SMS subscriptions"
      },
      {
        "displayName": "Fifo Topic",
        "name": "fifoTopic",
        "type": "boolean",
        "default": false,
        "description": "Whether the topic you want to create is a FIFO (first-in-first-out) topic"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Topic",
    "name": "topic",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "publish",
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Subject",
    "name": "subject",
    "type": "string",
    "default": "",
    "description": "Subject when the message is delivered to email endpoints",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "publish"
        ]
      }
    }
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The message you want to send",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "publish"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a topic"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a topic"
  },
  {
    "operation": "publish",
    "name": "Publish",
    "description": "Publish a message to a topic"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
