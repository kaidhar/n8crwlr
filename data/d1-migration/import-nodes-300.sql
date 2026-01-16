-- Node Data Import for Cloudflare D1 (Part 300/525)
-- Generated: 2025-10-03T05:06:10.744Z
-- Nodes 300-300 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.postHog', 'n8n-nodes-base', 'PostHog', 'Consume PostHog API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "event",
    "options": [
      {
        "name": "Alias",
        "value": "alias"
      },
      {
        "name": "Event",
        "value": "event"
      },
      {
        "name": "Identity",
        "value": "identity"
      },
      {
        "name": "Track",
        "value": "track"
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
        "description": "Create an alias",
        "action": "Create an alias"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "alias"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Alias",
    "name": "alias",
    "type": "string",
    "default": "",
    "description": "The name of the alias",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "alias"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Distinct ID",
    "name": "distinctId",
    "type": "string",
    "default": "",
    "description": "The user''s distinct ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "alias"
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
        "displayName": "Context",
        "name": "contextUi",
        "type": "fixedCollection",
        "placeholder": "Add Property",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Context",
            "name": "contextValues",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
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
        ]
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "description": "If not set, it''ll automatically be set to the current time"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "alias"
        ],
        "operation": [
          "create"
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
        "description": "Create an event",
        "action": "Create an event"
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
    "displayName": "Event",
    "name": "eventName",
    "type": "string",
    "default": "",
    "description": "The name of the event",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Distinct ID",
    "name": "distinctId",
    "type": "string",
    "default": "",
    "description": "The user''s distinct ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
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
        "displayName": "Properties",
        "name": "propertiesUi",
        "type": "fixedCollection",
        "placeholder": "Add Property",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Property",
            "name": "propertyValues",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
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
        ]
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "description": "If not set, it''ll automatically be set to the current time"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "create"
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
        "action": "Create an identity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "identity"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Distinct ID",
    "name": "distinctId",
    "type": "string",
    "default": "",
    "description": "The identity''s distinct ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "identity"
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
        "displayName": "Properties",
        "name": "propertiesUi",
        "type": "fixedCollection",
        "placeholder": "Add Property",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Property",
            "name": "propertyValues",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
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
        ]
      },
      {
        "displayName": "Message ID",
        "name": "messageId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "description": "If not set, it''ll automatically be set to the current time"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "identity"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "page",
    "options": [
      {
        "name": "Page",
        "value": "page",
        "description": "Track a page",
        "action": "Track a page"
      },
      {
        "name": "Screen",
        "value": "screen",
        "description": "Track a screen",
        "action": "Track a screen"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page",
          "screen"
        ]
      }
    }
  },
  {
    "displayName": "Distinct ID",
    "name": "distinctId",
    "type": "string",
    "default": "",
    "description": "The user''s distinct ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page",
          "screen"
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
        "displayName": "Category",
        "name": "category",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Context",
        "name": "contextUi",
        "type": "fixedCollection",
        "placeholder": "Add Property",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Context",
            "name": "contextValues",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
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
        ]
      },
      {
        "displayName": "Message ID",
        "name": "messageId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Properties",
        "name": "propertiesUi",
        "type": "fixedCollection",
        "placeholder": "Add Property",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Property",
            "name": "propertyValues",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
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
        ]
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "description": "If not set, it''ll automatically be set to the current time"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page",
          "screen"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create an alias"
  }
]', '[
  {
    "name": "postHogApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
