-- Node Data Import for Cloudflare D1 (Part 219/525)
-- Generated: 2025-10-03T05:06:10.219Z
-- Nodes 219-219 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mailerLite', 'n8n-nodes-base', 'MailerLite', 'Consume MailerLite API', 'input', 'programmatic', 0, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "subscriber",
    "options": [
      {
        "name": "Subscriber",
        "value": "subscriber"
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
        "description": "Create a new subscriber",
        "action": "Create a subscriber"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get an subscriber",
        "action": "Get a subscriber"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many subscribers",
        "action": "Get many subscribers"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an subscriber",
        "action": "Update a subscriber"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "subscriber"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "Email of new subscriber",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "subscriber"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Subscriber Email",
    "name": "subscriberId",
    "type": "string",
    "default": "",
    "description": "Email of subscriber",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "subscriber"
        ],
        "operation": [
          "update"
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
        "displayName": "Custom Fields",
        "name": "customFieldsUi",
        "placeholder": "Add Custom Field",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "description": "Filter by custom fields",
        "default": {},
        "options": [
          {
            "name": "customFieldsValues",
            "displayName": "Custom Field",
            "values": [
              {
                "displayName": "Field Name or ID",
                "name": "fieldId",
                "type": "options",
                "typeOptions": {
                  "loadOptionsMethod": "getCustomFields"
                },
                "default": "",
                "description": "The ID of the field to add custom field to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "The value to set on custom field"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Bounced",
            "value": "bounced"
          },
          {
            "name": "Junk",
            "value": "junk"
          },
          {
            "name": "Unconfirmed",
            "value": "unconfirmed"
          },
          {
            "name": "Unsubscribed",
            "value": "unsubscribed"
          }
        ],
        "default": ""
      },
      {
        "displayName": "Subscribed At",
        "name": "subscribed_at",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "IP Address",
        "name": "ip_address",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Opted In At",
        "name": "opted_in_at",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "Opt In IP",
        "name": "optin_ip",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Unsubscribed At",
        "name": "unsubscribed_at",
        "type": "dateTime",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "subscriber"
        ],
        "operation": [
          "update",
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Subscriber Email",
    "name": "subscriberId",
    "type": "string",
    "default": "",
    "description": "Email of subscriber to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "subscriber"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Subscriber Email",
    "name": "subscriberId",
    "type": "string",
    "default": "",
    "description": "Email of subscriber to get",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "subscriber"
        ],
        "operation": [
          "get"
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
        "resource": [
          "subscriber"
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "subscriber"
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
      "maxValue": 100
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Bounced",
            "value": "bounced"
          },
          {
            "name": "Junk",
            "value": "junk"
          },
          {
            "name": "Unconfirmed",
            "value": "unconfirmed"
          },
          {
            "name": "Unsubscribed",
            "value": "unsubscribed"
          }
        ],
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "subscriber"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new subscriber"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get an subscriber"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many subscribers"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update an subscriber"
  }
]', '[
  {
    "name": "mailerLiteApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
