-- Node Data Import for Cloudflare D1 (Part 306/525)
-- Generated: 2025-10-03T05:06:10.796Z
-- Nodes 306-306 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.pushover', 'n8n-nodes-base', 'Pushover', 'Consume Pushover API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "message",
    "options": [
      {
        "name": "Message",
        "value": "message"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "push",
    "options": [
      {
        "name": "Push",
        "value": "push",
        "action": "Push a message"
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
    "displayName": "User Key",
    "name": "userKey",
    "type": "string",
    "default": "",
    "description": "The user/group key (not e-mail address) of your user (or you), viewable when logged into the <a href=\"https://pushover.net/\">dashboard</a> (often referred to as <code>USER_KEY</code> in the <a href=\"https://support.pushover.net/i44-example-code-and-pushover-libraries\">libraries</a> and code examples)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "push"
        ]
      }
    }
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "Your message",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "push"
        ]
      }
    }
  },
  {
    "displayName": "Priority",
    "name": "priority",
    "type": "options",
    "default": -2,
    "description": "Send as -2 to generate no notification/alert, -1 to always send as a quiet notification, 1 to display as high-priority and bypass the user''s quiet hours, or 2 to also require confirmation from the user",
    "options": [
      {
        "name": "Lowest Priority",
        "value": -2
      },
      {
        "name": "Low Priority",
        "value": -1
      },
      {
        "name": "Normal Priority",
        "value": 0
      },
      {
        "name": "High Priority",
        "value": 1
      },
      {
        "name": "Emergency Priority",
        "value": 2
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "push"
        ]
      }
    }
  },
  {
    "displayName": "Retry (Seconds)",
    "name": "retry",
    "type": "number",
    "default": 30,
    "description": "Specifies how often (in seconds) the Pushover servers will send the same notification to the user. This parameter must have a value of at least 30 seconds between retries.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "push"
        ],
        "priority": [
          2
        ]
      }
    },
    "typeOptions": {
      "minValue": 0
    }
  },
  {
    "displayName": "Expire (Seconds)",
    "name": "expire",
    "type": "number",
    "default": 30,
    "description": "Specifies how many seconds your notification will continue to be retried for (every retry seconds)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "push"
        ],
        "priority": [
          2
        ]
      }
    },
    "typeOptions": {
      "minValue": 0,
      "maxValue": 10800
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Attachment",
        "name": "attachmentsUi",
        "placeholder": "Add Attachments",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": false
        },
        "options": [
          {
            "name": "attachmentsValues",
            "displayName": "Attachment Property",
            "values": [
              {
                "displayName": "Input Binary Field",
                "name": "binaryPropertyName",
                "type": "string",
                "default": "",
                "placeholder": "data",
                "hint": "The name of the input binary field containing the file which should be added to email as attachment"
              }
            ]
          }
        ],
        "default": {}
      },
      {
        "displayName": "Device",
        "name": "device",
        "type": "string",
        "default": "",
        "description": "Your user''s device name to send the message directly to that device, rather than all of the user''s devices (multiple devices may be separated by a comma)"
      },
      {
        "displayName": "HTML Formatting",
        "name": "html",
        "type": "boolean",
        "default": false,
        "description": "Whether to enable messages formatting with HTML tags"
      },
      {
        "displayName": "Sound Name or ID",
        "name": "sound",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getSounds"
        },
        "default": "",
        "description": "The name of one of the sounds supported by device clients to override the user''s default sound choice. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "description": "A Unix timestamp of your message''s date and time to display to the user, rather than the time your message is received by our API"
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Your message''s title, otherwise your app''s name is used"
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "description": "A Unix timestamp of your message''s date and time to display to the user, rather than the time your message is received by our API"
      },
      {
        "displayName": "URL",
        "name": "url",
        "type": "string",
        "default": "",
        "description": "A supplementary URL to show with your message"
      },
      {
        "displayName": "URL Title",
        "name": "url_title",
        "type": "string",
        "default": "",
        "description": "A title for your supplementary URL, otherwise just the URL is shown"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "push"
        ]
      }
    }
  }
]', '[
  {
    "operation": "push",
    "name": "Push"
  }
]', '[
  {
    "name": "pushoverApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
