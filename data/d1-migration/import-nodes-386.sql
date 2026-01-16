-- Node Data Import for Cloudflare D1 (Part 386/525)
-- Generated: 2025-10-03T05:06:11.326Z
-- Nodes 386-386 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.twilio', 'n8n-nodes-base', 'Twilio', 'Send SMS and WhatsApp messages or make phone calls', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "sms",
    "options": [
      {
        "name": "Call",
        "value": "call"
      },
      {
        "name": "SMS",
        "value": "sms"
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
        "description": "Send SMS/MMS/WhatsApp message",
        "action": "Send an SMS/MMS/WhatsApp message"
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
    "default": "make",
    "options": [
      {
        "name": "Make",
        "value": "make",
        "action": "Make a call"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "call"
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
    "description": "The number from which to send the message",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "send",
          "make"
        ],
        "resource": [
          "sms",
          "call"
        ]
      }
    }
  },
  {
    "displayName": "To",
    "name": "to",
    "type": "string",
    "default": "",
    "description": "The number to which to send the message",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "send",
          "make"
        ],
        "resource": [
          "sms",
          "call"
        ]
      }
    }
  },
  {
    "displayName": "To Whatsapp",
    "name": "toWhatsapp",
    "type": "boolean",
    "default": false,
    "description": "Whether the message should be sent to WhatsApp",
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
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The message to send",
    "required": true,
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
    "displayName": "Use TwiML",
    "name": "twiml",
    "type": "boolean",
    "default": false,
    "description": "Whether to use the <a href=\"https://www.twilio.com/docs/voice/twiml\">Twilio Markup Language</a> in the message",
    "displayOptions": {
      "show": {
        "operation": [
          "make"
        ],
        "resource": [
          "call"
        ]
      }
    }
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "make"
        ],
        "resource": [
          "call"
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
        "displayName": "Status Callback",
        "name": "statusCallback",
        "type": "string",
        "default": "",
        "description": "Status Callbacks allow you to receive events related to the REST resources managed by Twilio: Rooms, Recordings and Compositions"
      }
    ]
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send SMS/MMS/WhatsApp message"
  }
]', '[
  {
    "name": "twilioApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
