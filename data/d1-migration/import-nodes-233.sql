-- Node Data Import for Cloudflare D1 (Part 233/525)
-- Generated: 2025-10-03T05:06:10.293Z
-- Nodes 233-233 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.messageBird', 'n8n-nodes-base', 'MessageBird', 'Sends SMS via MessageBird', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
        "name": "Balance",
        "value": "balance"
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
        "description": "Send text messages (SMS)",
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
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get the balance",
        "action": "Get the current balance"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "balance"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "From",
    "name": "originator",
    "type": "string",
    "default": "",
    "description": "The number from which to send the message",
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
    "displayName": "To",
    "name": "recipients",
    "type": "string",
    "default": "",
    "description": "All recipients separated by commas",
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
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The message to be send",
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Created Date-Time",
        "name": "createdDatetime",
        "type": "dateTime",
        "default": "",
        "description": "The date and time of the creation of the message in RFC3339 format (Y-m-dTH:i:sP)"
      },
      {
        "displayName": "Datacoding",
        "name": "datacoding",
        "type": "options",
        "options": [
          {
            "name": "Auto",
            "value": "auto"
          },
          {
            "name": "Plain",
            "value": "plain"
          },
          {
            "name": "Unicode",
            "value": "unicode"
          }
        ],
        "default": "",
        "description": "Using unicode will limit the maximum number of characters to 70 instead of 160"
      },
      {
        "displayName": "Gateway",
        "name": "gateway",
        "type": "number",
        "default": "",
        "description": "The SMS route that is used to send the message"
      },
      {
        "displayName": "Group IDs",
        "name": "groupIds",
        "placeholder": "1,2",
        "type": "string",
        "default": "",
        "description": "Group IDs separated by commas, If provided recipients can be omitted"
      },
      {
        "displayName": "Message Type",
        "name": "mclass",
        "type": "options",
        "placeholder": "Permissible values from 0-3",
        "options": [
          {
            "name": "Flash",
            "value": 1
          },
          {
            "name": "Normal",
            "value": 0
          }
        ],
        "default": 1,
        "description": "Indicated the message type. 1 is a normal message, 0 is a flash message."
      },
      {
        "displayName": "Reference",
        "name": "reference",
        "type": "string",
        "default": "",
        "description": "A client reference"
      },
      {
        "displayName": "Report Url",
        "name": "reportUrl",
        "type": "string",
        "default": "",
        "description": "The status report URL to be used on a per-message basis. Reference is required for a status report webhook to be sent."
      },
      {
        "displayName": "Scheduled Date-Time",
        "name": "scheduledDatetime",
        "type": "dateTime",
        "default": "",
        "description": "The scheduled date and time of the message in RFC3339 format (Y-m-dTH:i:sP)"
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "options": [
          {
            "name": "Binary",
            "value": "binary"
          },
          {
            "name": "Flash",
            "value": "flash"
          },
          {
            "name": "SMS",
            "value": "sms"
          }
        ],
        "default": "",
        "description": "The type of message. Values can be: sms, binary, or flash."
      },
      {
        "displayName": "Type Details",
        "name": "typeDetails",
        "type": "string",
        "default": "",
        "description": "A hash with extra information. Is only used when a binary message is sent."
      },
      {
        "displayName": "Validity",
        "name": "validity",
        "type": "number",
        "default": 1,
        "typeOptions": {
          "minValue": 1
        },
        "description": "The amount of seconds that the message is valid"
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
    "description": "Send text messages (SMS)"
  }
]', '[
  {
    "name": "messageBirdApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
