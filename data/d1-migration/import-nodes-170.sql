-- Node Data Import for Cloudflare D1 (Part 170/525)
-- Generated: 2025-10-03T05:06:09.925Z
-- Nodes 170-170 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.haloPSA', 'n8n-nodes-base', 'HaloPSA', 'Consume HaloPSA API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "client",
    "options": [
      {
        "name": "Client",
        "value": "client"
      },
      {
        "name": "Site",
        "value": "site"
      },
      {
        "name": "Ticket",
        "value": "ticket"
      },
      {
        "name": "User",
        "value": "user"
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
        "description": "Create a client",
        "action": "Create a client"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a client",
        "action": "Delete a client"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a client",
        "action": "Get a client"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many clients",
        "action": "Get many clients"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a client",
        "action": "Update a client"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "client"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Name",
    "name": "clientName",
    "type": "string",
    "default": "",
    "description": "Enter client name",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "client"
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
        "displayName": "Account Status",
        "name": "inactive",
        "type": "options",
        "default": false,
        "options": [
          {
            "name": "Active",
            "value": false
          },
          {
            "name": "Inactive",
            "value": true
          }
        ]
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "VIP",
        "name": "is_vip",
        "type": "boolean",
        "default": false,
        "description": "Whether the client is VIP or not"
      },
      {
        "displayName": "Website",
        "name": "website",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "client"
        ]
      }
    }
  },
  {
    "displayName": "Client ID",
    "name": "clientId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "client"
        ],
        "operation": [
          "get",
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "resource": [
          "client"
        ],
        "operation": [
          "get",
          "getAll"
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
          "client"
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
          "client"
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
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Active Status",
        "name": "activeStatus",
        "type": "options",
        "default": "active",
        "options": [
          {
            "name": "Active Only",
            "value": "active",
            "description": "Whether to include active customers in the response"
          },
          {
            "name": "All",
            "value": "all",
            "description": "Whether to include active and inactive customers in the response"
          },
          {
            "name": "Inactive Only",
            "value": "inactive",
            "description": "Whether to include inactive Customers in the response"
          }
        ]
      },
      {
        "displayName": "Text To Filter By",
        "name": "search",
        "type": "string",
        "default": "",
        "description": "Filter clients by your search string"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "client"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Client ID",
    "name": "clientId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "client"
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
        "displayName": "Account Status",
        "name": "inactive",
        "type": "options",
        "default": false,
        "options": [
          {
            "name": "Active",
            "value": false
          },
          {
            "name": "Inactive",
            "value": true
          }
        ]
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "VIP",
        "name": "is_vip",
        "type": "boolean",
        "default": false,
        "description": "Whether the client is VIP or not"
      },
      {
        "displayName": "Website",
        "name": "website",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "client"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "delete",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a ticket",
        "action": "Create a ticket"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a ticket",
        "action": "Delete a ticket"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a ticket",
        "action": "Get a ticket"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many tickets",
        "action": "Get many tickets"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a ticket",
        "action": "Update a ticket"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Ticket Type Name or ID",
    "name": "ticketType",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getHaloPSATicketsTypes"
    }
  },
  {
    "displayName": "Summary",
    "name": "summary",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Details",
    "name": "details",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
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
        "displayName": "Assigned Agent Name or ID",
        "name": "agent_id",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getHaloPSAAgents"
        }
      },
      {
        "displayName": "Start Date",
        "name": "startdate",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "Target Date",
        "name": "targetdate",
        "type": "dateTime",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Ticket ID",
    "name": "ticketId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "delete",
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "get",
          "getAll"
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
          "ticket"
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
          "ticket"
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
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Active Status",
        "name": "activeStatus",
        "type": "options",
        "default": "all",
        "options": [
          {
            "name": "Active Only",
            "value": "active",
            "description": "Whether to include active customers in the response"
          },
          {
            "name": "All",
            "value": "all",
            "description": "Whether to include active and inactive customers in the response"
          },
          {
            "name": "Inactive Only",
            "value": "inactive",
            "description": "Whether to include inactive Customers in the responsee"
          }
        ]
      },
      {
        "displayName": "Text To Filter By",
        "name": "search",
        "type": "string",
        "default": "",
        "description": "Filter tickets by your search string"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Ticket ID",
    "name": "ticketId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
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
        "displayName": "Assigned Agent Name or ID",
        "name": "agent_id",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getHaloPSAAgents"
        }
      },
      {
        "displayName": "Details",
        "name": "details",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Start Date",
        "name": "startdate",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "Summary",
        "name": "summary",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Target Date",
        "name": "targetdate",
        "type": "dateTime",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "update"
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
        "description": "Create a site",
        "action": "Create a site"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a site",
        "action": "Delete a site"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a site",
        "action": "Get a site"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many sites",
        "action": "Get many sites"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a site",
        "action": "Update a site"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Name",
    "name": "siteName",
    "type": "string",
    "default": "",
    "description": "Enter site name",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Select Client by ID",
    "name": "selectOption",
    "type": "boolean",
    "default": false,
    "description": "Whether client can be selected by ID",
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Client ID",
    "name": "clientId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "create"
        ],
        "selectOption": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Client Name or ID",
    "name": "clientId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "create"
        ],
        "selectOption": [
          false
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getHaloPSAClients"
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Main Contact",
        "name": "maincontact_name",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Phone Number",
        "name": "phonenumber",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Site ID",
    "name": "siteId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "delete",
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "get",
          "getAll"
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
          "site"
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
          "site"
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
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Active Status",
        "name": "activeStatus",
        "type": "options",
        "default": "all",
        "options": [
          {
            "name": "Active Only",
            "value": "active",
            "description": "Whether to include active sites in the response"
          },
          {
            "name": "All",
            "value": "all",
            "description": "Whether to include active and inactive sites in the response"
          },
          {
            "name": "Inactive Only",
            "value": "inactive",
            "description": "Whether to include inactive sites in the response"
          }
        ]
      },
      {
        "displayName": "Text To Filter By",
        "name": "search",
        "type": "string",
        "default": "",
        "description": "Filter sites by your search string"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Site ID",
    "name": "siteId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "site"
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
        "displayName": "Client ID",
        "name": "client_id",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Main Contact",
        "name": "maincontact_name",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "Enter site name"
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Phone Number",
        "name": "phonenumber",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "update"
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
        "description": "Create a user",
        "action": "Create a user"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a user",
        "action": "Delete a user"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a user",
        "action": "Get a user"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many users",
        "action": "Get many users"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a user",
        "action": "Update a user"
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
    "displayName": "Name",
    "name": "userName",
    "type": "string",
    "default": "",
    "description": "Enter user name",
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
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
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
    },
    "typeOptions": {
      "loadOptionsMethod": "getHaloPSASites"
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
        "name": "emailaddress",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Password",
        "name": "password",
        "type": "string",
        "typeOptions": {
          "password": true
        },
        "default": "",
        "description": "Your new password must be at least 8 characters long and contain at least one letter, one number or symbol, one upper case character and one lower case character"
      },
      {
        "displayName": "Surname",
        "name": "surname",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "User Is Inactive",
        "name": "inactive",
        "type": "boolean",
        "default": false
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
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "delete",
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "get",
          "getAll"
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
    "default": 50,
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
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Active Status",
        "name": "activeStatus",
        "type": "options",
        "default": "all",
        "options": [
          {
            "name": "Active Only",
            "value": "active",
            "description": "Whether to include active customers in the response"
          },
          {
            "name": "All",
            "value": "all",
            "description": "Whether to include active and inactive customers in the response"
          },
          {
            "name": "Inactive Only",
            "value": "inactive",
            "description": "Whether to include inactive Customers in the response"
          }
        ]
      },
      {
        "displayName": "Text To Filter By",
        "name": "search",
        "type": "string",
        "default": "",
        "description": "Filter users by your search string"
      }
    ],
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
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "user"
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
        "displayName": "Email",
        "name": "emailaddress",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "Enter user name"
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Password",
        "name": "password",
        "type": "string",
        "typeOptions": {
          "password": true
        },
        "default": "",
        "description": "Your new password must be at least 8 characters long and contain at least one letter, one number or symbol, one upper case character and one lower case character"
      },
      {
        "displayName": "Site Name or ID",
        "name": "site_id",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getHaloPSASites"
        }
      },
      {
        "displayName": "Surname",
        "name": "surname",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "User Is Inactive",
        "name": "inactive",
        "type": "boolean",
        "default": false
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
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
    "description": "Create a client"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a client"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a client"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many clients"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a client"
  }
]', '[
  {
    "name": "haloPSAApi",
    "required": true,
    "testedBy": "haloPSAApiCredentialTest"
  }
]', '[
  "main"
]', NULL, 1759383151);
