-- Node Data Import for Cloudflare D1 (Part 77/525)
-- Generated: 2025-10-03T05:06:09.321Z
-- Nodes 77-77 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.customerIo', 'n8n-nodes-base', 'Customer.io', 'Consume Customer.io API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "customer",
    "options": [
      {
        "name": "Customer",
        "value": "customer"
      },
      {
        "name": "Event",
        "value": "event"
      },
      {
        "name": "Campaign",
        "value": "campaign"
      },
      {
        "name": "Segment",
        "value": "segment"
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
        "action": "Get a campaign"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many campaigns"
      },
      {
        "name": "Get Metrics",
        "value": "getMetrics",
        "action": "Get metrics for a campaign"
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
    "displayName": "Campaign ID",
    "name": "campaignId",
    "type": "number",
    "default": 0,
    "description": "The unique identifier for the campaign",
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
    "displayName": "Campaign ID",
    "name": "campaignId",
    "type": "number",
    "default": 0,
    "description": "The unique identifier for the campaign",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "getMetrics"
        ]
      }
    }
  },
  {
    "displayName": "Period",
    "name": "period",
    "type": "options",
    "default": "days",
    "description": "Specify metric period",
    "options": [
      {
        "name": "Hours",
        "value": "hours"
      },
      {
        "name": "Days",
        "value": "days"
      },
      {
        "name": "Weeks",
        "value": "weeks"
      },
      {
        "name": "Months",
        "value": "months"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "getMetrics"
        ]
      }
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "getMetrics"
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
        "displayName": "Steps",
        "name": "steps",
        "type": "number",
        "default": 0,
        "description": "Integer specifying how many steps to return. Defaults to the maximum number of timeperiods available, or 12 when using the months period. Maximum timeperiods available are 24 hours, 45 days, 12 weeks and 120 months",
        "typeOptions": {
          "minValue": 0,
          "maxValue": 120
        }
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "default": "empty",
        "description": "Specify metric type",
        "options": [
          {
            "name": "Email",
            "value": "email"
          },
          {
            "name": "Empty",
            "value": "empty"
          },
          {
            "name": "Push",
            "value": "push"
          },
          {
            "name": "Slack",
            "value": "slack"
          },
          {
            "name": "Twilio",
            "value": "twilio"
          },
          {
            "name": "Urban Airship",
            "value": "urbanAirship"
          },
          {
            "name": "Webhook",
            "value": "webhook"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "getMetrics"
        ],
        "jsonParameters": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "upsert",
    "options": [
      {
        "name": "Create or Update",
        "value": "upsert",
        "description": "Create a new customer, or update the current one if it already exists (upsert)",
        "action": "Create or update a customer"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a customer",
        "action": "Delete a customer"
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
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier for the customer",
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
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The unique identifier for the customer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "upsert"
        ]
      }
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "upsert"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFieldsJson",
    "type": "json",
    "default": "",
    "description": "Object of values to set as described <a href=\"https://github.com/agilecrm/rest-api#1-companys---companies-api\">here</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "upsert"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Custom Properties",
        "name": "customProperties",
        "type": "fixedCollection",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Property",
            "name": "customProperty",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
                "required": true,
                "default": "",
                "description": "Property name",
                "placeholder": "Plan"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "required": true,
                "default": "",
                "description": "Property value",
                "placeholder": "Basic"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "description": "The email address of the user"
      },
      {
        "displayName": "Created At",
        "name": "createdAt",
        "type": "dateTime",
        "default": "",
        "description": "The UNIX timestamp from when the user was created"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "customer"
        ],
        "operation": [
          "upsert"
        ],
        "jsonParameters": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "track",
    "options": [
      {
        "name": "Track",
        "value": "track",
        "description": "Track a customer event",
        "action": "Track a customer event"
      },
      {
        "name": "Track Anonymous",
        "value": "trackAnonymous",
        "description": "Track an anonymous event",
        "action": "Track an anonymous event"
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
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "description": "The unique identifier for the customer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
        ]
      }
    }
  },
  {
    "displayName": "Event Name",
    "name": "eventName",
    "type": "string",
    "default": "",
    "description": "Name of the event to track",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
        ]
      }
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFieldsJson",
    "type": "json",
    "default": "",
    "description": "Object of values to set as described <a href=\"https://customer.io/docs/api-triggered-data-format#basic-data-formatting\">here</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Custom Attributes",
        "name": "customAttributes",
        "type": "fixedCollection",
        "default": {},
        "description": "Custom Properties",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Attribute",
            "name": "customAttribute",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
                "required": true,
                "default": "",
                "description": "Attribute name",
                "placeholder": "Price"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "required": true,
                "default": "",
                "description": "Attribute value",
                "placeholder": "25.50"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "string",
        "default": "",
        "description": "Used to change event type. For Page View events set to \"page\"."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "track"
        ],
        "jsonParameters": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Event Name",
    "name": "eventName",
    "type": "string",
    "default": "",
    "description": "The unique identifier for the customer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "trackAnonymous"
        ]
      }
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "trackAnonymous"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFieldsJson",
    "type": "json",
    "default": "",
    "description": "Object of values to set as described <a href=\"https://customer.io/docs/api-triggered-data-format#basic-data-formatting\">here</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "trackAnonymous"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Custom Attributes",
        "name": "customAttributes",
        "type": "fixedCollection",
        "default": {},
        "description": "Custom Properties",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Attribute",
            "name": "customAttribute",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
                "required": true,
                "default": "",
                "description": "Attribute name",
                "placeholder": "Price"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "required": true,
                "default": "",
                "description": "Attribute value",
                "placeholder": "25.50"
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "trackAnonymous"
        ],
        "jsonParameters": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "add",
    "options": [
      {
        "name": "Add Customer",
        "value": "add",
        "action": "Add a customer to a segment"
      },
      {
        "name": "Remove Customer",
        "value": "remove",
        "action": "Remove a customer from a segment"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "segment"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Segment ID",
    "name": "segmentId",
    "type": "number",
    "default": 0,
    "description": "The unique identifier of the segment",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "segment"
        ],
        "operation": [
          "add",
          "remove"
        ]
      }
    }
  },
  {
    "displayName": "Customer IDs",
    "name": "customerIds",
    "type": "string",
    "default": "",
    "description": "A list of customer IDs to add to the segment",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "segment"
        ],
        "operation": [
          "add",
          "remove"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get"
  },
  {
    "operation": "getAll",
    "name": "Get Many"
  },
  {
    "operation": "getMetrics",
    "name": "Get Metrics"
  }
]', '[
  {
    "name": "customerIoApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
