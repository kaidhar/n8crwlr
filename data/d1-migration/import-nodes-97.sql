-- Node Data Import for Cloudflare D1 (Part 97/525)
-- Generated: 2025-10-03T05:06:09.438Z
-- Nodes 97-97 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.emelia', 'n8n-nodes-base', 'Emelia', 'Consume the Emelia API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "campaign",
    "options": [
      {
        "name": "Campaign",
        "value": "campaign"
      },
      {
        "name": "Contact List",
        "value": "contactList"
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
        "name": "Add Contact",
        "value": "addContact",
        "action": "Add a contact to a campaign"
      },
      {
        "name": "Create",
        "value": "create",
        "action": "Create a campaign"
      },
      {
        "name": "Duplicate",
        "value": "duplicate",
        "action": "Duplicate a campaign"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a campaign"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many campaigns"
      },
      {
        "name": "Pause",
        "value": "pause",
        "action": "Pause a campaign"
      },
      {
        "name": "Start",
        "value": "start",
        "action": "Start a campaign"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Campaign Name or ID",
    "name": "campaignId",
    "type": "options",
    "default": [],
    "description": "The ID of the campaign to add the contact to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "addContact"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCampaigns"
    }
  },
  {
    "displayName": "Contact Email",
    "name": "contactEmail",
    "type": "string",
    "default": "",
    "description": "The email of the contact to add to the campaign",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "addContact"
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
                "displayName": "Field Name",
                "name": "fieldName",
                "type": "string",
                "default": "",
                "description": "The name of the field to add custom field to"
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
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "First name of the contact to add"
      },
      {
        "displayName": "Last Contacted",
        "name": "lastContacted",
        "type": "dateTime",
        "default": "",
        "description": "Last contacted date of the contact to add"
      },
      {
        "displayName": "Last Name",
        "name": "lastName",
        "type": "string",
        "default": "",
        "description": "Last name of the contact to add"
      },
      {
        "displayName": "Last Open",
        "name": "lastOpen",
        "type": "dateTime",
        "default": "",
        "description": "Last opened date of the contact to add"
      },
      {
        "displayName": "Last Replied",
        "name": "lastReplied",
        "type": "dateTime",
        "default": "",
        "description": "Last replied date of the contact to add"
      },
      {
        "displayName": "Mails Sent",
        "name": "mailsSent",
        "type": "number",
        "default": 0,
        "description": "Number of emails sent to the contact to add"
      },
      {
        "displayName": "Phone Number",
        "name": "phoneNumber",
        "type": "string",
        "default": "",
        "description": "Phone number of the contact to add"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "addContact"
        ]
      }
    }
  },
  {
    "displayName": "Campaign Name",
    "name": "campaignName",
    "type": "string",
    "default": "",
    "description": "The name of the campaign to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Campaign ID",
    "name": "campaignId",
    "type": "string",
    "default": "",
    "description": "The ID of the campaign to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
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
          "campaign"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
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
    "displayName": "Campaign ID",
    "name": "campaignId",
    "type": "string",
    "default": "",
    "description": "The ID of the campaign to pause. The campaign must be in RUNNING mode.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "pause"
        ]
      }
    }
  },
  {
    "displayName": "Campaign ID",
    "name": "campaignId",
    "type": "string",
    "default": "",
    "description": "The ID of the campaign to start. Email provider and contacts must be set.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "start"
        ]
      }
    }
  },
  {
    "displayName": "Campaign Name or ID",
    "name": "campaignId",
    "type": "options",
    "default": "",
    "description": "The ID of the campaign to duplicate. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "duplicate"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCampaigns"
    }
  },
  {
    "displayName": "New Campaign Name",
    "name": "campaignName",
    "type": "string",
    "default": "",
    "description": "The name of the new campaign to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "duplicate"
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
        "displayName": "Copy Contacts",
        "name": "copyContacts",
        "type": "boolean",
        "default": false,
        "description": "Whether to copy all the contacts from the original campaign"
      },
      {
        "displayName": "Copy Email Provider",
        "name": "copyProvider",
        "type": "boolean",
        "default": true,
        "description": "Whether to set the same email provider than the original campaign"
      },
      {
        "displayName": "Copy Email Sequence",
        "name": "copyMails",
        "type": "boolean",
        "default": true,
        "description": "Whether to copy all the steps of the email sequence from the original campaign"
      },
      {
        "displayName": "Copy Global Settings",
        "name": "copySettings",
        "type": "boolean",
        "default": true,
        "description": "Whether to copy all the general settings from the original campaign"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "duplicate"
        ],
        "resource": [
          "campaign"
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
        "name": "Add",
        "value": "add",
        "action": "Add a contact list"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many contact lists"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contactList"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Contact List Name or ID",
    "name": "contactListId",
    "type": "options",
    "default": [],
    "description": "The ID of the contact list to add the contact to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contactList"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getContactLists"
    }
  },
  {
    "displayName": "Contact Email",
    "name": "contactEmail",
    "type": "string",
    "default": "",
    "description": "The email of the contact to add to the contact list",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contactList"
        ],
        "operation": [
          "add"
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
                "displayName": "Field Name",
                "name": "fieldName",
                "type": "string",
                "default": "",
                "description": "The name of the field to add custom field to"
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
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "First name of the contact to add"
      },
      {
        "displayName": "Last Contacted",
        "name": "lastContacted",
        "type": "dateTime",
        "default": "",
        "description": "Last contacted date of the contact to add"
      },
      {
        "displayName": "Last Name",
        "name": "lastName",
        "type": "string",
        "default": "",
        "description": "Last name of the contact to add"
      },
      {
        "displayName": "Last Open",
        "name": "lastOpen",
        "type": "dateTime",
        "default": "",
        "description": "Last opened date of the contact to add"
      },
      {
        "displayName": "Last Replied",
        "name": "lastReplied",
        "type": "dateTime",
        "default": "",
        "description": "Last replied date of the contact to add"
      },
      {
        "displayName": "Mails Sent",
        "name": "mailsSent",
        "type": "number",
        "default": 0,
        "description": "Number of emails sent to the contact to add"
      },
      {
        "displayName": "Phone Number",
        "name": "phoneNumber",
        "type": "string",
        "default": "",
        "description": "Phone number of the contact to add"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contactList"
        ],
        "operation": [
          "add"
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
          "contactList"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "contactList"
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
  }
]', '[
  {
    "operation": "addContact",
    "name": "Add Contact"
  },
  {
    "operation": "create",
    "name": "Create"
  },
  {
    "operation": "duplicate",
    "name": "Duplicate"
  },
  {
    "operation": "get",
    "name": "Get"
  },
  {
    "operation": "getAll",
    "name": "Get Many"
  },
  {
    "operation": "pause",
    "name": "Pause"
  },
  {
    "operation": "start",
    "name": "Start"
  }
]', '[
  {
    "name": "emeliaApi",
    "required": true,
    "testedBy": "emeliaApiTest"
  }
]', '[
  "main"
]', NULL, 1759383150);
