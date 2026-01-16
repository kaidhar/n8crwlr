-- Node Data Import for Cloudflare D1 (Part 303/525)
-- Generated: 2025-10-03T05:06:10.772Z
-- Nodes 303-303 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.pushbullet', 'n8n-nodes-base', 'Pushbullet', 'Consume Pushbullet API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "push",
    "options": [
      {
        "name": "Push",
        "value": "push"
      }
    ],
    "noDataExpression": true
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
        "description": "Create a push",
        "action": "Create a push"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a push",
        "action": "Delete a push"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many pushes",
        "action": "Get many pushes"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a push",
        "action": "Update a push"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "note",
    "options": [
      {
        "name": "File",
        "value": "file"
      },
      {
        "name": "Link",
        "value": "link"
      },
      {
        "name": "Note",
        "value": "note"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Title of the push",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "note",
          "link"
        ]
      }
    }
  },
  {
    "displayName": "Body",
    "name": "body",
    "type": "string",
    "default": "",
    "description": "Body of the push",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "note",
          "link",
          "file"
        ]
      }
    }
  },
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "description": "URL of the push",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "link"
        ]
      }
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
          "push"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Target",
    "name": "target",
    "type": "options",
    "default": "default",
    "description": "Define the medium that will be used to send the push",
    "options": [
      {
        "name": "Channel Tag",
        "value": "channel_tag",
        "description": "Send the push to all subscribers to your channel that has this tag"
      },
      {
        "name": "Default",
        "value": "default",
        "description": "Broadcast it to all of the user''s devices"
      },
      {
        "name": "Device ID",
        "value": "device_iden",
        "description": "Send the push to a specific device"
      },
      {
        "name": "Email",
        "value": "email",
        "description": "Send the push to this email address"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Value",
    "name": "value",
    "type": "string",
    "default": "",
    "description": "The value to be set depending on the target selected. For example, if the target selected is email then this field would take the email address of the person you are trying to send the push to.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "create"
        ]
      },
      "hide": {
        "target": [
          "default",
          "device_iden"
        ]
      }
    }
  },
  {
    "displayName": "Value Name or ID",
    "name": "value",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "create"
        ],
        "target": [
          "device_iden"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getDevices"
    }
  },
  {
    "displayName": "Push ID",
    "name": "pushId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "push"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "push"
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
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Active",
        "name": "active",
        "type": "boolean",
        "default": false,
        "description": "Don''t return deleted pushes"
      },
      {
        "displayName": "Modified After",
        "name": "modified_after",
        "type": "dateTime",
        "default": "",
        "description": "Request pushes modified after this timestamp"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Push ID",
    "name": "pushId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Dismissed",
    "name": "dismissed",
    "type": "boolean",
    "default": false,
    "description": "Whether to mark a push as having been dismissed by the user, will cause any notifications for the push to be hidden if possible",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "push"
        ],
        "operation": [
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a push"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a push"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many pushes"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a push"
  }
]', '[
  {
    "name": "pushbulletOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
