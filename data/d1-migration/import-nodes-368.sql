-- Node Data Import for Cloudflare D1 (Part 368/525)
-- Generated: 2025-10-03T05:06:11.217Z
-- Nodes 368-368 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.syncroMsp', 'n8n-nodes-base', 'SyncroMSP', 'Manage contacts, tickets and more from Syncro MSP', 'output', 'programmatic', 0, 0, NULL, 0, 0, 1, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "contact",
    "options": [
      {
        "name": "Contact",
        "value": "contact"
      },
      {
        "name": "Customer",
        "value": "customer"
      },
      {
        "name": "RMM",
        "value": "rmm"
      },
      {
        "name": "Ticket",
        "value": "ticket"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create new customer",
        "action": "Create a customer"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete customer",
        "action": "Delete a customer"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve customer",
        "action": "Get a customer"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many customers",
        "action": "Get many customers"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update customer",
        "action": "Update a customer"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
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
          "customer"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 25,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Business Name",
        "name": "businessName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": ""
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Include Disabled",
        "name": "includeDisabled",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Last Name",
        "name": "lastname",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Search Query",
        "name": "query",
        "type": "string",
        "default": "",
        "placeholder": "John Doe",
        "description": "Search query, it can be anything related to customer data like name etc"
      },
      {
        "displayName": "Sort",
        "name": "sort",
        "type": "string",
        "default": "",
        "placeholder": "firstname ASC",
        "description": "Customer field to order by, eg: \"firstname ASC\", \"city DESC\" etc"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Cutomer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "description": "Get specific customer by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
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
        "displayName": "Address",
        "name": "address",
        "placeholder": "Add Address Fields",
        "type": "fixedCollection",
        "default": {},
        "options": [
          {
            "displayName": "Address Fields",
            "name": "addressFields",
            "values": [
              {
                "displayName": "Line 1",
                "name": "address",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Line 2",
                "name": "address2",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "City",
                "name": "city",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "State",
                "name": "state",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "ZIP",
                "name": "zip",
                "type": "string",
                "default": ""
              }
            ]
          }
        ]
      },
      {
        "displayName": "Business Name",
        "name": "businessName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Get SMS",
        "name": "getSms",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Invoice Emails",
        "name": "invoiceCcEmails",
        "type": "string",
        "typeOptions": {
          "multipleValues": true,
          "multipleValueButtonText": "Add Email"
        },
        "default": ""
      },
      {
        "displayName": "Last Name",
        "name": "lastname",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "No Email",
        "name": "noEmail",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Notification Email",
        "name": "notificationEmail",
        "type": "string",
        "default": "",
        "displayOptions": {
          "show": {
            "noEmail": [
              false
            ]
          }
        }
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Referred By",
        "name": "referredBy",
        "type": "string",
        "default": "",
        "description": "Source from which customer is referred to the platform like Linkedin, Google, Customer name etc"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "description": "Delete a specific customer by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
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
        "displayName": "Address",
        "name": "address",
        "placeholder": "Add Address Fields",
        "type": "fixedCollection",
        "default": {},
        "options": [
          {
            "displayName": "Address Fields",
            "name": "addressFields",
            "values": [
              {
                "displayName": "Line 1",
                "name": "address",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Line 2",
                "name": "address2",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "City",
                "name": "city",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "State",
                "name": "state",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "ZIP",
                "name": "zip",
                "type": "string",
                "default": ""
              }
            ]
          }
        ]
      },
      {
        "displayName": "Business Name",
        "name": "businessName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": ""
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Get SMS",
        "name": "getSms",
        "type": "boolean",
        "default": true
      },
      {
        "displayName": "Invoice Emails",
        "name": "invoiceCcEmails",
        "type": "string",
        "typeOptions": {
          "multipleValues": true,
          "multipleValueButtonText": "Add Email"
        },
        "default": ""
      },
      {
        "displayName": "Last Name",
        "name": "lastName",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "No Email",
        "name": "noEmail",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Notification Email",
        "name": "notificationEmail",
        "type": "string",
        "default": "",
        "displayOptions": {
          "show": {
            "noEmail": [
              false
            ]
          }
        }
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Referred By",
        "name": "referredBy",
        "type": "string",
        "default": "",
        "description": "Source from which customer is referred to the platform like Linkedin, Google, Customer name etc"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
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
    "default": "getAll",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create new ticket",
        "action": "Create a ticket"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete ticket",
        "action": "Delete a ticket"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve ticket",
        "action": "Get a ticket"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many tickets",
        "action": "Get many tickets"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update ticket",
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
    },
    "noDataExpression": true
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 25,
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
      "minValue": 1
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Search Query",
        "name": "query",
        "type": "string",
        "default": "",
        "placeholder": "John Doe",
        "description": "Search query, it can be anything related to ticket data like user etc"
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Customer Reply",
            "value": "Customer Reply"
          },
          {
            "name": "In Progress",
            "value": "In Progress"
          },
          {
            "name": "New",
            "value": "New"
          },
          {
            "name": "Resolved",
            "value": "Resolved"
          },
          {
            "name": "Scheduled",
            "value": "Scheduled"
          },
          {
            "name": "Waiting for Parts",
            "value": "Waiting for Parts"
          },
          {
            "name": "Waiting on Customer",
            "value": "Waiting on Customer"
          }
        ],
        "default": "New"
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
    "displayName": "Customer ID",
    "name": "customerId",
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
    "displayName": "Subject",
    "name": "subject",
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
        "displayName": "Asset ID",
        "name": "assetId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Assign to Contact",
        "name": "contactId",
        "type": "string",
        "default": "",
        "description": "The ID of the contact you want to assign the ticket to"
      },
      {
        "displayName": "Issue Type",
        "name": "issueType",
        "type": "options",
        "options": [
          {
            "name": "Contract Work",
            "value": "Contract Work"
          },
          {
            "name": "Network Project",
            "value": "Network Project"
          },
          {
            "name": "Other",
            "value": "Other"
          },
          {
            "name": "Regular Maintenance",
            "value": "Regular Maintenance"
          },
          {
            "name": "Remote Support",
            "value": "Remote Support"
          }
        ],
        "default": ""
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Customer Reply",
            "value": "Customer Reply"
          },
          {
            "name": "In Progress",
            "value": "In Progress"
          },
          {
            "name": "New",
            "value": "New"
          },
          {
            "name": "Resolved",
            "value": "Resolved"
          },
          {
            "name": "Scheduled",
            "value": "Scheduled"
          },
          {
            "name": "Waiting for Parts",
            "value": "Waiting for Parts"
          },
          {
            "name": "Waiting on Customer",
            "value": "Waiting on Customer"
          }
        ],
        "default": "New",
        "description": "If used along the parameter Search Query, only Search Query will be applied"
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
    "description": "Get specific customer by ID",
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Ticket ID",
    "name": "ticketId",
    "type": "string",
    "default": "",
    "description": "Delete a specific customer by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "ticket"
        ],
        "operation": [
          "delete"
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
        "displayName": "Asset ID",
        "name": "assetId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Assign to Contact",
        "name": "contactId",
        "type": "string",
        "default": "",
        "description": "The ID of the contact you want to assign the ticket to"
      },
      {
        "displayName": "Customer ID",
        "name": "customerId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Due Date",
        "name": "dueDate",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "Issue Type",
        "name": "issueType",
        "type": "options",
        "options": [
          {
            "name": "Contract Work",
            "value": "Contract Work"
          },
          {
            "name": "Network Project",
            "value": "Network Project"
          },
          {
            "name": "Other",
            "value": "Other"
          },
          {
            "name": "Regular Maintenance",
            "value": "Regular Maintenance"
          },
          {
            "name": "Remote Support",
            "value": "Remote Support"
          }
        ],
        "default": ""
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Customer Reply",
            "value": "Customer Reply"
          },
          {
            "name": "In Progress",
            "value": "In Progress"
          },
          {
            "name": "New",
            "value": "New"
          },
          {
            "name": "Resolved",
            "value": "Resolved"
          },
          {
            "name": "Scheduled",
            "value": "Scheduled"
          },
          {
            "name": "Waiting for Parts",
            "value": "Waiting for Parts"
          },
          {
            "name": "Waiting on Customer",
            "value": "Waiting on Customer"
          }
        ],
        "default": "New"
      },
      {
        "displayName": "Subject",
        "name": "subject",
        "type": "string",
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
    "default": "getAll",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create new contact",
        "action": "Create a contact"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete contact",
        "action": "Delete a contact"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve contact",
        "action": "Get a contact"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many contacts",
        "action": "Get many contacts"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update contact",
        "action": "Update a contact"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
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
          "contact"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 25,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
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
        "displayName": "Address",
        "name": "address",
        "placeholder": "Add Address Fields",
        "type": "fixedCollection",
        "default": {},
        "options": [
          {
            "displayName": "Address Fields",
            "name": "addressFields",
            "values": [
              {
                "displayName": "Line 1",
                "name": "address",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Line 2",
                "name": "address2",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "City",
                "name": "city",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "State",
                "name": "state",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "ZIP",
                "name": "zip",
                "type": "string",
                "default": ""
              }
            ]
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
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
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
    "description": "Get specific contact by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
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
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Address",
        "name": "address",
        "placeholder": "Add Address Fields",
        "type": "fixedCollection",
        "default": {},
        "options": [
          {
            "displayName": "Address Fields",
            "name": "addressFields",
            "values": [
              {
                "displayName": "Line 1",
                "name": "address",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Line 2",
                "name": "address2",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "City",
                "name": "city",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "State",
                "name": "state",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "ZIP",
                "name": "zip",
                "type": "string",
                "default": ""
              }
            ]
          }
        ]
      },
      {
        "displayName": "Customer ID",
        "name": "customerId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": ""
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
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": ""
      }
    ],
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
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
    "description": "Delete a specific contact by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "delete"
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
        "name": "Create",
        "value": "create",
        "description": "Create new RMM Alert",
        "action": "Create an RMM alert"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete RMM Alert",
        "action": "Delete an RMM alert"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve RMM Alert",
        "action": "Get an RMM alert"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many RMM Alerts",
        "action": "Get many RMM alerts"
      },
      {
        "name": "Mute",
        "value": "mute",
        "description": "Mute RMM Alert",
        "action": "Mute an RMM alert"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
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
          "rmm"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 25,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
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
      "minValue": 1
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
            "name": "All",
            "value": "all"
          },
          {
            "name": "Resolved",
            "value": "resolved"
          }
        ],
        "default": "all"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "RMM Alert ID",
    "name": "alertId",
    "type": "string",
    "default": "",
    "description": "Get specific RMM alert by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Asset ID",
    "name": "assetId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Description",
    "name": "description",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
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
        "displayName": "Resolved",
        "name": "resolved",
        "type": "boolean",
        "default": false
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "RMM Alert ID",
    "name": "alertId",
    "type": "string",
    "default": "",
    "description": "Delete the RMM alert by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "RMM Alert ID",
    "name": "alertId",
    "type": "string",
    "default": "",
    "description": "Mute the RMM alert by ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "mute"
        ]
      }
    }
  },
  {
    "displayName": "Mute Period",
    "name": "muteFor",
    "type": "options",
    "default": "",
    "description": "Length of time to mute alert for",
    "options": [
      {
        "name": "1 Hour",
        "value": "1-hour"
      },
      {
        "name": "1 Day",
        "value": "1-day"
      },
      {
        "name": "2 Days",
        "value": "2-days"
      },
      {
        "name": "1 Week",
        "value": "1-week"
      },
      {
        "name": "2 Weeks",
        "value": "2-weeks"
      },
      {
        "name": "1 Month",
        "value": "1-month"
      },
      {
        "name": "Forever",
        "value": "forever"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "rmm"
        ],
        "operation": [
          "mute"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create new customer"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete customer"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Retrieve customer"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Retrieve many customers"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update customer"
  }
]', '[
  {
    "name": "syncroMspApi",
    "required": true,
    "testedBy": "syncroMspApiCredentialTest"
  }
]', '[
  "main"
]', NULL, 1759383155);
