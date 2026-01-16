-- Node Data Import for Cloudflare D1 (Part 53/525)
-- Generated: 2025-10-03T05:06:09.195Z
-- Nodes 53-53 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.ciscoWebexTrigger', 'n8n-nodes-base', 'Webex by Cisco Trigger', 'Starts the workflow when Cisco Webex events occur.', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "meeting",
    "options": [
      {
        "name": "[All]",
        "value": "all"
      },
      {
        "name": "Attachment Action",
        "value": "attachmentAction"
      },
      {
        "name": "Meeting",
        "value": "meeting"
      },
      {
        "name": "Membership",
        "value": "membership"
      },
      {
        "name": "Message",
        "value": "message"
      },
      {
        "name": "Recording",
        "value": "recording"
      },
      {
        "name": "Room",
        "value": "room"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "updated",
        "name": "Updated"
      },
      {
        "value": "all",
        "name": "*"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "attachmentAction"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "updated",
        "name": "Updated"
      },
      {
        "value": "all",
        "name": "*"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "membership"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "updated",
        "name": "Updated"
      },
      {
        "value": "all",
        "name": "*"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "message"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "updated",
        "name": "Updated"
      },
      {
        "value": "all",
        "name": "*"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "room"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "updated",
        "name": "Updated"
      },
      {
        "value": "started",
        "name": "Started"
      },
      {
        "value": "ended",
        "name": "Ended"
      },
      {
        "value": "all",
        "name": "*"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "meeting"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "updated",
        "name": "Updated"
      },
      {
        "value": "all",
        "name": "*"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "recording"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "updated",
        "name": "Updated"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "telephonyCall"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "value": "created",
        "name": "Created"
      },
      {
        "value": "updated",
        "name": "Updated"
      },
      {
        "value": "deleted",
        "name": "Deleted"
      },
      {
        "value": "all",
        "name": "*"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "all"
        ]
      }
    }
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the response only contain a reference to the data the user inputed. If this option gets activated, it will resolve the data automatically.",
    "displayOptions": {
      "show": {
        "resource": [
          "attachmentAction"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Has Files",
        "name": "hasFiles",
        "type": "boolean",
        "displayOptions": {
          "show": {
            "/resource": [
              "message"
            ],
            "/event": [
              "created",
              "deleted"
            ]
          }
        },
        "default": false,
        "description": "Whether to limit to messages which contain file content attachments"
      },
      {
        "displayName": "Is Locked",
        "name": "isLocked",
        "type": "boolean",
        "displayOptions": {
          "show": {
            "/resource": [
              "room"
            ],
            "/event": [
              "created",
              "updated"
            ]
          }
        },
        "default": false,
        "description": "Whether to limit to rooms that are locked"
      },
      {
        "displayName": "Is Moderator",
        "name": "isModerator",
        "type": "boolean",
        "displayOptions": {
          "show": {
            "/resource": [
              "membership"
            ],
            "/event": [
              "created",
              "updated",
              "deleted"
            ]
          }
        },
        "default": false,
        "description": "Whether to limit to moderators of a room"
      },
      {
        "displayName": "Mentioned People",
        "name": "mentionedPeople",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "message"
            ],
            "/event": [
              "created",
              "deleted"
            ]
          }
        },
        "default": "",
        "description": "Limit to messages which contain these mentioned people, by person ID; accepts me as a shorthand for your own person ID; separate multiple values with commas"
      },
      {
        "displayName": "Message ID",
        "name": "messageId",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "attachmentAction"
            ],
            "/event": [
              "created"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular message, by ID"
      },
      {
        "displayName": "Owned By",
        "name": "ownedBy",
        "displayOptions": {
          "show": {
            "/resource": [
              "meeting"
            ]
          }
        },
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Person Email",
        "name": "personEmail",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "membership"
            ],
            "/event": [
              "created",
              "updated",
              "deleted"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular person, by email"
      },
      {
        "displayName": "Person Email",
        "name": "personEmail",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "message"
            ],
            "/event": [
              "created",
              "deleted"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular person, by email"
      },
      {
        "displayName": "Person ID",
        "name": "personId",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "attachmentAction"
            ],
            "/event": [
              "created"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular person, by ID"
      },
      {
        "displayName": "Person ID",
        "name": "personId",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "membership"
            ],
            "/event": [
              "created",
              "updated",
              "deleted"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular person, by ID"
      },
      {
        "displayName": "Person ID",
        "name": "personId",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "message"
            ],
            "/event": [
              "created",
              "deleted"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular person, by ID"
      },
      {
        "displayName": "Room ID",
        "name": "roomId",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "attachmentAction"
            ],
            "/event": [
              "created"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular room, by ID"
      },
      {
        "displayName": "Room ID",
        "name": "roomId",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "membership"
            ],
            "/event": [
              "created",
              "updated",
              "deleted"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular room, by ID"
      },
      {
        "displayName": "Room ID",
        "name": "roomId",
        "type": "string",
        "displayOptions": {
          "show": {
            "/resource": [
              "message"
            ],
            "/event": [
              "created",
              "updated"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular room, by ID"
      },
      {
        "displayName": "Room Type",
        "name": "roomType",
        "type": "options",
        "options": [
          {
            "name": "Direct",
            "value": "direct"
          },
          {
            "name": "Group",
            "value": "group"
          }
        ],
        "displayOptions": {
          "show": {
            "/resource": [
              "message"
            ],
            "/event": [
              "created",
              "deleted"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular room type"
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "options": [
          {
            "name": "Direct",
            "value": "direct"
          },
          {
            "name": "Group",
            "value": "group"
          }
        ],
        "displayOptions": {
          "show": {
            "/resource": [
              "room"
            ],
            "/event": [
              "created",
              "updated"
            ]
          }
        },
        "default": "",
        "description": "Limit to a particular room type"
      }
    ]
  }
]', '[]', '[
  {
    "name": "ciscoWebexOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
