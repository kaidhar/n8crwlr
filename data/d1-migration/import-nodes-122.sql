-- Node Data Import for Cloudflare D1 (Part 122/525)
-- Generated: 2025-10-03T05:06:09.608Z
-- Nodes 122-122 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.freshdesk', 'n8n-nodes-base', 'Freshdesk', 'Consume Freshdesk API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "ticket",
    "options": [
      {
        "name": "Contact",
        "value": "contact"
      },
      {
        "name": "Ticket",
        "value": "ticket"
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
        "description": "Create a new ticket",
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
    "required": true,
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
    "displayName": "Requester Identification",
    "name": "requester",
    "type": "options",
    "default": "requesterId",
    "options": [
      {
        "name": "Email",
        "value": "email",
        "description": "Email address of the requester. If no contact exists with this email address in Freshdesk, it will be added as a new contact."
      },
      {
        "name": "Facebook ID",
        "value": "facebookId",
        "description": "Facebook ID of the requester. If no contact exists with this facebook_id, then a new contact will be created."
      },
      {
        "name": "Phone",
        "value": "phone",
        "description": "Phone number of the requester. If no contact exists with this phone number in Freshdesk, it will be added as a new contact. If the phone number is set and the email address is not, then the name attribute is mandatory."
      },
      {
        "name": "Requester ID",
        "value": "requesterId",
        "description": "User ID of the requester. For existing contacts, the requester_id can be passed instead of the requester''s email."
      },
      {
        "name": "Twitter ID",
        "value": "twitterId",
        "description": "Twitter handle of the requester. If no contact exists with this handle in Freshdesk, it will be added as a new contact."
      },
      {
        "name": "Unique External ID",
        "value": "uniqueExternalId",
        "description": "External ID of the requester. If no contact exists with this external ID in Freshdesk, they will be added as a new contact."
      }
    ],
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
    "displayName": "Value",
    "name": "requesterIdentificationValue",
    "type": "string",
    "default": "",
    "description": "Value of the identification selected",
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
    "displayName": "Status",
    "name": "status",
    "type": "options",
    "default": "pending",
    "options": [
      {
        "name": "Closed",
        "value": "closed"
      },
      {
        "name": "Open",
        "value": "open"
      },
      {
        "name": "Pending",
        "value": "pending"
      },
      {
        "name": "Resolved",
        "value": "resolved"
      }
    ],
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
    "displayName": "Priority",
    "name": "priority",
    "type": "options",
    "default": "low",
    "options": [
      {
        "name": "Low",
        "value": "low"
      },
      {
        "name": "Medium",
        "value": "medium"
      },
      {
        "name": "High",
        "value": "high"
      },
      {
        "name": "Urgent",
        "value": "urgent"
      }
    ],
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
    "displayName": "Source",
    "name": "source",
    "type": "options",
    "default": "portal",
    "description": "The channel through which the ticket was created",
    "options": [
      {
        "name": "Chat",
        "value": "chat"
      },
      {
        "name": "Email",
        "value": "email"
      },
      {
        "name": "Feedback Widget",
        "value": "feedbackWidget"
      },
      {
        "name": "Mobihelp",
        "value": "mobileHelp"
      },
      {
        "name": "Outbound Email",
        "value": "OutboundEmail"
      },
      {
        "name": "Phone",
        "value": "phone"
      },
      {
        "name": "Portal",
        "value": "portal"
      }
    ],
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Agent Name or ID",
        "name": "agent",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getAgents"
        },
        "description": "ID of the agent to whom the ticket has been assigned. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "CC Emails",
        "name": "ccEmails",
        "type": "string",
        "default": "",
        "description": "Separated by a comma (,) email addresses added in the ''cc'' field of the incoming ticket email"
      },
      {
        "displayName": "Company Name or ID",
        "name": "company",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getCompanies"
        },
        "description": "Company ID of the requester. This attribute can only be set if the Multiple Companies feature is enabled (Estate plan and above). Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "typeOptions": {
          "rows": 5
        },
        "description": "HTML content of the ticket"
      },
      {
        "displayName": "Due By",
        "name": "dueBy",
        "type": "dateTime",
        "default": "",
        "description": "Timestamp that denotes when the ticket is due to be resolved"
      },
      {
        "displayName": "Email Config ID",
        "name": "emailConfigId",
        "type": "number",
        "default": "",
        "description": "ID of email config which is used for this ticket. (i.e., support@yourcompany.com/sales@yourcompany.com) If product_id is given and email_config_id is not given, product''s primary email_config_id will be set."
      },
      {
        "displayName": "FR Due By",
        "name": "frDueBy",
        "type": "dateTime",
        "default": "",
        "description": "Timestamp that denotes when the first response is due"
      },
      {
        "displayName": "Group Name or ID",
        "name": "group",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getGroups"
        },
        "description": "ID of the group to which the ticket has been assigned. The default value is the ID of the group that is associated with the given email_config_id. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "placeholder": "",
        "description": "Name of the requester"
      },
      {
        "displayName": "Product Name or ID",
        "name": "product",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getProducts"
        },
        "description": "ID of the product to which the ticket is associated. It will be ignored if the email_config_id attribute is set in the request. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Subject",
        "name": "subject",
        "type": "string",
        "default": "",
        "placeholder": "",
        "description": "Subject of the ticket"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "description": "Separated by a comma (,) tags that have been associated with the ticket"
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "default": "Question",
        "description": "Helps categorize the ticket according to the different kinds of issues your support team deals with",
        "options": [
          {
            "name": "Feature Request",
            "value": "Feature Request"
          },
          {
            "name": "Incident",
            "value": "Incident"
          },
          {
            "name": "Problem",
            "value": "Problem"
          },
          {
            "name": "Question",
            "value": "Question"
          },
          {
            "name": "Refund",
            "value": "Refund"
          }
        ]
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
        "displayName": "Agent Name or ID",
        "name": "agent",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getAgents"
        },
        "description": "ID of the agent to whom the ticket has been assigned. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "CC Emails",
        "name": "ccEmails",
        "type": "string",
        "default": "",
        "description": "Separated by a comma (,) email addresses added in the ''cc'' field of the incoming ticket email"
      },
      {
        "displayName": "Company Name or ID",
        "name": "company",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getCompanies"
        },
        "description": "Company ID of the requester. This attribute can only be set if the Multiple Companies feature is enabled (Estate plan and above). Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Due By",
        "name": "dueBy",
        "type": "dateTime",
        "default": "",
        "description": "Timestamp that denotes when the ticket is due to be resolved"
      },
      {
        "displayName": "Email Config ID",
        "name": "emailConfigId",
        "type": "number",
        "default": "",
        "description": "ID of email config which is used for this ticket. (i.e., support@yourcompany.com/sales@yourcompany.com) If product_id is given and email_config_id is not given, product''s primary email_config_id will be set."
      },
      {
        "displayName": "FR Due By",
        "name": "frDueBy",
        "type": "dateTime",
        "default": "",
        "description": "Timestamp that denotes when the first response is due"
      },
      {
        "displayName": "Group Name or ID",
        "name": "group",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getGroups"
        },
        "description": "ID of the group to which the ticket has been assigned. The default value is the ID of the group that is associated with the given email_config_id. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "placeholder": "",
        "description": "Name of the requester"
      },
      {
        "displayName": "Product Name or ID",
        "name": "product",
        "type": "options",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getProducts"
        },
        "description": "ID of the product to which the ticket is associated. It will be ignored if the email_config_id attribute is set in the request. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Priority",
        "name": "priority",
        "type": "options",
        "options": [
          {
            "name": "Low",
            "value": "low"
          },
          {
            "name": "Medium",
            "value": "medium"
          },
          {
            "name": "High",
            "value": "high"
          },
          {
            "name": "Urgent",
            "value": "urgent"
          }
        ],
        "default": "low"
      },
      {
        "displayName": "Requester Identification",
        "name": "requester",
        "type": "options",
        "options": [
          {
            "name": "Email",
            "value": "email",
            "description": "Email address of the requester. If no contact exists with this email address in Freshdesk, it will be added as a new contact."
          },
          {
            "name": "Facebook ID",
            "value": "facebookId",
            "description": "Facebook ID of the requester. If no contact exists with this facebook_id, then a new contact will be created."
          },
          {
            "name": "Phone",
            "value": "phone",
            "description": "Phone number of the requester. If no contact exists with this phone number in Freshdesk, it will be added as a new contact. If the phone number is set and the email address is not, then the name attribute is mandatory."
          },
          {
            "name": "Requester ID",
            "value": "requesterId",
            "description": "User ID of the requester. For existing contacts, the requester_id can be passed instead of the requester''s email."
          },
          {
            "name": "Twitter ID",
            "value": "twitterId",
            "description": "Twitter handle of the requester. If no contact exists with this handle in Freshdesk, it will be added as a new contact."
          },
          {
            "name": "Unique External ID",
            "value": "uniqueExternalId",
            "description": "External ID of the requester. If no contact exists with this external ID in Freshdesk, they will be added as a new contact."
          }
        ],
        "default": "requesterId"
      },
      {
        "displayName": "Requester Value",
        "name": "requesterIdentificationValue",
        "type": "string",
        "default": "",
        "description": "Value of the identification selected"
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Open",
            "value": "open"
          },
          {
            "name": "Pending",
            "value": "pending"
          },
          {
            "name": "Resolved",
            "value": "resolved"
          },
          {
            "name": "Closed",
            "value": "closed"
          }
        ],
        "default": "pending"
      },
      {
        "displayName": "Source",
        "name": "source",
        "type": "options",
        "options": [
          {
            "name": "Chat",
            "value": "chat"
          },
          {
            "name": "Email",
            "value": "email"
          },
          {
            "name": "Feedback Widget",
            "value": "feedbackWidget"
          },
          {
            "name": "Mobihelp",
            "value": "mobileHelp"
          },
          {
            "name": "Outbound Email",
            "value": "OutboundEmail"
          },
          {
            "name": "Phone",
            "value": "phone"
          },
          {
            "name": "Portal",
            "value": "portal"
          }
        ],
        "default": "portal",
        "description": "The channel through which the ticket was created"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "description": "Separated by a comma (,) tags that have been associated with the ticket"
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "default": "Question",
        "description": "Helps categorize the ticket according to the different kinds of issues your support team deals with",
        "options": [
          {
            "name": "Feature Request",
            "value": "Feature Request"
          },
          {
            "name": "Incident",
            "value": "Incident"
          },
          {
            "name": "Problem",
            "value": "Problem"
          },
          {
            "name": "Question",
            "value": "Question"
          },
          {
            "name": "Refund",
            "value": "Refund"
          }
        ]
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
    "default": 5,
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
      "maxValue": 10
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Company ID",
        "name": "companyId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Include",
        "name": "include",
        "type": "multiOptions",
        "options": [
          {
            "name": "Company",
            "value": "company"
          },
          {
            "name": "Description",
            "value": "description"
          },
          {
            "name": "Requester",
            "value": "requester"
          },
          {
            "name": "Stats",
            "value": "stats"
          }
        ],
        "default": []
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "options",
        "options": [
          {
            "name": "ASC",
            "value": "asc"
          },
          {
            "name": "DESC",
            "value": "desc"
          }
        ],
        "default": "desc",
        "description": "Order sort attribute ascending or descending"
      },
      {
        "displayName": "Order By",
        "name": "orderBy",
        "type": "options",
        "options": [
          {
            "name": "Created At",
            "value": "createdAt"
          },
          {
            "name": "Due By",
            "value": "dueBy"
          },
          {
            "name": "Updated At",
            "value": "updatedAt"
          }
        ],
        "default": "",
        "description": "Sort collection by object attribute"
      },
      {
        "displayName": "Requester Email",
        "name": "requesterEmail",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Requester ID",
        "name": "requesterId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Updated Since",
        "name": "updatedSince",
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new contact",
        "action": "Create a contact"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a contact",
        "action": "Delete a contact"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a contact",
        "action": "Get a contact"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many contacts",
        "action": "Get many contacts"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a contact",
        "action": "Update a contact"
      }
    ],
    "required": true,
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
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name of the contact",
    "required": true,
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
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "Primary email address of the contact. If you want to associate additional email(s) with this contact, use the other_emails attribute.",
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
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
    "required": true,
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Address",
        "name": "address",
        "type": "string",
        "default": "",
        "description": "Address of the contact"
      },
      {
        "displayName": "Company ID",
        "name": "company_id",
        "type": "number",
        "default": "",
        "description": "ID of the primary company to which this contact belongs"
      },
      {
        "displayName": "Custom Fields",
        "name": "customFields",
        "type": "fixedCollection",
        "placeholder": "Add Custom Field",
        "typeOptions": {
          "multipleValues": true
        },
        "description": "Key value pairs containing the name and value of the custom field. Only dates in the format YYYY-MM-DD are accepted as input for custom date fields.",
        "default": [],
        "options": [
          {
            "displayName": "Custom Field",
            "name": "customField",
            "values": [
              {
                "displayName": "Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Custom Field''s name"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "Custom Field''s values"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "A small description of the contact"
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "displayOptions": {
          "show": {
            "/operation": [
              "update"
            ]
          }
        },
        "description": "Primary email address of the contact. If you want to associate additional email(s) with this contact, use the other_emails attribute."
      },
      {
        "displayName": "Job Title",
        "name": "job_title",
        "type": "string",
        "default": "",
        "description": "Job title of the contact"
      },
      {
        "displayName": "Language",
        "name": "language",
        "type": "string",
        "default": "",
        "description": "Language of the contact. Default language is \"en\". This attribute can only be set if the Multiple Language feature is enabled (Garden plan and above)."
      },
      {
        "displayName": "Mobile",
        "name": "mobile",
        "type": "string",
        "default": "",
        "description": "Mobile number of the contact"
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "displayOptions": {
          "show": {
            "/operation": [
              "update"
            ]
          }
        },
        "description": "Name of the contact"
      },
      {
        "displayName": "Other Companies",
        "name": "other_companies",
        "type": "string",
        "default": [],
        "typeOptions": {
          "multipleValues": true
        },
        "placeholder": "Add Company",
        "description": "Additional companies associated with the contact. This attribute can only be set if the Multiple Companies feature is enabled (Estate plan and above)."
      },
      {
        "displayName": "Other Emails",
        "name": "other_emails",
        "type": "string",
        "default": [],
        "typeOptions": {
          "multipleValues": true
        },
        "placeholder": "Add Email",
        "description": "Additional emails associated with the contact"
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": "",
        "description": "Telephone number of the contact"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": [],
        "typeOptions": {
          "multipleValues": true
        },
        "description": "Tags associated with this contact"
      },
      {
        "displayName": "Time Zone",
        "name": "time_zone",
        "type": "string",
        "default": "",
        "description": "Time zone of the contact. Default value is the time zone of the domain. This attribute can only be set if the Multiple Time Zone feature is enabled (Garden plan and above)."
      },
      {
        "displayName": "Twitter ID",
        "name": "twitter_id",
        "type": "string",
        "default": "",
        "description": "Twitter handle of the contact"
      },
      {
        "displayName": "Unique External ID",
        "name": "unique_external_id",
        "type": "string",
        "default": "",
        "description": "External ID of the contact"
      },
      {
        "displayName": "View All Tickets",
        "name": "view_all_tickets",
        "type": "boolean",
        "default": false,
        "description": "Whether the contact can see all the tickets that are associated with the company to which they belong"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create",
          "update"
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
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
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
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Company ID",
        "name": "company_id",
        "type": "number",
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
        "displayName": "Mobile",
        "name": "mobile",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "State",
        "name": "state",
        "type": "options",
        "default": "",
        "options": [
          {
            "name": "Blocked",
            "value": "blocked"
          },
          {
            "name": "Deleted",
            "value": "deleted"
          },
          {
            "name": "Unverified",
            "value": "unverified"
          },
          {
            "name": "Verified",
            "value": "verified"
          }
        ]
      },
      {
        "displayName": "Updated Since",
        "name": "updated_since",
        "type": "dateTime",
        "default": ""
      }
    ],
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
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new ticket"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a ticket"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a ticket"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many tickets"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a ticket"
  }
]', '[
  {
    "name": "freshdeskApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
