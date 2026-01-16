-- Node Data Import for Cloudflare D1 (Part 400/525)
-- Generated: 2025-10-03T05:06:11.489Z
-- Nodes 400-400 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.vonage', 'n8n-nodes-base', 'Vonage', 'Consume Vonage API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "sms",
    "options": [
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
    "displayName": "From",
    "name": "from",
    "type": "string",
    "default": "",
    "description": "The name or number the message should be sent from",
    "displayOptions": {
      "show": {
        "resource": [
          "sms"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "To",
    "name": "to",
    "type": "string",
    "default": "",
    "description": "The number that the message should be sent to. Numbers are specified in E.164 format.",
    "displayOptions": {
      "show": {
        "resource": [
          "sms"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The body of the message being sent",
    "displayOptions": {
      "show": {
        "resource": [
          "sms"
        ],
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
        "displayName": "Account Ref",
        "name": "account-ref",
        "type": "string",
        "default": "",
        "description": "An optional string used to identify separate accounts using the SMS endpoint for billing purposes. To use this feature, please email support@nexmo.com."
      },
      {
        "displayName": "Callback",
        "name": "callback",
        "type": "string",
        "default": "",
        "description": "The webhook endpoint the delivery receipt for this sms is sent to. This parameter overrides the webhook endpoint you set in Dashboard."
      },
      {
        "displayName": "Client Ref",
        "name": "client-ref",
        "type": "string",
        "default": "",
        "description": "You can optionally include your own reference of up to 40 characters"
      },
      {
        "displayName": "Message Class",
        "name": "message-class",
        "type": "options",
        "options": [
          {
            "name": "0",
            "value": 0
          },
          {
            "name": "1",
            "value": 1
          },
          {
            "name": "2",
            "value": 2
          },
          {
            "name": "3",
            "value": 3
          }
        ],
        "default": "",
        "description": "The Data Coding Scheme value of the message"
      },
      {
        "displayName": "Protocol ID",
        "name": "protocol-id",
        "type": "string",
        "default": "",
        "description": "The value of the protocol identifier to use. Ensure that the value is aligned with udh."
      },
      {
        "displayName": "Status Report Req",
        "name": "status-report-req",
        "type": "boolean",
        "default": false,
        "description": "Whether to receive a Delivery Receipt"
      },
      {
        "displayName": "TTL (in Minutes)",
        "name": "ttl",
        "type": "number",
        "default": 4320,
        "description": "By default Nexmo attempt delivery for 72 hours"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sms"
        ],
        "operation": [
          "send"
        ]
      }
    }
  }
]', '[
  {
    "operation": "send",
    "name": "Send"
  }
]', '[
  {
    "name": "vonageApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
