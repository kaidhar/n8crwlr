-- Node Data Import for Cloudflare D1 (Part 83/525)
-- Generated: 2025-10-03T05:06:09.353Z
-- Nodes 83-83 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.demio', 'n8n-nodes-base', 'Demio', 'Consume the Demio API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "event",
    "options": [
      {
        "name": "Event",
        "value": "event"
      },
      {
        "name": "Report",
        "value": "report"
      }
    ],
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
        "description": "Get an event",
        "action": "Get an event"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many events",
        "action": "Get many events"
      },
      {
        "name": "Register",
        "value": "register",
        "description": "Register someone to an event",
        "action": "Register an event"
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
          "event"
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
          "event"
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
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "options": [
          {
            "name": "Automated",
            "value": "automated"
          },
          {
            "name": "Past",
            "value": "past"
          },
          {
            "name": "Upcoming",
            "value": "upcoming"
          }
        ],
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Event ID",
    "name": "eventId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "get"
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
        "displayName": "Active",
        "name": "active",
        "type": "boolean",
        "default": false,
        "description": "Whether to return only active dates in series"
      },
      {
        "displayName": "Session ID",
        "name": "date_id",
        "type": "string",
        "default": "",
        "description": "Event Date ID"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Event Name or ID",
    "name": "eventId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "register"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getEvents"
    }
  },
  {
    "displayName": "First Name",
    "name": "firstName",
    "type": "string",
    "default": "",
    "description": "The registrant''s first name",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "register"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "The registrant''s email address",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "register"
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
        "displayName": "Company",
        "name": "company",
        "type": "string",
        "default": "",
        "description": "The value for the predefined Company field"
      },
      {
        "displayName": "Custom Fields",
        "name": "customFieldsUi",
        "placeholder": "Add Field",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "customFieldsValues",
            "displayName": "Custom Field",
            "values": [
              {
                "displayName": "Field ID",
                "name": "fieldId",
                "type": "string",
                "default": "",
                "description": "Each custom field''s unique identifier can be found within the Event''s Registration block in the Customize tab"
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
        "displayName": "Event Registration URL",
        "name": "ref_url",
        "type": "string",
        "default": "",
        "description": "Event Registration page URL. It can be useful when you do not know Event ID, but have Event link."
      },
      {
        "displayName": "GDPR",
        "name": "gdpr",
        "type": "string",
        "default": "",
        "description": "The value for the predefined GDPR field"
      },
      {
        "displayName": "Last Name",
        "name": "last_name",
        "type": "string",
        "default": "",
        "description": "The value for the predefined Last Name field"
      },
      {
        "displayName": "Phone Number",
        "name": "phone_number",
        "type": "string",
        "default": "",
        "description": "The value for the predefined Phone Number field"
      },
      {
        "displayName": "Session Name or ID",
        "name": "date_id",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getEventSessions",
          "loadOptionsDependsOn": [
            "eventId"
          ]
        },
        "default": "",
        "description": "Event Session ID. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Website",
        "name": "website",
        "type": "string",
        "default": "",
        "description": "The value for the predefined Website field"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "register"
        ]
      }
    }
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
        "description": "Get an event report",
        "action": "Get a report"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "report"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Event Name or ID",
    "name": "eventId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "report"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getEvents"
    }
  },
  {
    "displayName": "Session Name or ID",
    "name": "dateId",
    "type": "options",
    "default": "",
    "description": "ID of the session. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "report"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getEventSessions",
      "loadOptionsDependsOn": [
        "eventId"
      ]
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
            "name": "Attended",
            "value": "attended"
          },
          {
            "name": "Banned",
            "value": "banned"
          },
          {
            "name": "Completed",
            "value": "completed"
          },
          {
            "name": "Did Not Attend",
            "value": "did-not-attend"
          },
          {
            "name": "Left Early",
            "value": "left-early"
          }
        ],
        "default": "",
        "description": "Filter results by participation status"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "report"
        ],
        "operation": [
          "get"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get an event"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many events"
  },
  {
    "operation": "register",
    "name": "Register",
    "description": "Register someone to an event"
  }
]', '[
  {
    "name": "demioApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
