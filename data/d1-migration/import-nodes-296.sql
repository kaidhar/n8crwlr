-- Node Data Import for Cloudflare D1 (Part 296/525)
-- Generated: 2025-10-03T05:06:10.720Z
-- Nodes 296-296 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.plivo', 'n8n-nodes-base', 'Plivo', 'Send SMS/MMS messages or make phone calls', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
        "name": "MMS",
        "value": "mms"
      },
      {
        "name": "SMS",
        "value": "sms"
      }
    ],
    "required": true,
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
        "description": "Send an SMS message",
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
    "description": "Plivo Number to send the SMS from",
    "required": true,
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
    "description": "Phone number to send the message to",
    "required": true,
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
    "description": "Message to send",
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "send",
    "options": [
      {
        "name": "Send",
        "value": "send",
        "description": "Send an MMS message (US/Canada only)",
        "action": "Send an MMS"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "mms"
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
    "description": "Plivo Number to send the MMS from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "mms"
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
    "description": "Phone number to send the MMS to",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "mms"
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
    "displayOptions": {
      "show": {
        "resource": [
          "mms"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "Media URLs",
    "name": "media_urls",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of media URLs of the files from your file server",
    "displayOptions": {
      "show": {
        "resource": [
          "mms"
        ],
        "operation": [
          "send"
        ]
      }
    }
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
        "description": "Make a voice call",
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
    "description": "Caller ID for the call to make",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "call"
        ],
        "operation": [
          "make"
        ]
      }
    }
  },
  {
    "displayName": "To",
    "name": "to",
    "type": "string",
    "default": "",
    "description": "Phone number to make the call to",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "call"
        ],
        "operation": [
          "make"
        ]
      }
    }
  },
  {
    "displayName": "Answer Method",
    "name": "answer_method",
    "type": "options",
    "default": "POST",
    "description": "HTTP verb to be used when invoking the Answer URL",
    "options": [
      {
        "name": "GET",
        "value": "GET"
      },
      {
        "name": "POST",
        "value": "POST"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "call"
        ],
        "operation": [
          "make"
        ]
      }
    }
  },
  {
    "displayName": "Answer URL",
    "name": "answer_url",
    "type": "string",
    "default": "",
    "description": "URL to be invoked by Plivo once the call is answered. It should return the XML to handle the call once answered.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "call"
        ],
        "operation": [
          "make"
        ]
      }
    }
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send an SMS message"
  }
]', '[
  {
    "name": "plivoApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
