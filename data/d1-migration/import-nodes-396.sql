-- Node Data Import for Cloudflare D1 (Part 396/525)
-- Generated: 2025-10-03T05:06:11.418Z
-- Nodes 396-396 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.vero', 'n8n-nodes-base', 'Vero', 'Consume Vero API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "user",
    "options": [
      {
        "name": "User",
        "value": "user",
        "description": "Create, update and manage the subscription status of your users"
      },
      {
        "name": "Event",
        "value": "event",
        "description": "Track events based on actions your customers take in real time"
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
        "name": "Add Tags",
        "value": "addTags",
        "description": "Adds a tag to a users profile",
        "action": "Add tags to a user"
      },
      {
        "name": "Alias",
        "value": "alias",
        "description": "Change a users identifier",
        "action": "Change a user''s alias"
      },
      {
        "name": "Create or Update",
        "value": "create",
        "description": "Create or update a user profile",
        "action": "Create or update a user"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a user",
        "action": "Delete a user"
      },
      {
        "name": "Re-Subscribe",
        "value": "resubscribe",
        "description": "Resubscribe a user",
        "action": "Resubscribe a user"
      },
      {
        "name": "Remove Tags",
        "value": "removeTags",
        "description": "Removes a tag from a users profile",
        "action": "Remove tags from a user"
      },
      {
        "name": "Unsubscribe",
        "value": "unsubscribe",
        "description": "Unsubscribe a user",
        "action": "Unsubscribe a user"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "track",
    "options": [
      {
        "name": "Track",
        "value": "track",
        "description": "Track an event for a specific customer",
        "action": "Track an event"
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
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier of the customer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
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
          "user"
        ],
        "operation": [
          "create"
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
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "description": "The table to create the row in"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Data",
    "name": "dataAttributesUi",
    "type": "fixedCollection",
    "default": {},
    "description": "Key value pairs that represent the custom user properties you want to update",
    "options": [
      {
        "name": "dataAttributesValues",
        "displayName": "Data",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": "",
            "description": "Name of the property to set"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value of the property to set"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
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
    "displayName": "Data",
    "name": "dataAttributesJson",
    "type": "json",
    "default": "",
    "description": "Key value pairs that represent the custom user properties you want to update",
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
        ],
        "jsonParameters": [
          true
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The old unique identifier of the user",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "alias"
        ]
      }
    }
  },
  {
    "displayName": "New ID",
    "name": "newId",
    "type": "string",
    "default": "",
    "description": "The new unique identifier of the user",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "alias"
        ]
      }
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier of the user",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "unsubscribe"
        ]
      }
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier of the user",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "resubscribe"
        ]
      }
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier of the user",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier of the user",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "addTags"
        ]
      }
    }
  },
  {
    "displayName": "Tags",
    "name": "tags",
    "type": "string",
    "default": "",
    "description": "Tags to add separated by \",\"",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "addTags"
        ]
      }
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier of the user",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "removeTags"
        ]
      }
    }
  },
  {
    "displayName": "Tags",
    "name": "tags",
    "type": "string",
    "default": "",
    "description": "Tags to remove separated by \",\"",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "removeTags"
        ]
      }
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier of the customer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
        ]
      }
    }
  },
  {
    "displayName": "Event Name",
    "name": "eventName",
    "type": "string",
    "default": "",
    "description": "The name of the event tracked",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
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
          "event"
        ],
        "operation": [
          "track"
        ]
      }
    }
  },
  {
    "displayName": "Data",
    "name": "dataAttributesUi",
    "type": "fixedCollection",
    "default": {},
    "description": "Key value pairs that represent any properties you want to track with this event",
    "options": [
      {
        "name": "dataAttributesValues",
        "displayName": "Data",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": "",
            "description": "Name of the property to set"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value of the property to set"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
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
    "displayName": "Extra",
    "name": "extraAttributesUi",
    "type": "fixedCollection",
    "default": {},
    "description": "Key value pairs that represent reserved, Vero-specific operators. Refer to the note on “deduplication” below.",
    "options": [
      {
        "name": "extraAttributesValues",
        "displayName": "Extra",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": "",
            "description": "Name of the property to set"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value of the property to set"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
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
    "displayName": "Data",
    "name": "dataAttributesJson",
    "type": "json",
    "default": "",
    "description": "Key value pairs that represent the custom user properties you want to update",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
        ],
        "jsonParameters": [
          true
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Extra",
    "name": "extraAttributesJson",
    "type": "json",
    "default": "",
    "description": "Key value pairs that represent reserved, Vero-specific operators. Refer to the note on “deduplication” below.",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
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
    "operation": "addTags",
    "name": "Add Tags",
    "description": "Adds a tag to a users profile"
  },
  {
    "operation": "alias",
    "name": "Alias",
    "description": "Change a users identifier"
  },
  {
    "operation": "create",
    "name": "Create or Update",
    "description": "Create or update a user profile"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a user"
  },
  {
    "operation": "resubscribe",
    "name": "Re-Subscribe",
    "description": "Resubscribe a user"
  },
  {
    "operation": "removeTags",
    "name": "Remove Tags",
    "description": "Removes a tag from a users profile"
  },
  {
    "operation": "unsubscribe",
    "name": "Unsubscribe",
    "description": "Unsubscribe a user"
  }
]', '[
  {
    "name": "veroApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
