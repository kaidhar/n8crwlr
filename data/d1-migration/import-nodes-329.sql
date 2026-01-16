-- Node Data Import for Cloudflare D1 (Part 329/525)
-- Generated: 2025-10-03T05:06:10.942Z
-- Nodes 329-329 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.salesmate', 'n8n-nodes-base', 'Salesmate', 'Consume Salesmate API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "activity",
    "options": [
      {
        "name": "Activity",
        "value": "activity"
      },
      {
        "name": "Company",
        "value": "company"
      },
      {
        "name": "Deal",
        "value": "deal"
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
        "description": "Create a company",
        "action": "Create a company"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a company",
        "action": "Delete a company"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a company",
        "action": "Get a company"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many companies",
        "action": "Get many companies"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a company",
        "action": "Update a company"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ]
      }
    },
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
        "description": "Create an activity",
        "action": "Create an activity"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete an activity",
        "action": "Delete an activity"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get an activity",
        "action": "Get an activity"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many companies",
        "action": "Get many activities"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an activity",
        "action": "Update an activity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ]
      }
    },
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
        "description": "Create a deal",
        "action": "Create a deal"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a deal",
        "action": "Delete a deal"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a deal",
        "action": "Get a deal"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many deals",
        "action": "Get many deals"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a deal",
        "action": "Update a deal"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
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
          "company"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Owner Name or ID",
    "name": "owner",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getUsers"
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "company"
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
        "displayName": "Website",
        "name": "website",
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
        "displayName": "Other Phone",
        "name": "otherPhone",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Facebook Handle",
        "name": "facebookHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Google Plus Handle",
        "name": "googlePlusHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "LinkedIn Handle",
        "name": "linkedInHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Skype ID",
        "name": "skypeId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Twitter Handle",
        "name": "twitterHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Currency",
        "name": "currency",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Address Line 1",
        "name": "billingAddressLine1",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Address Line 2",
        "name": "billingAddressLine2",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing City",
        "name": "billingCity",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Zip Code",
        "name": "billingZipCode",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing State",
        "name": "billingState",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Country",
        "name": "billingState",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Company ID",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "company"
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
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Owner Name or ID",
        "name": "owner",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getUsers"
        }
      },
      {
        "displayName": "Website",
        "name": "website",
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
        "displayName": "Other Phone",
        "name": "otherPhone",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Facebook Handle",
        "name": "facebookHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Google Plus Handle",
        "name": "googlePlusHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "LinkedIn Handle",
        "name": "linkedInHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Skype ID",
        "name": "skypeId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Twitter Handle",
        "name": "twitterHandle",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Currency",
        "name": "currency",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Address Line 1",
        "name": "billingAddressLine1",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Address Line 2",
        "name": "billingAddressLine2",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing City",
        "name": "billingCity",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Zip Code",
        "name": "billingZipCode",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing State",
        "name": "billingState",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Billing Country",
        "name": "billingState",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Company ID",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "company"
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
          "company"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "company"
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
      "maxValue": 25
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "company"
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
        "displayName": "Fields",
        "name": "fields",
        "type": "string",
        "default": "",
        "description": "Comma-separated list of fields to return"
      },
      {
        "displayName": "Sort By",
        "name": "sortBy",
        "type": "string",
        "default": "",
        "description": "The field to sort by"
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
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "filtersJson",
    "type": "json",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "company"
        ],
        "jsonParameters": [
          true
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "filtersUi",
        "displayName": "Filters",
        "values": [
          {
            "displayName": "Operator",
            "name": "operator",
            "type": "options",
            "options": [
              {
                "name": "AND",
                "value": "AND"
              },
              {
                "name": "OR",
                "value": "OR"
              }
            ],
            "default": "AND"
          },
          {
            "displayName": "Conditions",
            "name": "conditions",
            "placeholder": "Add Condition",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": true
            },
            "default": {},
            "options": [
              {
                "name": "conditionsUi",
                "displayName": "Conditions",
                "values": [
                  {
                    "displayName": "Field",
                    "name": "field",
                    "type": "options",
                    "options": [
                      {
                        "name": "Name",
                        "value": "name"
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
                    "default": "name"
                  },
                  {
                    "displayName": "Condition",
                    "name": "condition",
                    "type": "options",
                    "options": [
                      {
                        "name": "Equals",
                        "value": "EQUALS"
                      },
                      {
                        "name": "Not Equals",
                        "value": "NOT_EQUALS"
                      },
                      {
                        "name": "CONTAINS",
                        "value": "Contains"
                      },
                      {
                        "name": "Does Not Contains",
                        "value": "DOES_NOT_CONTAINS"
                      },
                      {
                        "name": "Empty",
                        "value": "EMPTY"
                      },
                      {
                        "name": "Not Empty",
                        "value": "NOT_EMPTY"
                      },
                      {
                        "name": "Starts With",
                        "value": "STARTS_WITH"
                      },
                      {
                        "name": "Ends With",
                        "value": "ENDS_WITH"
                      }
                    ],
                    "default": "EQUALS",
                    "description": "Value of the property to set"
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
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "getAll"
        ],
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Company ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "If more than one company add them separated by ,",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Owner Name or ID",
    "name": "owner",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getUsers"
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "string",
    "default": "",
    "description": "This field displays activity type such as call, meeting etc",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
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
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "This field contains details related to the activity"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "description": "This field contains tags associated with an activity"
      },
      {
        "displayName": "Due Date",
        "name": "dueDate",
        "type": "dateTime",
        "default": "",
        "description": "Expiry date of an activity"
      },
      {
        "displayName": "Duration",
        "name": "duration",
        "type": "number",
        "default": "",
        "description": "Time duration of an activity"
      },
      {
        "displayName": "Is Calendar Invite",
        "name": "isCalendarInvite",
        "type": "boolean",
        "default": false,
        "description": "Whether to send calendar invite"
      },
      {
        "displayName": "Is Completed",
        "name": "isCompleted",
        "type": "boolean",
        "default": false,
        "description": "Whether the activity is completed or not"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Activity ID",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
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
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Owner",
        "name": "owner",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "This field contains details related to the activity"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "description": "This field contains tags associated with an activity"
      },
      {
        "displayName": "Due Date",
        "name": "dueDate",
        "type": "dateTime",
        "default": "",
        "description": "Expiry date of an activity"
      },
      {
        "displayName": "Duration",
        "name": "duration",
        "type": "number",
        "default": "",
        "description": "Time duration of an activity"
      },
      {
        "displayName": "Is Calendar Invite",
        "name": "isCalendarInvite",
        "type": "boolean",
        "default": false,
        "description": "Whether to send calendar invite"
      },
      {
        "displayName": "Is Completed",
        "name": "isCompleted",
        "type": "boolean",
        "default": false,
        "description": "Whether the activity is completed or not"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Activity ID",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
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
          "activity"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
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
      "maxValue": 25
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "activity"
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
        "displayName": "Fields",
        "name": "fields",
        "type": "string",
        "default": "",
        "description": "Comma-separated list of fields to return"
      },
      {
        "displayName": "Sort By",
        "name": "sortBy",
        "type": "string",
        "default": "",
        "description": "The field to sort by"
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
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "filtersJson",
    "type": "json",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "activity"
        ],
        "jsonParameters": [
          true
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "filtersUi",
        "displayName": "Filters",
        "values": [
          {
            "displayName": "Operator",
            "name": "operator",
            "type": "options",
            "options": [
              {
                "name": "AND",
                "value": "AND"
              },
              {
                "name": "OR",
                "value": "OR"
              }
            ],
            "default": "AND"
          },
          {
            "displayName": "Conditions",
            "name": "conditions",
            "placeholder": "Add Condition",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": true
            },
            "default": {},
            "options": [
              {
                "name": "conditionsUi",
                "displayName": "Conditions",
                "values": [
                  {
                    "displayName": "Field",
                    "name": "field",
                    "type": "options",
                    "options": [
                      {
                        "name": "Title",
                        "value": "title"
                      },
                      {
                        "name": "Tags",
                        "value": "tags"
                      }
                    ],
                    "default": "title"
                  },
                  {
                    "displayName": "Condition",
                    "name": "condition",
                    "type": "options",
                    "options": [
                      {
                        "name": "Equals",
                        "value": "EQUALS"
                      },
                      {
                        "name": "Not Equals",
                        "value": "NOT_EQUALS"
                      },
                      {
                        "name": "CONTAINS",
                        "value": "Contains"
                      },
                      {
                        "name": "Does Not Contains",
                        "value": "DOES_NOT_CONTAINS"
                      },
                      {
                        "name": "Empty",
                        "value": "EMPTY"
                      },
                      {
                        "name": "Not Empty",
                        "value": "NOT_EMPTY"
                      },
                      {
                        "name": "Starts With",
                        "value": "STARTS_WITH"
                      },
                      {
                        "name": "Ends With",
                        "value": "ENDS_WITH"
                      }
                    ],
                    "default": "EQUALS",
                    "description": "Value of the property to set"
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
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "getAll"
        ],
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Activity ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "If more than one activity add them separated by ,",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Owner Name or ID",
    "name": "owner",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getUsers"
    }
  },
  {
    "displayName": "Primary Contact Name or ID",
    "name": "primaryContact",
    "type": "options",
    "default": "",
    "description": "Primary contact for the deal. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getContacts"
    }
  },
  {
    "displayName": "Pipeline",
    "name": "pipeline",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Sales",
        "value": "Sales"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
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
    "default": "Open",
    "options": [
      {
        "name": "Open",
        "value": "Open"
      },
      {
        "name": "Close",
        "value": "Close"
      },
      {
        "name": "Lost",
        "value": "Lost"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Stage",
    "name": "stage",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "New (Untouched)",
        "value": "New (Untouched)"
      },
      {
        "name": "Contacted",
        "value": "Contacted"
      },
      {
        "name": "Qualified",
        "value": "Qualified"
      },
      {
        "name": "In Negotiation",
        "value": "In Negotiation"
      },
      {
        "name": "Proposal Presented",
        "value": "Proposal Presented"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Currency",
    "name": "currency",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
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
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "This field contains details related to the deal"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "description": "This field contains tags associated with an deal"
      },
      {
        "displayName": "Primary Company Name or ID",
        "name": "primaryCompany",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getCompanies"
        },
        "default": ""
      },
      {
        "displayName": "Source",
        "name": "source",
        "type": "options",
        "options": [
          {
            "name": "Ads",
            "value": "Ads"
          },
          {
            "name": "Referrals",
            "value": "Referrals"
          },
          {
            "name": "Website",
            "value": "Website"
          },
          {
            "name": "Word of Mouth",
            "value": "Word of mouth"
          }
        ],
        "default": "Ads"
      },
      {
        "displayName": "Estimated Close Date",
        "name": "estimatedCloseDate",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "Deal Value",
        "name": "dealValue",
        "type": "number",
        "typeOptions": {
          "numberPrecision": 2
        },
        "default": 0
      },
      {
        "displayName": "Priority",
        "name": "priority",
        "type": "options",
        "default": "Medium",
        "options": [
          {
            "name": "High",
            "value": "High"
          },
          {
            "name": "Medium",
            "value": "Medium"
          },
          {
            "name": "Low",
            "value": "Low"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Deal ID",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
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
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Owner Name or ID",
        "name": "owner",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getUsers"
        }
      },
      {
        "displayName": "Primary Contact Name or ID",
        "name": "primaryContact",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getContacts"
        }
      },
      {
        "displayName": "Pipeline",
        "name": "pipeline",
        "type": "options",
        "options": [
          {
            "name": "Sales",
            "value": "Sales"
          }
        ],
        "default": ""
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "default": "Open",
        "options": [
          {
            "name": "Open",
            "value": "Open"
          },
          {
            "name": "Close",
            "value": "Close"
          },
          {
            "name": "Lost",
            "value": "Lost"
          }
        ]
      },
      {
        "displayName": "Stage",
        "name": "stage",
        "type": "options",
        "default": "",
        "options": [
          {
            "name": "Contacted",
            "value": "Contacted"
          },
          {
            "name": "In Negotiation",
            "value": "In Negotiation"
          },
          {
            "name": "New (Untouched)",
            "value": "New (Untouched)"
          },
          {
            "name": "Proposal Presented",
            "value": "Proposal Presented"
          },
          {
            "name": "Qualified",
            "value": "Qualified"
          }
        ]
      },
      {
        "displayName": "Currency",
        "name": "currency",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "This field contains details related to the deal"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "description": "This field contains tags associated with an deal"
      },
      {
        "displayName": "Primary Company Name or ID",
        "name": "primaryCompany",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getCompanies"
        },
        "default": ""
      },
      {
        "displayName": "Source",
        "name": "source",
        "type": "options",
        "options": [
          {
            "name": "Ads",
            "value": "Ads"
          },
          {
            "name": "Referrals",
            "value": "Referrals"
          },
          {
            "name": "Website",
            "value": "Website"
          },
          {
            "name": "Word of Mouth",
            "value": "Word of mouth"
          }
        ],
        "default": "Ads"
      },
      {
        "displayName": "Estimated Close Date",
        "name": "estimatedCloseDate",
        "type": "dateTime",
        "default": ""
      },
      {
        "displayName": "Deal Value",
        "name": "dealValue",
        "type": "number",
        "typeOptions": {
          "numberPrecision": 2
        },
        "default": 0
      },
      {
        "displayName": "Priority",
        "name": "priority",
        "type": "options",
        "default": "Medium",
        "options": [
          {
            "name": "High",
            "value": "High"
          },
          {
            "name": "Medium",
            "value": "Medium"
          },
          {
            "name": "Low",
            "value": "Low"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Deal ID",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data should include the fields details",
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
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
          "deal"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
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
      "maxValue": 25
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "deal"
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
        "displayName": "Fields",
        "name": "fields",
        "type": "string",
        "default": "",
        "description": "Comma-separated list of fields to return"
      },
      {
        "displayName": "Sort By",
        "name": "sortBy",
        "type": "string",
        "default": "",
        "description": "The field to sort by"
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
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "filtersJson",
    "type": "json",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "deal"
        ],
        "jsonParameters": [
          true
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "filtersUi",
        "displayName": "Filters",
        "values": [
          {
            "displayName": "Operator",
            "name": "operator",
            "type": "options",
            "options": [
              {
                "name": "AND",
                "value": "AND"
              },
              {
                "name": "OR",
                "value": "OR"
              }
            ],
            "default": "AND"
          },
          {
            "displayName": "Conditions",
            "name": "conditions",
            "placeholder": "Add Condition",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": true
            },
            "default": {},
            "options": [
              {
                "name": "conditionsUi",
                "displayName": "Conditions",
                "values": [
                  {
                    "displayName": "Field",
                    "name": "field",
                    "type": "options",
                    "options": [
                      {
                        "name": "Title",
                        "value": "title"
                      },
                      {
                        "name": "Tags",
                        "value": "tags"
                      },
                      {
                        "name": "Last Communication Mode",
                        "value": "lastCommunicationMode"
                      }
                    ],
                    "default": "title"
                  },
                  {
                    "displayName": "Condition",
                    "name": "condition",
                    "type": "options",
                    "options": [
                      {
                        "name": "Equals",
                        "value": "EQUALS"
                      },
                      {
                        "name": "Not Equals",
                        "value": "NOT_EQUALS"
                      },
                      {
                        "name": "CONTAINS",
                        "value": "Contains"
                      },
                      {
                        "name": "Does Not Contains",
                        "value": "DOES_NOT_CONTAINS"
                      },
                      {
                        "name": "Empty",
                        "value": "EMPTY"
                      },
                      {
                        "name": "Not Empty",
                        "value": "NOT_EMPTY"
                      },
                      {
                        "name": "Starts With",
                        "value": "STARTS_WITH"
                      },
                      {
                        "name": "Ends With",
                        "value": "ENDS_WITH"
                      }
                    ],
                    "default": "EQUALS",
                    "description": "Value of the property to set"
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
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "getAll"
        ],
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Deal ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "If more than one deal add them separated by ,",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deal"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a company"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a company"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a company"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many companies"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a company"
  }
]', '[
  {
    "name": "salesmateApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
