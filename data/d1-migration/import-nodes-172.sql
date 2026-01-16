-- Node Data Import for Cloudflare D1 (Part 172/525)
-- Generated: 2025-10-03T05:06:09.939Z
-- Nodes 172-172 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.helpScout', 'n8n-nodes-base', 'Help Scout', 'Consume Help Scout API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "conversation",
    "options": [
      {
        "name": "Conversation",
        "value": "conversation"
      },
      {
        "name": "Customer",
        "value": "customer"
      },
      {
        "name": "Mailbox",
        "value": "mailbox"
      },
      {
        "name": "Thread",
        "value": "thread"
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
        "description": "Create a new conversation",
        "action": "Create a conversation"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a conversation",
        "action": "Delete a conversation"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a conversation",
        "action": "Get a conversation"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many conversations",
        "action": "Get many conversations"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "conversation"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Mailbox Name or ID",
    "name": "mailboxId",
    "type": "options",
    "default": "",
    "description": "ID of a mailbox where the conversation is being created. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "conversation"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getMailboxes"
    }
  },
  {
    "displayName": "Status",
    "name": "status",
    "type": "options",
    "default": "",
    "description": "Conversation status",
    "options": [
      {
        "name": "Active",
        "value": "active"
      },
      {
        "name": "Closed",
        "value": "closed"
      },
      {
        "name": "Pending",
        "value": "pending"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "conversation"
        ]
      }
    }
  },
  {
    "displayName": "Subject",
    "name": "subject",
    "type": "string",
    "default": "",
    "description": "Conversation’s subject",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "conversation"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "",
    "description": "Conversation type",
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
        "name": "Phone",
        "value": "phone"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "conversation"
        ]
      }
    }
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the response only contain the ID to resource. If this option gets activated, it will resolve the data automatically.",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "conversation"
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
        "displayName": "Assign To",
        "name": "assignTo",
        "type": "number",
        "default": 0,
        "description": "The Help Scout user assigned to the conversation"
      },
      {
        "displayName": "Auto Reply",
        "name": "autoReply",
        "type": "boolean",
        "default": false,
        "description": "Whether set to true, an auto reply will be sent as long as there is at least one customer thread in the conversation"
      },
      {
        "displayName": "Closed At",
        "name": "closedAt",
        "type": "dateTime",
        "default": "",
        "description": "When the conversation was closed, only applicable for imported conversations"
      },
      {
        "displayName": "Created At",
        "name": "createdAt",
        "type": "dateTime",
        "default": "",
        "description": "When this conversation was created - ISO 8601 date time"
      },
      {
        "displayName": "Customer Email",
        "name": "customerEmail",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Customer ID",
        "name": "customerId",
        "type": "number",
        "default": 0
      },
      {
        "displayName": "Imported",
        "name": "imported",
        "type": "boolean",
        "default": false,
        "description": "Whether set to true, no outgoing emails or notifications will be generated"
      },
      {
        "displayName": "Tag Names or IDs",
        "name": "tags",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getTags"
        },
        "default": [],
        "description": "List of tags to be added to the conversation. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "User ID",
        "name": "user",
        "type": "number",
        "default": 0,
        "description": "ID of the user who is adding the conversation and threads"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "conversation"
        ]
      }
    }
  },
  {
    "displayName": "Threads",
    "name": "threadsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Thread",
        "name": "threadsValues",
        "values": [
          {
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "options": [
              {
                "name": "Chat",
                "value": "chat"
              },
              {
                "name": "Customer",
                "value": "customer"
              },
              {
                "name": "Note",
                "value": "note"
              },
              {
                "name": "Phone",
                "value": "phone"
              },
              {
                "name": "Reply",
                "value": "reply"
              }
            ],
            "default": ""
          },
          {
            "displayName": "Text",
            "name": "text",
            "type": "string",
            "default": "",
            "description": "The message text"
          },
          {
            "displayName": "Bcc",
            "name": "bcc",
            "displayOptions": {
              "show": {
                "type": [
                  "customer"
                ]
              }
            },
            "type": "string",
            "typeOptions": {
              "multipleValues": true,
              "multipleValueButtonText": "Add Email"
            },
            "default": [],
            "description": "Email addresses"
          },
          {
            "displayName": "Cc",
            "name": "cc",
            "displayOptions": {
              "show": {
                "type": [
                  "customer"
                ]
              }
            },
            "type": "string",
            "typeOptions": {
              "multipleValues": true,
              "multipleValueButtonText": "Add Email"
            },
            "default": [],
            "description": "Email addresses"
          },
          {
            "displayName": "Draft",
            "name": "draft",
            "displayOptions": {
              "show": {
                "type": [
                  "reply"
                ]
              }
            },
            "type": "boolean",
            "default": false,
            "description": "Whether true, a draft reply is created"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "conversation"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Conversation ID",
    "name": "conversationId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "conversation"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Conversation ID",
    "name": "conversationId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "conversation"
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
          "conversation"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "conversation"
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Assign To",
        "name": "assignTo",
        "type": "number",
        "default": 0,
        "description": "Filters conversations by assignee ID"
      },
      {
        "displayName": "Embed",
        "name": "embed",
        "type": "options",
        "options": [
          {
            "name": "Threads",
            "value": "threads"
          }
        ],
        "default": "",
        "description": "Allows embedding/loading of sub-entities"
      },
      {
        "displayName": "Folder ID",
        "name": "folder",
        "type": "string",
        "default": "",
        "description": "Filters conversations from a specific folder ID"
      },
      {
        "displayName": "Mailbox ID",
        "name": "mailbox",
        "type": "string",
        "default": "",
        "description": "Filters conversations from a specific mailbox"
      },
      {
        "displayName": "Modified Since",
        "name": "modifiedSince",
        "type": "dateTime",
        "default": "",
        "description": "Returns only conversations that were modified after this date"
      },
      {
        "displayName": "Number",
        "name": "number",
        "type": "number",
        "default": 0,
        "typeOptions": {
          "minValue": 0
        },
        "description": "Looks up conversation by conversation number"
      },
      {
        "displayName": "Query",
        "name": "query",
        "type": "string",
        "default": "",
        "description": "Advanced search <a href=\"https://developer.helpscout.com/mailbox-api/endpoints/conversations/list/#query\">Examples</a>"
      },
      {
        "displayName": "Sort Field",
        "name": "sortField",
        "type": "options",
        "options": [
          {
            "name": "Created At",
            "value": "createdAt"
          },
          {
            "name": "Customer Email",
            "value": "customerEmail"
          },
          {
            "name": "Customer Name",
            "value": "customerName"
          },
          {
            "name": "Mailbox ID",
            "value": "mailboxid"
          },
          {
            "name": "Modified At",
            "value": "modifiedAt"
          },
          {
            "name": "Number",
            "value": "number"
          },
          {
            "name": "Score",
            "value": "score"
          },
          {
            "name": "Status",
            "value": "status"
          },
          {
            "name": "Subject",
            "value": "subject"
          }
        ],
        "default": "",
        "description": "Sorts the result by specified field"
      },
      {
        "displayName": "Sort Order",
        "name": "sortOrder",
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
        "default": "desc"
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
            "name": "All",
            "value": "all"
          },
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
            "name": "Spam",
            "value": "spam"
          }
        ],
        "default": "active",
        "description": "Filter conversation by status"
      },
      {
        "displayName": "Tag Names or IDs",
        "name": "tags",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getTags"
        },
        "default": [],
        "description": "Filter conversation by tags. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "conversation"
        ],
        "operation": [
          "getAll"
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
        "description": "Create a new customer",
        "action": "Create a customer"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a customer",
        "action": "Get a customer"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many customers",
        "action": "Get many customers"
      },
      {
        "name": "Properties",
        "value": "properties",
        "description": "Get customer property definitions",
        "action": "Get customer properties"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a customer",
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
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the response only contain the ID to resource. If this option gets activated, it will resolve the data automatically.",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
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
        "displayName": "Age",
        "name": "age",
        "type": "number",
        "typeOptions": {
          "minValue": 1
        },
        "default": 1,
        "description": "Customer’s age"
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "First name of the customer. When defined it must be between 1 and 40 characters."
      },
      {
        "displayName": "Gender",
        "name": "gender",
        "type": "options",
        "options": [
          {
            "name": "Female",
            "value": "female"
          },
          {
            "name": "Male",
            "value": "male"
          },
          {
            "name": "Unknown",
            "value": "unknown"
          }
        ],
        "default": "",
        "description": "Gender of this customer"
      },
      {
        "displayName": "Job Title",
        "name": "jobTitle",
        "type": "string",
        "default": "",
        "description": "Job title. Max length 60 characters."
      },
      {
        "displayName": "Last Name",
        "name": "lastName",
        "type": "string",
        "default": "",
        "description": "Last name of the customer"
      },
      {
        "displayName": "Location",
        "name": "location",
        "type": "string",
        "default": "",
        "description": "Location of the customer"
      },
      {
        "displayName": "Notes",
        "name": "background",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Organization",
        "name": "organization",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Photo Url",
        "name": "photoUrl",
        "type": "string",
        "default": "",
        "description": "URL of the customer’s photo"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
        ]
      }
    }
  },
  {
    "displayName": "Address",
    "name": "addressUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Address",
        "name": "addressValue",
        "values": [
          {
            "displayName": "Line 1",
            "name": "line1",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Line 2",
            "name": "line2",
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
            "displayName": "Country Name or ID",
            "name": "country",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getCountriesCodes"
            },
            "default": ""
          },
          {
            "displayName": "Postal Code",
            "name": "postalCode",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
        ]
      }
    }
  },
  {
    "displayName": "Chat Handles",
    "name": "chatsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Chat Handle",
        "name": "chatsValues",
        "values": [
          {
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "options": [
              {
                "name": "AIM",
                "value": "aim"
              },
              {
                "name": "Google Talk",
                "value": "gtalk"
              },
              {
                "name": "ICQ",
                "value": "icq"
              },
              {
                "name": "MSN",
                "value": "msn"
              },
              {
                "name": "Other",
                "value": "other"
              },
              {
                "name": "QQ",
                "value": "qq"
              },
              {
                "name": "Skype",
                "value": "skype"
              },
              {
                "name": "XMPP",
                "value": "xmpp"
              },
              {
                "name": "Yahoo",
                "value": "yahoo"
              }
            ],
            "description": "Chat type",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Chat handle"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Emails",
    "name": "emailsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Email",
        "name": "emailsValues",
        "values": [
          {
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "options": [
              {
                "name": "Home",
                "value": "home"
              },
              {
                "name": "Other",
                "value": "other"
              },
              {
                "name": "Work",
                "value": "work"
              }
            ],
            "description": "Location for this email address",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Email"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Phones",
    "name": "phonesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Email",
        "name": "phonesValues",
        "values": [
          {
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "options": [
              {
                "name": "Fax",
                "value": "fax"
              },
              {
                "name": "Home",
                "value": "home"
              },
              {
                "name": "Other",
                "value": "other"
              },
              {
                "name": "Pager",
                "value": "pager"
              },
              {
                "name": "Work",
                "value": "work"
              }
            ],
            "description": "Location for this phone",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Phone"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Social Profiles",
    "name": "socialProfilesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Social Profile",
        "name": "socialProfilesValues",
        "values": [
          {
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "options": [
              {
                "name": "About Me",
                "value": "aboutMe"
              },
              {
                "name": "Facebook",
                "value": "facebook"
              },
              {
                "name": "Flickr",
                "value": "flickr"
              },
              {
                "name": "Forsquare",
                "value": "forsquare"
              },
              {
                "name": "Google",
                "value": "google"
              },
              {
                "name": "Google Plus",
                "value": "googleplus"
              },
              {
                "name": "Linkedin",
                "value": "linkedin"
              },
              {
                "name": "Other",
                "value": "other"
              },
              {
                "name": "Quora",
                "value": "quora"
              },
              {
                "name": "Tungleme",
                "value": "tungleme"
              },
              {
                "name": "Twitter",
                "value": "twitter"
              },
              {
                "name": "Youtube",
                "value": "youtube"
              }
            ],
            "description": "Type of social profile",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Social Profile handle (URL for example)"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Websites",
    "name": "websitesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Website",
        "name": "websitesValues",
        "values": [
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Website URL"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "customer"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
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
          "customer"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "customer"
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "Filters customers by first name"
      },
      {
        "displayName": "Last Name",
        "name": "lastName",
        "type": "string",
        "default": "",
        "description": "Filters customers by last name"
      },
      {
        "displayName": "Mailbox ID",
        "name": "mailbox",
        "type": "string",
        "default": "",
        "description": "Filters customers from a specific mailbox"
      },
      {
        "displayName": "Modified Since",
        "name": "modifiedSince",
        "type": "dateTime",
        "default": "",
        "description": "Returns only customers that were modified after this date"
      },
      {
        "displayName": "Sort Field",
        "name": "sortField",
        "type": "options",
        "options": [
          {
            "name": "Score",
            "value": "score"
          },
          {
            "name": "First Name",
            "value": "firstName"
          },
          {
            "name": "Last Name",
            "value": "lastName"
          },
          {
            "name": "Modified At",
            "value": "modifiedAt"
          }
        ],
        "default": "score",
        "description": "Sorts the result by specified field"
      },
      {
        "displayName": "Sort Order",
        "name": "sortOrder",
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
        "default": "desc"
      },
      {
        "displayName": "Query",
        "name": "query",
        "type": "string",
        "default": "",
        "description": "Advanced search <a href=\"https://developer.helpscout.com/mailbox-api/endpoints/customers/list/#query\">Examples</a>"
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
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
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
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "customer"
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
        "displayName": "Age",
        "name": "age",
        "type": "number",
        "typeOptions": {
          "minValue": 1
        },
        "default": 1,
        "description": "Customer’s age"
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "First name of the customer. When defined it must be between 1 and 40 characters."
      },
      {
        "displayName": "Gender",
        "name": "gender",
        "type": "options",
        "options": [
          {
            "name": "Female",
            "value": "female"
          },
          {
            "name": "Male",
            "value": "male"
          },
          {
            "name": "Unknown",
            "value": "unknown"
          }
        ],
        "default": "",
        "description": "Gender of this customer"
      },
      {
        "displayName": "Job Title",
        "name": "jobTitle",
        "type": "string",
        "default": "",
        "description": "Job title. Max length 60 characters."
      },
      {
        "displayName": "Last Name",
        "name": "lastName",
        "type": "string",
        "default": "",
        "description": "Last name of the customer"
      },
      {
        "displayName": "Location",
        "name": "location",
        "type": "string",
        "default": "",
        "description": "Location of the customer"
      },
      {
        "displayName": "Notes",
        "name": "background",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Organization",
        "name": "organization",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Photo Url",
        "name": "photoUrl",
        "type": "string",
        "default": "",
        "description": "URL of the customer’s photo"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "customer"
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
        "description": "Get data of a mailbox",
        "action": "Get a mailbox"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many mailboxes",
        "action": "Get many mailboxes"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "mailbox"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Mailbox ID",
    "name": "mailboxId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "mailbox"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "mailbox"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "mailbox"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new chat thread",
        "action": "Create a thread"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many chat threads",
        "action": "Get many threads"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "thread"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Conversation ID",
    "name": "conversationId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "thread"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Chat",
        "value": "chat"
      },
      {
        "name": "Customer",
        "value": "customer"
      },
      {
        "name": "Note",
        "value": "note"
      },
      {
        "name": "Phone",
        "value": "phone"
      },
      {
        "name": "Reply",
        "value": "reply"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "thread"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The chat text",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "thread"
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
        "displayName": "Created At",
        "name": "createdAt",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "Customer Email",
        "name": "customerEmail",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Customer ID",
        "name": "customerId",
        "type": "number",
        "default": 0
      },
      {
        "displayName": "Draft",
        "name": "draft",
        "type": "boolean",
        "default": false,
        "displayOptions": {
          "show": {
            "/type": [
              "note"
            ]
          }
        },
        "description": "Whether a draft reply is created"
      },
      {
        "displayName": "Imported",
        "name": "imported",
        "type": "boolean",
        "default": false,
        "description": "Whether no outgoing emails or notifications will be generated"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "thread"
        ]
      }
    }
  },
  {
    "displayName": "Attachments",
    "name": "attachmentsUi",
    "type": "fixedCollection",
    "default": {},
    "description": "Array of supported attachments to add to the message",
    "options": [
      {
        "name": "attachmentsValues",
        "displayName": "Attachments Values",
        "values": [
          {
            "displayName": "FileName",
            "name": "fileName",
            "type": "string",
            "default": "",
            "description": "Attachment’s file name"
          },
          {
            "displayName": "Mime Type",
            "name": "mimeType",
            "type": "string",
            "default": "",
            "description": "Attachment’s mime type"
          },
          {
            "displayName": "Data",
            "name": "data",
            "type": "string",
            "default": "",
            "placeholder": "ZXhhbXBsZSBmaWxl",
            "description": "Base64-encoded stream of data"
          }
        ]
      },
      {
        "name": "attachmentsBinary",
        "displayName": "Attachments Binary",
        "values": [
          {
            "displayName": "Property",
            "name": "property",
            "type": "string",
            "default": "data",
            "description": "Name of the binary properties which contain data which should be added to email as attachment"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "thread"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Conversation ID",
    "name": "conversationId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "thread"
        ],
        "operation": [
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "thread"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "thread"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new conversation"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a conversation"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a conversation"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many conversations"
  }
]', '[
  {
    "name": "helpScoutOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
