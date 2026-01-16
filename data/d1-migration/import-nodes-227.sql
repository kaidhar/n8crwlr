-- Node Data Import for Cloudflare D1 (Part 227/525)
-- Generated: 2025-10-03T05:06:10.262Z
-- Nodes 227-227 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.matrix', 'n8n-nodes-base', 'Matrix', 'Consume Matrix API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "message",
    "options": [
      {
        "name": "Account",
        "value": "account"
      },
      {
        "name": "Event",
        "value": "event"
      },
      {
        "name": "Media",
        "value": "media"
      },
      {
        "name": "Message",
        "value": "message"
      },
      {
        "name": "Room",
        "value": "room"
      },
      {
        "name": "Room Member",
        "value": "roomMember"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "me",
    "options": [
      {
        "name": "Me",
        "value": "me",
        "description": "Get current user''s account information",
        "action": "Get the current user''s account information"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "account"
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
        "description": "Get single event by ID",
        "action": "Get an event by ID"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Room ID",
    "name": "roomId",
    "type": "string",
    "default": "",
    "description": "The room related to the event",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "event"
        ]
      }
    }
  },
  {
    "displayName": "Event ID",
    "name": "eventId",
    "type": "string",
    "default": "",
    "description": "The room related to the event",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "event"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "upload",
    "options": [
      {
        "name": "Upload",
        "value": "upload",
        "description": "Send media to a chat room",
        "action": "Upload media to a chatroom"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "media"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Room Name or ID",
    "name": "roomId",
    "type": "options",
    "default": "",
    "description": "Room ID to post. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "media"
        ],
        "operation": [
          "upload"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "media"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "Media Type",
    "name": "mediaType",
    "type": "options",
    "default": "image",
    "description": "Type of file being uploaded",
    "options": [
      {
        "name": "File",
        "value": "file",
        "description": "General file"
      },
      {
        "name": "Image",
        "value": "image",
        "description": "Image media type"
      },
      {
        "name": "Audio",
        "value": "audio",
        "description": "Audio media type"
      },
      {
        "name": "Video",
        "value": "video",
        "description": "Video media type"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "media"
        ],
        "operation": [
          "upload"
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
        "displayName": "File Name",
        "name": "fileName",
        "type": "string",
        "default": "",
        "description": "Name of the file being uploaded"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "media"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Send a message to a room",
        "action": "Create a message"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many messages from a room",
        "action": "Get many messages"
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
    "displayName": "Room Name or ID",
    "name": "roomId",
    "type": "options",
    "default": "",
    "description": "The channel to send the message to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "message"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The text to send",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "message"
        ]
      }
    }
  },
  {
    "displayName": "Message Type",
    "name": "messageType",
    "type": "options",
    "default": "m.text",
    "description": "The type of message to send",
    "options": [
      {
        "name": "Emote",
        "value": "m.emote",
        "description": "Perform an action (similar to /me in IRC)"
      },
      {
        "name": "Notice",
        "value": "m.notice",
        "description": "Send a notice"
      },
      {
        "name": "Text",
        "value": "m.text",
        "description": "Send a text message"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "message"
        ]
      }
    }
  },
  {
    "displayName": "Message Format",
    "name": "messageFormat",
    "type": "options",
    "default": "plain",
    "description": "The format of the message''s body",
    "options": [
      {
        "name": "Plain Text",
        "value": "plain",
        "description": "Text only"
      },
      {
        "name": "HTML",
        "value": "org.matrix.custom.html",
        "description": "HTML-formatted text"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "message"
        ]
      }
    }
  },
  {
    "displayName": "Fallback Text",
    "name": "fallbackText",
    "type": "string",
    "default": "",
    "description": "A plain text message to display in case the HTML cannot be rendered by the Matrix client",
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "create"
        ],
        "messageFormat": [
          "org.matrix.custom.html"
        ]
      }
    }
  },
  {
    "displayName": "Room Name or ID",
    "name": "roomId",
    "type": "options",
    "default": "",
    "description": "The token to start returning events from. This token can be obtained from a prev_batch token returned for each room by the sync API. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 500
    }
  },
  {
    "displayName": "Other Options",
    "name": "otherOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Filter",
        "name": "filter",
        "type": "string",
        "default": "",
        "description": "A JSON RoomEventFilter to filter returned events with. More information can be found on this <a href=\"https://matrix.org/docs/spec/client_server/r0.6.0\">page</a>.",
        "placeholder": "{\"contains_url\":true,\"types\":[\"m.room.message\", \"m.sticker\"]}"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "New chat room with defined settings",
        "action": "Create a room"
      },
      {
        "name": "Invite",
        "value": "invite",
        "description": "Invite a user to a room",
        "action": "Invite a room"
      },
      {
        "name": "Join",
        "value": "join",
        "description": "Join a new room",
        "action": "Join a room"
      },
      {
        "name": "Kick",
        "value": "kick",
        "description": "Kick a user from a room",
        "action": "Kick a user from a room"
      },
      {
        "name": "Leave",
        "value": "leave",
        "description": "Leave a room",
        "action": "Leave a room"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Room Name",
    "name": "roomName",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Preset",
    "name": "preset",
    "type": "options",
    "default": "public_chat",
    "options": [
      {
        "name": "Private Chat",
        "value": "private_chat"
      },
      {
        "name": "Public Chat",
        "value": "public_chat",
        "description": "Open and public chat"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Room Alias",
    "name": "roomAlias",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Room ID or Alias",
    "name": "roomIdOrAlias",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "join"
        ]
      }
    }
  },
  {
    "displayName": "Room Name or ID",
    "name": "roomId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "leave"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "Room Name or ID",
    "name": "roomId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "invite"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "description": "The fully qualified user ID of the invitee",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "invite"
        ]
      }
    }
  },
  {
    "displayName": "Room Name or ID",
    "name": "roomId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "kick"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "description": "The fully qualified user ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "kick"
        ]
      }
    }
  },
  {
    "displayName": "Reason",
    "name": "reason",
    "type": "string",
    "default": "",
    "description": "Reason for kick",
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ],
        "operation": [
          "kick"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many members",
        "action": "Get many room members"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "roomMember"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Room Name or ID",
    "name": "roomId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "roomMember"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getChannels"
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "description": "Filtering options",
    "options": [
      {
        "displayName": "Exclude Membership",
        "name": "notMembership",
        "type": "options",
        "default": "",
        "description": "Excludes members whose membership is other than selected (uses OR filter with membership)",
        "options": [
          {
            "name": "Any",
            "value": "",
            "description": "Any user membership"
          },
          {
            "name": "Ban",
            "value": "ban",
            "description": "Users removed from the room"
          },
          {
            "name": "Invite",
            "value": "invite",
            "description": "Users invited to join"
          },
          {
            "name": "Join",
            "value": "join",
            "description": "Users currently in the room"
          },
          {
            "name": "Leave",
            "value": "leave",
            "description": "Users who left"
          }
        ]
      },
      {
        "displayName": "Membership",
        "name": "membership",
        "type": "options",
        "default": "",
        "description": "Only fetch users with selected membership status (uses OR filter with exclude membership)",
        "options": [
          {
            "name": "Any",
            "value": "",
            "description": "Any user membership"
          },
          {
            "name": "Ban",
            "value": "ban",
            "description": "Users removed from the room"
          },
          {
            "name": "Invite",
            "value": "invite",
            "description": "Users invited to join"
          },
          {
            "name": "Join",
            "value": "join",
            "description": "Users currently in the room"
          },
          {
            "name": "Leave",
            "value": "leave",
            "description": "Users who left"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "roomMember"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  }
]', '[
  {
    "operation": "me",
    "name": "Me",
    "description": "Get current user''s account information"
  }
]', '[
  {
    "name": "matrixApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
