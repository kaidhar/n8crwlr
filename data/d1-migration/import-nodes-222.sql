-- Node Data Import for Cloudflare D1 (Part 222/525)
-- Generated: 2025-10-03T05:06:10.235Z
-- Nodes 222-222 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mailjet', 'n8n-nodes-base', 'Mailjet', 'Consume Mailjet API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "email",
    "options": [
      {
        "name": "Email",
        "value": "email"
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
        "description": "Send a email",
        "action": "Send an email"
      },
      {
        "name": "Send Template",
        "value": "sendTemplate",
        "description": "Send a email template",
        "action": "Send an email template"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "From Email",
    "name": "fromEmail",
    "type": "string",
    "default": "",
    "description": "The title for the email",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "To Email",
    "name": "toEmail",
    "type": "string",
    "default": "",
    "description": "Email address of the recipient. Multiple ones can be separated by comma.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "Subject",
    "name": "subject",
    "type": "string",
    "default": "",
    "description": "Subject line of the email"
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "Plain text message of email",
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "HTML",
    "name": "html",
    "type": "string",
    "default": "",
    "description": "HTML text message of email",
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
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
        "displayName": "Bcc Email",
        "name": "bccEmail",
        "type": "string",
        "description": "Bcc Email address of the recipient. Multiple ones can be separated by comma.",
        "default": ""
      },
      {
        "displayName": "Cc Addresses",
        "name": "ccAddresses",
        "type": "string",
        "description": "Cc Email address of the recipient. Multiple ones can be separated by comma.",
        "default": ""
      },
      {
        "displayName": "From Name",
        "name": "fromName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Priority",
        "name": "priority",
        "type": "number",
        "default": 2
      },
      {
        "displayName": "Reply To",
        "name": "replyTo",
        "type": "string",
        "description": "The reply-to email address. Multiple ones can be separated by comma.",
        "default": ""
      },
      {
        "displayName": "Template Language",
        "name": "templateLanguage",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Track Clicks",
        "name": "trackClicks",
        "type": "options",
        "options": [
          {
            "name": "Account Default",
            "value": "account_default",
            "description": "Use the values specified in the Mailjet account"
          },
          {
            "name": "Disabled",
            "value": "disabled",
            "description": "Disable tracking for this message"
          },
          {
            "name": "Enabled",
            "value": "enabled",
            "description": "Enable tracking for this message"
          }
        ],
        "description": "Enable or disable open tracking on this message",
        "default": "account_default"
      },
      {
        "displayName": "Track Opens",
        "name": "trackOpens",
        "type": "options",
        "options": [
          {
            "name": "Account Default",
            "value": "account_default",
            "description": "Use the values specified in the Mailjet account"
          },
          {
            "name": "Disabled",
            "value": "disabled",
            "description": "Disable tracking for this message"
          },
          {
            "name": "Enabled",
            "value": "enabled",
            "description": "Enable tracking for this message"
          }
        ],
        "description": "Enable or disable open tracking on this message",
        "default": "account_default"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "send"
        ]
      }
    }
  },
  {
    "displayName": "Variables (JSON)",
    "name": "variablesJson",
    "type": "string",
    "default": "",
    "description": "HTML text message of email",
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "send"
        ],
        "jsonParameters": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Variables",
    "name": "variablesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "variablesValues",
        "displayName": "Variable",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "send"
        ],
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "From Email",
    "name": "fromEmail",
    "type": "string",
    "default": "",
    "description": "The title for the email",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "sendTemplate"
        ]
      }
    }
  },
  {
    "displayName": "To Email",
    "name": "toEmail",
    "type": "string",
    "default": "",
    "description": "Email address of the recipient. Multiple ones can be separated by comma.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "sendTemplate"
        ]
      }
    }
  },
  {
    "displayName": "Template Name or ID",
    "name": "templateId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "sendTemplate"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTemplates"
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "sendTemplate"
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
        "displayName": "Bcc Email",
        "name": "bccEmail",
        "type": "string",
        "description": "BCC Recipients of the email separated by ,",
        "default": ""
      },
      {
        "displayName": "Cc Email",
        "name": "ccEmail",
        "type": "string",
        "description": "Cc recipients of the email separated by ,",
        "default": ""
      },
      {
        "displayName": "From Name",
        "name": "fromName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Priority",
        "name": "priority",
        "type": "number",
        "default": 2
      },
      {
        "displayName": "Reply To",
        "name": "replyTo",
        "type": "string",
        "description": "The reply-to email address. Multiple ones can be separated by comma.",
        "default": ""
      },
      {
        "displayName": "Subject",
        "name": "subject",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Template Language",
        "name": "templateLanguage",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Track Clicks",
        "name": "trackClicks",
        "type": "string",
        "description": "Enable or disable open tracking on this message",
        "default": ""
      },
      {
        "displayName": "Track Opens",
        "name": "trackOpens",
        "type": "string",
        "description": "Enable or disable open tracking on this message",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "sendTemplate"
        ]
      }
    }
  },
  {
    "displayName": "Variables",
    "name": "variablesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "variablesValues",
        "displayName": "Variable",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "sendTemplate"
        ],
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Variables (JSON)",
    "name": "variablesJson",
    "type": "string",
    "default": "",
    "description": "HTML text message of email",
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ],
        "operation": [
          "sendTemplate"
        ],
        "jsonParameters": [
          true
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
        "description": "Send a sms",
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
    "description": "Customizable sender name. Should be between 3 and 11 characters in length, only alphanumeric characters are allowed.",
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
    "description": "Message recipient. Should be between 3 and 15 characters in length. The number always starts with a plus sign followed by a country code, followed by the number. Phone numbers are expected to comply with the E.164 format.",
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
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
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
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send a email"
  },
  {
    "operation": "sendTemplate",
    "name": "Send Template",
    "description": "Send a email template"
  }
]', '[
  {
    "name": "mailjetEmailApi",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "email"
        ]
      }
    }
  },
  {
    "name": "mailjetSmsApi",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sms"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383152);
