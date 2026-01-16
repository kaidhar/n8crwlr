-- Node Data Import for Cloudflare D1 (Part 347/525)
-- Generated: 2025-10-03T05:06:11.096Z
-- Nodes 347-347 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.sms77', 'n8n-nodes-base', 'seven', 'Send SMS and make text-to-speech calls', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
        "name": "Voice Call",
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
        "description": "Send SMS",
        "action": "Send an SMS"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sms"
        ]
      }
    },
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
        "description": "Converts text to voice and calls a given number",
        "action": "Convert text to voice"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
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
    "description": "The caller ID displayed in the receivers display. Max 16 numeric or 11 alphanumeric characters.",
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
  },
  {
    "displayName": "To",
    "name": "to",
    "type": "string",
    "default": "",
    "description": "The number of your recipient(s) separated by comma. Can be regular numbers or contact/groups from seven.",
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
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The message to send. Max. 1520 characters",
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
        "displayName": "Delay",
        "name": "delay",
        "type": "dateTime",
        "default": "",
        "description": "Pick a date for time delayed dispatch"
      },
      {
        "displayName": "Foreign ID",
        "name": "foreign_id",
        "type": "string",
        "default": "",
        "placeholder": "MyCustomForeignID",
        "description": "Custom foreign ID returned in DLR callbacks"
      },
      {
        "displayName": "Flash",
        "name": "flash",
        "type": "boolean",
        "default": false,
        "description": "Send as flash message being displayed directly the receiver''s display"
      },
      {
        "displayName": "Label",
        "name": "label",
        "type": "string",
        "default": "",
        "placeholder": "MyCustomLabel",
        "description": "Custom label used to group analytics"
      },
      {
        "displayName": "Performance Tracking",
        "name": "performance_tracking",
        "type": "boolean",
        "default": false,
        "description": "Whether to enable performance tracking for URLs found in the message text"
      },
      {
        "displayName": "TTL",
        "name": "ttl",
        "type": "number",
        "default": 2880,
        "typeOptions": {
          "minValue": 1
        },
        "description": "Custom time to live specifying the validity period of a message in minutes"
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
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "From",
        "name": "from",
        "type": "string",
        "default": "",
        "placeholder": "+4901234567890",
        "description": "The caller ID. Please use only verified sender IDs, one of your virtual inbound numbers or one of our shared virtual numbers."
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
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send SMS"
  }
]', '[
  {
    "name": "sms77Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
