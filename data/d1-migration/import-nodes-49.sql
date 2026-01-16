-- Node Data Import for Cloudflare D1 (Part 49/525)
-- Generated: 2025-10-03T05:06:09.174Z
-- Nodes 49-49 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.chargebee', 'n8n-nodes-base', 'Chargebee', 'Retrieve data from Chargebee API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "invoice",
    "options": [
      {
        "name": "Customer",
        "value": "customer"
      },
      {
        "name": "Invoice",
        "value": "invoice"
      },
      {
        "name": "Subscription",
        "value": "subscription"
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
        "description": "Create a customer",
        "action": "Create a customer"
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
    "displayName": "Properties",
    "name": "properties",
    "type": "collection",
    "default": {},
    "description": "Properties to set on the new user",
    "options": [
      {
        "displayName": "User ID",
        "name": "id",
        "type": "string",
        "default": "",
        "description": "ID for the new customer. If not given, this will be auto-generated."
      },
      {
        "displayName": "First Name",
        "name": "first_name",
        "type": "string",
        "default": "",
        "description": "The first name of the customer"
      },
      {
        "displayName": "Last Name",
        "name": "last_name",
        "type": "string",
        "default": "",
        "description": "The last name of the customer"
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "description": "The email address of the customer"
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": "",
        "description": "The phone number of the customer"
      },
      {
        "displayName": "Company",
        "name": "company",
        "type": "string",
        "default": "",
        "description": "The company of the customer"
      },
      {
        "displayName": "Custom Properties",
        "name": "customProperties",
        "placeholder": "Add Custom Property",
        "description": "Adds a custom property to set also values which have not been predefined",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "property",
            "displayName": "Property",
            "values": [
              {
                "displayName": "Property Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Name of the property to set"
              },
              {
                "displayName": "Property Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "Value of the property to set"
              }
            ]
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "list",
    "options": [
      {
        "name": "List",
        "value": "list",
        "description": "Return the invoices",
        "action": "List an invoice"
      },
      {
        "name": "PDF Invoice URL",
        "value": "pdfUrl",
        "description": "Get URL for the invoice PDF",
        "action": "Get URL for the invoice PDF"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "invoice"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Max Results",
    "name": "maxResults",
    "type": "number",
    "default": 10,
    "description": "Max. amount of results to return(< 100).",
    "displayOptions": {
      "show": {
        "operation": [
          "list"
        ],
        "resource": [
          "invoice"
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
    "type": "fixedCollection",
    "default": {},
    "description": "Filter for invoices",
    "options": [
      {
        "name": "date",
        "displayName": "Invoice Date",
        "values": [
          {
            "displayName": "Operation",
            "name": "operation",
            "type": "options",
            "noDataExpression": true,
            "options": [
              {
                "name": "Is",
                "value": "is"
              },
              {
                "name": "Is Not",
                "value": "is_not"
              },
              {
                "name": "After",
                "value": "after"
              },
              {
                "name": "Before",
                "value": "before"
              }
            ],
            "default": "after",
            "description": "Operation to decide where the data should be mapped to"
          },
          {
            "displayName": "Date",
            "name": "value",
            "type": "dateTime",
            "default": "",
            "description": "Query date"
          }
        ]
      },
      {
        "name": "total",
        "displayName": "Invoice Amount",
        "values": [
          {
            "displayName": "Operation",
            "name": "operation",
            "type": "options",
            "noDataExpression": true,
            "options": [
              {
                "name": "Greater Equal Than",
                "value": "gte"
              },
              {
                "name": "Greater Than",
                "value": "gt"
              },
              {
                "name": "Is",
                "value": "is"
              },
              {
                "name": "Is Not",
                "value": "is_not"
              },
              {
                "name": "Less Equal Than",
                "value": "lte"
              },
              {
                "name": "Less Than",
                "value": "lt"
              }
            ],
            "default": "gt",
            "description": "Operation to decide where the data should be mapped to"
          },
          {
            "displayName": "Amount",
            "name": "value",
            "type": "number",
            "typeOptions": {
              "numberPrecision": 2
            },
            "default": 0,
            "description": "Query amount"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "list"
        ],
        "resource": [
          "invoice"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Invoice ID",
    "name": "invoiceId",
    "type": "string",
    "default": "",
    "description": "The ID of the invoice to get",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "pdfUrl"
        ],
        "resource": [
          "invoice"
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
        "name": "Cancel",
        "value": "cancel",
        "description": "Cancel a subscription",
        "action": "Cancel a subscription"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a subscription",
        "action": "Delete a subscription"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "subscription"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Subscription ID",
    "name": "subscriptionId",
    "type": "string",
    "default": "",
    "description": "The ID of the subscription to cancel",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "cancel"
        ],
        "resource": [
          "subscription"
        ]
      }
    }
  },
  {
    "displayName": "Schedule End of Term",
    "name": "endOfTerm",
    "type": "boolean",
    "default": false,
    "description": "Whether it will not cancel it directly in will instead schedule the cancelation for the end of the term",
    "displayOptions": {
      "show": {
        "operation": [
          "cancel"
        ],
        "resource": [
          "subscription"
        ]
      }
    }
  },
  {
    "displayName": "Subscription ID",
    "name": "subscriptionId",
    "type": "string",
    "default": "",
    "description": "The ID of the subscription to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ],
        "resource": [
          "subscription"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a customer"
  }
]', '[
  {
    "name": "chargebeeApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
