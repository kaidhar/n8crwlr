-- Node Data Import for Cloudflare D1 (Part 207/525)
-- Generated: 2025-10-03T05:06:10.151Z
-- Nodes 207-207 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.line', 'n8n-nodes-base', 'Line', 'Consume Line API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "End of service: LINE Notify will be discontinued from April 1st 2025, You can find more information <a href=\"https://notify-bot.line.me/closing-announce\" target=\"_blank\">here</a>",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "notification",
    "options": [
      {
        "name": "Notification",
        "value": "notification"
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
        "description": "Sends notifications to users or groups",
        "action": "Send a notification"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "notification"
        ]
      }
    },
    "noDataExpression": true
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
          "send"
        ],
        "resource": [
          "notification"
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
        "displayName": "Image",
        "name": "imageUi",
        "placeholder": "Add Image",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": false
        },
        "default": {},
        "options": [
          {
            "name": "imageValue",
            "displayName": "Image",
            "values": [
              {
                "displayName": "Binary File",
                "name": "binaryData",
                "type": "boolean",
                "default": false
              },
              {
                "displayName": "Image Full Size",
                "name": "imageFullsize",
                "type": "string",
                "default": "",
                "displayOptions": {
                  "show": {
                    "binaryData": [
                      false
                    ]
                  }
                },
                "description": "HTTP/HTTPS URL. Maximum size of 2048×2048px JPEG."
              },
              {
                "displayName": "Image Thumbnail",
                "name": "imageThumbnail",
                "type": "string",
                "displayOptions": {
                  "show": {
                    "binaryData": [
                      false
                    ]
                  }
                },
                "default": "",
                "description": "HTTP/HTTPS URL. Maximum size of 240×240px JPEG."
              },
              {
                "displayName": "Input Binary Field",
                "name": "binaryProperty",
                "type": "string",
                "displayOptions": {
                  "show": {
                    "binaryData": [
                      true
                    ]
                  }
                },
                "default": "data",
                "hint": "The name of the input binary field containing the file to be written"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Notification Disabled",
        "name": "notificationDisabled",
        "type": "boolean",
        "default": false,
        "description": "<p>true: The user doesn''t receive a push notification when the message is sent.</p><p>false: The user receives a push notification when the message is sent</p>"
      },
      {
        "displayName": "Sticker",
        "name": "stickerUi",
        "placeholder": "Add Sticker",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": false
        },
        "default": {},
        "options": [
          {
            "name": "stickerValue",
            "displayName": "Sticker",
            "values": [
              {
                "displayName": "Sticker ID",
                "name": "stickerId",
                "type": "number",
                "default": ""
              },
              {
                "displayName": "Sticker Package ID",
                "name": "stickerPackageId",
                "type": "number",
                "default": "",
                "description": "Package ID"
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "notification"
        ]
      }
    }
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Sends notifications to users or groups"
  }
]', '[
  {
    "name": "lineNotifyOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "notification"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383152);
