-- Node Data Import for Cloudflare D1 (Part 385/525)
-- Generated: 2025-10-03T05:06:11.321Z
-- Nodes 385-385 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.twake', 'n8n-nodes-base', 'Twake', 'Consume Twake API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "message",
    "options": [
      {
        "name": "Message",
        "value": "message",
        "description": "Send data to the message app"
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
        "description": "Send a message",
        "action": "Send a message"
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
    "displayName": "Channel Name or ID",
    "name": "channelId",
    "type": "options",
    "default": "",
    "description": "Channel''s ID. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "Content",
    "name": "content",
    "type": "string",
    "default": "",
    "description": "Message content",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "send"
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
        "displayName": "Sender Icon",
        "name": "senderIcon",
        "type": "string",
        "default": "",
        "description": "URL of the image/icon"
      },
      {
        "displayName": "Sender Name",
        "name": "senderName",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ]
      }
    }
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send a message"
  }
]', '[
  {
    "name": "twakeCloudApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
