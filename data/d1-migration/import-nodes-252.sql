-- Node Data Import for Cloudflare D1 (Part 252/525)
-- Generated: 2025-10-03T05:06:10.420Z
-- Nodes 252-252 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mocean', 'n8n-nodes-base', 'Mocean', 'Send SMS and voice messages via Mocean', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "sms",
    "options": [
      {
        "name": "SMS",
        "value": "sms"
      },
      {
        "name": "Voice",
        "value": "voice"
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
        "description": "Send SMS/Voice message",
        "action": "Send an SMS"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sms",
          "voice"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "From",
    "name": "from",
    "type": "string",
    "default": "",
    "description": "Number to which to send the message",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "sms",
          "voice"
        ]
      }
    }
  },
  {
    "displayName": "To",
    "name": "to",
    "type": "string",
    "default": "",
    "description": "Number from which to send the message",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "sms",
          "voice"
        ]
      }
    }
  },
  {
    "displayName": "Language",
    "name": "language",
    "type": "options",
    "default": "en-US",
    "options": [
      {
        "name": "Chinese Mandarin (China)",
        "value": "cmn-CN"
      },
      {
        "name": "English (United Kingdom)",
        "value": "en-GB"
      },
      {
        "name": "English (United States)",
        "value": "en-US"
      },
      {
        "name": "Japanese (Japan)",
        "value": "ja-JP"
      },
      {
        "name": "Korean (Korea)",
        "value": "ko-KR"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "voice"
        ]
      }
    }
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "Message to send",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "sms",
          "voice"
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
        "displayName": "Delivery Report URL",
        "name": "dlrUrl",
        "type": "string",
        "default": "",
        "placeholder": ""
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "sms"
        ]
      }
    }
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send SMS/Voice message"
  }
]', '[
  {
    "name": "moceanApi",
    "required": true,
    "testedBy": "moceanApiTest"
  }
]', '[
  "main"
]', NULL, 1759383153);
