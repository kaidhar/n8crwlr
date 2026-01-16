-- Node Data Import for Cloudflare D1 (Part 322/525)
-- Generated: 2025-10-03T05:06:10.900Z
-- Nodes 322-322 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.rocketchat', 'n8n-nodes-base', 'RocketChat', 'Consume RocketChat API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "chat",
    "options": [
      {
        "name": "Chat",
        "value": "chat"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "postMessage",
    "options": [
      {
        "name": "Post Message",
        "value": "postMessage",
        "description": "Post a message to a channel or a direct message",
        "action": "Post a message"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "chat"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Channel",
    "name": "channel",
    "type": "string",
    "default": "",
    "description": "The channel name with the prefix in front of it",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "chat"
        ],
        "operation": [
          "postMessage"
        ]
      }
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The text of the message to send, is optional because of attachments",
    "displayOptions": {
      "show": {
        "resource": [
          "chat"
        ],
        "operation": [
          "postMessage"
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
          "chat"
        ],
        "operation": [
          "postMessage"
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
        "displayName": "Alias",
        "name": "alias",
        "type": "string",
        "default": "",
        "description": "This will cause the message’s name to appear as the given alias, but your username will still display"
      },
      {
        "displayName": "Avatar",
        "name": "avatar",
        "type": "string",
        "default": "",
        "description": "If provided, this will make the avatar use the provided image URL"
      },
      {
        "displayName": "Emoji",
        "name": "emoji",
        "type": "string",
        "default": "",
        "description": "This will cause the message’s name to appear as the given alias, but your username will still display"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "chat"
        ],
        "operation": [
          "postMessage"
        ]
      }
    }
  },
  {
    "displayName": "Attachments",
    "name": "attachments",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Color",
        "name": "color",
        "type": "color",
        "default": "#ff0000",
        "description": "The color you want the order on the left side to be, any value background-css supports"
      },
      {
        "displayName": "Text",
        "name": "text",
        "type": "string",
        "default": "",
        "description": "The text to display for this attachment, it is different than the message’s text"
      },
      {
        "displayName": "Timestamp",
        "name": "ts",
        "type": "dateTime",
        "default": "",
        "description": "Displays the time next to the text portion"
      },
      {
        "displayName": "Thumb URL",
        "name": "thumbUrl",
        "type": "string",
        "default": "",
        "description": "An image that displays to the left of the text, looks better when this is relatively small"
      },
      {
        "displayName": "Message Link",
        "name": "messageLink",
        "type": "string",
        "default": "",
        "description": "Only applicable if the timestamp is provided, as it makes the time clickable to this link"
      },
      {
        "displayName": "Collapsed",
        "name": "collapsed",
        "type": "boolean",
        "default": false,
        "description": "Causes the image, audio, and video sections to be hiding when collapsed is true"
      },
      {
        "displayName": "Author Name",
        "name": "authorName",
        "type": "string",
        "default": "",
        "description": "Name of the author"
      },
      {
        "displayName": "Author Link",
        "name": "authorLink",
        "type": "string",
        "default": "",
        "description": "Providing this makes the author name clickable and points to this link"
      },
      {
        "displayName": "Author Icon",
        "name": "authorIcon",
        "type": "string",
        "default": "",
        "placeholder": "https://site.com/img.png",
        "description": "Displays a tiny icon to the left of the Author’s name"
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Title to display for this attachment, displays under the author"
      },
      {
        "displayName": "Title Link",
        "name": "titleLink",
        "type": "string",
        "default": "",
        "description": "Providing this makes the title clickable, pointing to this link"
      },
      {
        "displayName": "Title Link Download",
        "name": "titleLinkDownload",
        "type": "boolean",
        "default": false,
        "description": "When this is true, a download icon appears and clicking this saves the link to file"
      },
      {
        "displayName": "Image URL",
        "name": "imageUrl",
        "type": "string",
        "default": "",
        "description": "The image to display, will be “big” and easy to see"
      },
      {
        "displayName": "Audio URL",
        "name": "audioUrl",
        "type": "string",
        "default": "",
        "placeholder": "https://site.com/aud.mp3",
        "description": "Audio file to play, only supports what html audio does"
      },
      {
        "displayName": "Video URL",
        "name": "videoUrl",
        "type": "string",
        "default": "",
        "placeholder": "https://site.com/vid.mp4",
        "description": "Video file to play, only supports what html video does"
      },
      {
        "displayName": "Fields",
        "name": "fields",
        "type": "fixedCollection",
        "placeholder": "Add Field Item",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "fieldsValues",
            "displayName": "Fields",
            "values": [
              {
                "displayName": "Short",
                "name": "short",
                "type": "boolean",
                "default": false,
                "description": "Whether this field should be a short field"
              },
              {
                "displayName": "Title",
                "name": "title",
                "type": "string",
                "default": "",
                "description": "The title of this field"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "The value of this field, displayed underneath the title value"
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "chat"
        ],
        "operation": [
          "postMessage"
        ],
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "multipleValueButtonText": "Add Attachment"
    }
  },
  {
    "displayName": "Attachments",
    "name": "attachmentsJson",
    "type": "json",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "chat"
        ],
        "operation": [
          "postMessage"
        ],
        "jsonParameters": [
          true
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  }
]', '[
  {
    "operation": "postMessage",
    "name": "Post Message",
    "description": "Post a message to a channel or a direct message"
  }
]', '[
  {
    "name": "rocketchatApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
