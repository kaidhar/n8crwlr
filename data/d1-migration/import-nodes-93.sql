-- Node Data Import for Cloudflare D1 (Part 93/525)
-- Generated: 2025-10-03T05:06:09.413Z
-- Nodes 93-93 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.egoi', 'n8n-nodes-base', 'E-goi', 'Consume E-goi API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "contact",
    "options": [
      {
        "name": "Contact",
        "value": "contact"
      }
    ],
    "required": true,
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
        "description": "Create a member",
        "action": "Create a member"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a member",
        "action": "Get a member"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many members",
        "action": "Get many members"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a member",
        "action": "Update a member"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "List Name or ID",
    "name": "list",
    "type": "options",
    "default": "",
    "description": "ID of list to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll",
          "create",
          "update",
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLists"
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "Email address for a subscriber",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
    "description": "Contact ID of the subscriber",
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the response just includes the contact ID. If this option gets activated, it will resolve the data automatically.",
    "displayOptions": {
      "show": {
        "operation": [
          "create",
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
        "displayName": "Birth Date",
        "name": "birth_date",
        "type": "dateTime",
        "default": "",
        "description": "Birth date of a subscriber"
      },
      {
        "displayName": "Cellphone",
        "name": "cellphone",
        "type": "string",
        "default": "",
        "description": "Cellphone of a subscriber"
      },
      {
        "displayName": "Extra Fields",
        "name": "extraFieldsUi",
        "type": "fixedCollection",
        "placeholder": "Add Field",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Extra Field",
            "name": "extraFieldValues",
            "typeOptions": {
              "multipleValueButtonText": "Add Field"
            },
            "values": [
              {
                "displayName": "Field Name or ID",
                "name": "field_id",
                "type": "options",
                "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
                "typeOptions": {
                  "loadOptionsMethod": "getExtraFields",
                  "loadOptionsDependsOn": [
                    "list"
                  ]
                },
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
        "displayName": "First Name",
        "name": "first_name",
        "type": "string",
        "default": "",
        "description": "Name of a subscriber"
      },
      {
        "displayName": "Last Name",
        "name": "last_name",
        "type": "string",
        "default": "",
        "description": "Name of a subscriber"
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Unconfirmed",
            "value": "unconfirmed"
          },
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Inactive",
            "value": "inactive"
          },
          {
            "name": "Removed",
            "value": "removed"
          }
        ],
        "default": "active",
        "description": "Subscriber''s current status"
      },
      {
        "displayName": "Tag Names or IDs",
        "name": "tagIds",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getListTags"
        },
        "default": [],
        "description": "List of tag IDs to be added. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "contact"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Birth Date",
        "name": "birth_date",
        "type": "dateTime",
        "default": "",
        "description": "Birth date of subscriber"
      },
      {
        "displayName": "Cellphone",
        "name": "cellphone",
        "type": "string",
        "default": "",
        "description": "Cellphone of subscriber"
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "description": "Email address for subscriber"
      },
      {
        "displayName": "Extra Fields",
        "name": "extraFieldsUi",
        "type": "fixedCollection",
        "placeholder": "Add Field",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Extra Field",
            "name": "extraFieldValues",
            "typeOptions": {
              "multipleValueButtonText": "Add Field"
            },
            "values": [
              {
                "displayName": "Field Name or ID",
                "name": "field_id",
                "type": "options",
                "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
                "typeOptions": {
                  "loadOptionsMethod": "getExtraFields",
                  "loadOptionsDependsOn": [
                    "list"
                  ]
                },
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
        "displayName": "First Name",
        "name": "first_name",
        "type": "string",
        "default": "",
        "description": "Name of subscriber"
      },
      {
        "displayName": "Last Name",
        "name": "last_name",
        "type": "string",
        "default": "",
        "description": "Name of subscriber"
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Unconfirmed",
            "value": "unconfirmed"
          },
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Inactive",
            "value": "inactive"
          },
          {
            "name": "Removed",
            "value": "removed"
          }
        ],
        "default": "active",
        "description": "Subscriber''s current status"
      },
      {
        "displayName": "Tag Names or IDs",
        "name": "tagIds",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getListTags"
        },
        "default": [],
        "description": "List of tag IDs to be added. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "By",
    "name": "by",
    "type": "options",
    "default": "id",
    "description": "Search by",
    "options": [
      {
        "name": "Contact ID",
        "value": "id"
      },
      {
        "name": "Email",
        "value": "email"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "contact"
        ]
      }
    }
  },
  {
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
    "description": "Contact ID of the subscriber",
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "get"
        ],
        "by": [
          "id"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "Email address for subscriber",
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "get"
        ],
        "by": [
          "email"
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
          "contact"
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
          "contact"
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
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "operation": [
          "get",
          "getAll"
        ],
        "resource": [
          "contact"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a member"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a member"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many members"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a member"
  }
]', '[
  {
    "name": "egoiApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
