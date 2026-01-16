-- Node Data Import for Cloudflare D1 (Part 201/525)
-- Generated: 2025-10-03T05:06:10.116Z
-- Nodes 201-201 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.kitemaker', 'n8n-nodes-base', 'Kitemaker', 'Consume the Kitemaker GraphQL API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "workItem",
    "options": [
      {
        "name": "Organization",
        "value": "organization"
      },
      {
        "name": "Space",
        "value": "space"
      },
      {
        "name": "User",
        "value": "user"
      },
      {
        "name": "Work Item",
        "value": "workItem"
      }
    ],
    "required": true,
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
        "description": "Retrieve data on the logged-in user''s organization",
        "action": "Get the logged-in user''s organization"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
        ]
      }
    },
    "noDataExpression": true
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
        "description": "Retrieve data on many spaces in the logged-in user''s organization",
        "action": "Get many spaces"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "space"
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
        "resource": [
          "space"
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
    "default": 5,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "space"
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
      "maxValue": 1000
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
        "description": "Retrieve data on many users in the logged-in user''s organization",
        "action": "Get many users"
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
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "resource": [
          "user"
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
    "default": 5,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "user"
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
      "maxValue": 1000
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "action": "Create a work item"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a work item"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many work items"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a work item"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Title of the work item to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Space Name or ID",
    "name": "spaceId",
    "type": "options",
    "default": [],
    "description": "ID of the space to retrieve the work items from. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSpaces"
    }
  },
  {
    "displayName": "Status Name or ID",
    "name": "statusId",
    "type": "options",
    "default": [],
    "description": "ID of the status to set on the item to create. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "spaceId"
      ],
      "loadOptionsMethod": "getStatuses"
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "Description of the item to create. Markdown supported."
      },
      {
        "displayName": "Effort",
        "name": "effort",
        "type": "options",
        "default": "SMALL",
        "description": "Effort to set for the item to create",
        "options": [
          {
            "name": "Small",
            "value": "SMALL"
          },
          {
            "name": "Medium",
            "value": "MEDIUM"
          },
          {
            "name": "Large",
            "value": "LARGE"
          }
        ]
      },
      {
        "displayName": "Impact",
        "name": "impact",
        "type": "options",
        "default": "SMALL",
        "description": "Impact to set for the item to create",
        "options": [
          {
            "name": "Small",
            "value": "SMALL"
          },
          {
            "name": "Medium",
            "value": "MEDIUM"
          },
          {
            "name": "Large",
            "value": "LARGE"
          }
        ]
      },
      {
        "displayName": "Label Names or IDs",
        "name": "labelIds",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getLabels"
        },
        "default": [],
        "description": "ID of the label to set on the item to create. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Member Names or IDs",
        "name": "memberIds",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getUsers"
        },
        "default": [],
        "description": "ID of the user to assign to the item to create. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Work Item ID",
    "name": "workItemId",
    "type": "string",
    "default": "",
    "description": "ID of the work item to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Space Name or ID",
    "name": "spaceId",
    "type": "options",
    "default": [],
    "description": "ID of the space to retrieve the work items from. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSpaces"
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
          "workItem"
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
    "default": 5,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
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
      "maxValue": 1000
    }
  },
  {
    "displayName": "Work Item ID",
    "name": "workItemId",
    "type": "string",
    "default": "",
    "description": "ID of the work item to update",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "update"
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
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "Description of the item to update. Markdown supported."
      },
      {
        "displayName": "Effort",
        "name": "effort",
        "type": "options",
        "default": "SMALL",
        "description": "Effort to set for the item to update",
        "options": [
          {
            "name": "Small",
            "value": "SMALL"
          },
          {
            "name": "Medium",
            "value": "MEDIUM"
          },
          {
            "name": "Large",
            "value": "LARGE"
          }
        ]
      },
      {
        "displayName": "Impact",
        "name": "impact",
        "type": "options",
        "default": "SMALL",
        "description": "Impact to set for the item to update",
        "options": [
          {
            "name": "Small",
            "value": "SMALL"
          },
          {
            "name": "Medium",
            "value": "MEDIUM"
          },
          {
            "name": "Large",
            "value": "LARGE"
          }
        ]
      },
      {
        "displayName": "Status Name or ID",
        "name": "statusId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getStatuses"
        },
        "default": [],
        "description": "ID of the status to set on the item to update. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Title to set for the work item to update"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "workItem"
        ],
        "operation": [
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Retrieve data on the logged-in user''s organization"
  }
]', '[
  {
    "name": "kitemakerApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
