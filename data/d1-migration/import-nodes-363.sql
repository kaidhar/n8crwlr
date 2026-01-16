-- Node Data Import for Cloudflare D1 (Part 363/525)
-- Generated: 2025-10-03T05:06:11.190Z
-- Nodes 363-363 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.stripe', 'n8n-nodes-base', 'Stripe', 'Consume the Stripe API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "balance",
    "options": [
      {
        "name": "Balance",
        "value": "balance"
      },
      {
        "name": "Charge",
        "value": "charge"
      },
      {
        "name": "Coupon",
        "value": "coupon"
      },
      {
        "name": "Customer",
        "value": "customer"
      },
      {
        "name": "Customer Card",
        "value": "customerCard"
      },
      {
        "name": "Source",
        "value": "source"
      },
      {
        "name": "Token",
        "value": "token"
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
        "description": "Get a balance",
        "action": "Get a balance"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "balance"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Add a customer card",
        "action": "Add a customer card"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a customer card",
        "action": "Get a customer card"
      },
      {
        "name": "Remove",
        "value": "remove",
        "description": "Remove a customer card",
        "action": "Remove a customer card"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "customerCard"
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
    "description": "ID of the customer to be associated with this card",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customerCard"
        ],
        "operation": [
          "add"
        ]
      }
    }
  },
  {
    "displayName": "Card Token",
    "name": "token",
    "type": "string",
    "default": "",
    "description": "Token representing sensitive card information",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customerCard"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "password": true
    }
  },
  {
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "description": "ID of the customer whose card to remove",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customerCard"
        ],
        "operation": [
          "remove"
        ]
      }
    }
  },
  {
    "displayName": "Card ID",
    "name": "cardId",
    "type": "string",
    "default": "",
    "description": "ID of the card to remove",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customerCard"
        ],
        "operation": [
          "remove"
        ]
      }
    }
  },
  {
    "displayName": "Customer ID",
    "name": "customerId",
    "type": "string",
    "default": "",
    "description": "ID of the customer whose card to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customerCard"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Source ID",
    "name": "sourceId",
    "type": "string",
    "default": "",
    "description": "ID of the source to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customerCard"
        ],
        "operation": [
          "get"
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
        "name": "Create",
        "value": "create",
        "description": "Create a charge",
        "action": "Create a charge"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a charge",
        "action": "Get a charge"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many charges",
        "action": "Get many charges"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a charge",
        "action": "Update a charge"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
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
    "description": "ID of the customer to be associated with this charge",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Amount",
    "name": "amount",
    "type": "number",
    "default": 0,
    "description": "Amount in cents to be collected for this charge, e.g. enter <code>100</code> for $1.00",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "minValue": 0,
      "maxValue": 99999999
    }
  },
  {
    "displayName": "Currency Name or ID",
    "name": "currency",
    "type": "options",
    "default": "",
    "description": "Three-letter ISO currency code, e.g. <code>USD</code> or <code>EUR</code>. It must be a <a href=\"https://stripe.com/docs/currencies\">Stripe-supported currency</a>. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCurrencies"
    }
  },
  {
    "displayName": "Source ID",
    "name": "source",
    "type": "string",
    "default": "",
    "description": "ID of the customer''s payment source to be charged",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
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
        "description": "Arbitrary text to describe the charge to create"
      },
      {
        "displayName": "Metadata",
        "name": "metadata",
        "type": "fixedCollection",
        "default": [],
        "placeholder": "Add Metadata Item",
        "description": "Set of key-value pairs to attach to the charge to create",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Metadata Properties",
            "name": "metadataProperties",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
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
        "displayName": "Receipt Email",
        "name": "receipt_email",
        "type": "string",
        "default": "",
        "description": "Email address to which the receipt for this charge will be sent"
      },
      {
        "displayName": "Shipping",
        "name": "shipping",
        "type": "fixedCollection",
        "description": "Shipping information for the charge",
        "placeholder": "Add Field",
        "typeOptions": {
          "multipleValues": true
        },
        "default": [],
        "options": [
          {
            "displayName": "Shipping Properties",
            "name": "shippingProperties",
            "values": [
              {
                "displayName": "Recipient Name",
                "name": "name",
                "type": "string",
                "description": "Name of the person who will receive the shipment",
                "default": ""
              },
              {
                "displayName": "Address",
                "name": "address",
                "type": "fixedCollection",
                "default": {},
                "placeholder": "Add Field",
                "options": [
                  {
                    "displayName": "Details",
                    "name": "details",
                    "values": [
                      {
                        "displayName": "Line 1",
                        "name": "line1",
                        "description": "Address line 1 (e.g. street, PO Box, or company name)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Line 2",
                        "name": "line2",
                        "description": "Address line 2 (e.g. apartment, suite, unit, or building)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "City",
                        "name": "city",
                        "description": "City, district, suburb, town, or village",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "State",
                        "name": "state",
                        "description": "State, county, province, or region",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Country",
                        "name": "country",
                        "description": "Two-letter country code (<a href=\"https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2\">ISO 3166-1 alpha-2</a>)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Postal Code",
                        "name": "postal_code",
                        "description": "ZIP or postal code",
                        "type": "string",
                        "default": ""
                      }
                    ]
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
          "charge"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Charge ID",
    "name": "chargeId",
    "type": "string",
    "default": "",
    "description": "ID of the charge to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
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
          "charge"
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
          "charge"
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
    "displayName": "Charge ID",
    "name": "chargeId",
    "type": "string",
    "default": "",
    "description": "ID of the charge to update",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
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
        "description": "Arbitrary text to describe the charge to update"
      },
      {
        "displayName": "Metadata",
        "name": "metadata",
        "type": "fixedCollection",
        "default": {},
        "placeholder": "Add Metadata Item",
        "description": "Set of key-value pairs to attach to the charge to update",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Metadata Properties",
            "name": "metadataProperties",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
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
        "displayName": "Receipt Email",
        "name": "receipt_email",
        "type": "string",
        "default": "",
        "description": "The email address to which the receipt for this charge will be sent"
      },
      {
        "displayName": "Shipping",
        "name": "shipping",
        "type": "fixedCollection",
        "default": {},
        "description": "Shipping information for the charge",
        "placeholder": "Add Field",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Shipping Properties",
            "name": "shippingProperties",
            "default": {},
            "values": [
              {
                "displayName": "Recipient Name",
                "name": "name",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Recipient Address",
                "name": "address",
                "type": "fixedCollection",
                "default": {},
                "placeholder": "Add Address Details",
                "options": [
                  {
                    "displayName": "Details",
                    "name": "details",
                    "values": [
                      {
                        "displayName": "Line 1",
                        "name": "line1",
                        "description": "Address line 1 (e.g. street, PO Box, or company name)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Line 2",
                        "name": "line2",
                        "description": "Address line 2 (e.g. apartment, suite, unit, or building)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "City",
                        "name": "city",
                        "description": "City, district, suburb, town, or village",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "State",
                        "name": "state",
                        "description": "State, county, province, or region",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Country",
                        "name": "country",
                        "description": "Two-letter country code (<a href=\"https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2\">ISO 3166-1 alpha-2</a>)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Postal Code",
                        "name": "postal_code",
                        "description": "ZIP or postal code",
                        "type": "string",
                        "default": ""
                      }
                    ]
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
          "charge"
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
        "description": "Create a coupon",
        "action": "Create a coupon"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many coupons",
        "action": "Get many coupons"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "coupon"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Apply",
    "name": "duration",
    "type": "options",
    "default": "once",
    "description": "How long the discount will be in effect",
    "options": [
      {
        "name": "Forever",
        "value": "forever"
      },
      {
        "name": "Once",
        "value": "once"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "coupon"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Discount Type",
    "name": "type",
    "type": "options",
    "default": "percent",
    "description": "Whether the coupon discount is a percentage or a fixed amount",
    "options": [
      {
        "name": "Fixed Amount (in Cents)",
        "value": "fixedAmount"
      },
      {
        "name": "Percent",
        "value": "percent"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "coupon"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Amount Off",
    "name": "amountOff",
    "type": "number",
    "default": 0,
    "description": "Amount in cents to subtract from an invoice total, e.g. enter <code>100</code> for $1.00",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "coupon"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "fixedAmount"
        ]
      }
    },
    "typeOptions": {
      "minValue": 0,
      "maxValue": 99999999
    }
  },
  {
    "displayName": "Currency Name or ID",
    "name": "currency",
    "type": "options",
    "default": "",
    "description": "Three-letter ISO currency code, e.g. <code>USD</code> or <code>EUR</code>. It must be a <a href=\"https://stripe.com/docs/currencies\">Stripe-supported currency</a>. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "coupon"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "fixedAmount"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCurrencies"
    }
  },
  {
    "displayName": "Percent Off",
    "name": "percentOff",
    "type": "number",
    "default": 1,
    "description": "Percentage to apply with the coupon",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "coupon"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "percent"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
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
          "coupon"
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
          "coupon"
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
        "description": "Create a customer",
        "action": "Create a customer"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a customer",
        "action": "Delete a customer"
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
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Full name or business name of the customer to create",
    "required": true,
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
        "type": "fixedCollection",
        "description": "Address of the customer to create",
        "placeholder": "Add Field",
        "default": {},
        "options": [
          {
            "displayName": "Details",
            "name": "details",
            "values": [
              {
                "displayName": "Line 1",
                "name": "line1",
                "description": "Address line 1 (e.g. street, PO Box, or company name)",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Line 2",
                "name": "line2",
                "description": "Address line 2 (e.g. apartment, suite, unit, or building)",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "City",
                "name": "city",
                "description": "City, district, suburb, town, or village",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "State",
                "name": "state",
                "description": "State, county, province, or region",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Country",
                "name": "country",
                "description": "Two-letter country code (<a href=\"https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2\">ISO 3166-1 alpha-2</a>)",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Postal Code",
                "name": "postal_code",
                "description": "ZIP or postal code",
                "type": "string",
                "default": ""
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
        "description": "Arbitrary text to describe the customer to create"
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "description": "Email of the customer to create"
      },
      {
        "displayName": "Metadata",
        "name": "metadata",
        "type": "fixedCollection",
        "default": {},
        "placeholder": "Add Metadata Item",
        "description": "Set of key-value pairs to attach to the customer to create",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Metadata Properties",
            "name": "metadataProperties",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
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
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": "",
        "description": "Telephone number of the customer to create"
      },
      {
        "displayName": "Shipping",
        "name": "shipping",
        "type": "fixedCollection",
        "default": {},
        "description": "Shipping information for the customer",
        "typeOptions": {
          "multipleValues": true
        },
        "placeholder": "Add Field",
        "options": [
          {
            "displayName": "Shipping Properties",
            "name": "shippingProperties",
            "values": [
              {
                "displayName": "Recipient Name",
                "name": "name",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Recipient Address",
                "name": "address",
                "type": "fixedCollection",
                "default": {},
                "placeholder": "Add Address Details",
                "options": [
                  {
                    "displayName": "Details",
                    "name": "details",
                    "values": [
                      {
                        "displayName": "Line 1",
                        "name": "line1",
                        "description": "Address line 1 (e.g. street, PO Box, or company name)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Line 2",
                        "name": "line2",
                        "description": "Address line 2 (e.g. apartment, suite, unit, or building)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "City",
                        "name": "city",
                        "description": "City, district, suburb, town, or village",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "State",
                        "name": "state",
                        "description": "State, county, province, or region",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Country",
                        "name": "country",
                        "description": "Two-letter country code (<a href=\"https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2\">ISO 3166-1 alpha-2</a>)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Postal Code",
                        "name": "postal_code",
                        "description": "ZIP or postal code",
                        "type": "string",
                        "default": ""
                      }
                    ]
                  }
                ]
              },
              {
                "displayName": "Recipient Phone",
                "name": "phone",
                "type": "string",
                "default": ""
              }
            ]
          }
        ]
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
    "description": "ID of the customer to delete",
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
    "description": "ID of the customer to retrieve",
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
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "description": "Customer''s email to filter by"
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
    "description": "ID of the customer to update",
    "required": true,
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
        "type": "fixedCollection",
        "description": "Address of the customer to update",
        "placeholder": "Add Field",
        "default": {},
        "options": [
          {
            "displayName": "Details",
            "name": "details",
            "values": [
              {
                "displayName": "Line 1",
                "name": "line1",
                "description": "Address line 1 (e.g. street, PO Box, or company name)",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Line 2",
                "name": "line2",
                "description": "Address line 2 (e.g. apartment, suite, unit, or building)",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "City",
                "name": "city",
                "description": "City, district, suburb, town, or village",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "State",
                "name": "state",
                "description": "State, county, province, or region",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Country",
                "name": "country",
                "description": "Two-letter country code (<a href=\"https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2\">ISO 3166-1 alpha-2</a>)",
                "type": "string",
                "default": ""
              },
              {
                "displayName": "Postal Code",
                "name": "postal_code",
                "description": "ZIP or postal code",
                "type": "string",
                "default": ""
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
        "description": "Arbitrary text to describe the customer to create"
      },
      {
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": "",
        "description": "Email of the customer to create"
      },
      {
        "displayName": "Metadata",
        "name": "metadata",
        "type": "fixedCollection",
        "default": {},
        "placeholder": "Add Metadata Item",
        "description": "Set of key-value pairs to attach to the customer to create",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Metadata Properties",
            "name": "metadataProperties",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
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
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "Full name or business name of the customer to create"
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": "",
        "description": "Telephone number of this customer"
      },
      {
        "displayName": "Shipping",
        "name": "shipping",
        "type": "fixedCollection",
        "description": "Shipping information for the customer",
        "placeholder": "Add Field",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "displayName": "Shipping Properties",
            "name": "shippingProperties",
            "values": [
              {
                "displayName": "Recipient Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Name of the person who will receive the shipment"
              },
              {
                "displayName": "Recipient Address",
                "name": "address",
                "type": "fixedCollection",
                "default": {},
                "placeholder": "Add Address Details",
                "options": [
                  {
                    "displayName": "Details",
                    "name": "details",
                    "values": [
                      {
                        "displayName": "Line 1",
                        "name": "line1",
                        "description": "Address line 1 (e.g. street, PO Box, or company name)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Line 2",
                        "name": "line2",
                        "description": "Address line 2 (e.g. apartment, suite, unit, or building)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "City",
                        "name": "city",
                        "description": "City, district, suburb, town, or village",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "State",
                        "name": "state",
                        "description": "State, county, province, or region",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Country",
                        "name": "country",
                        "description": "Two-letter country code (<a href=\"https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2\">ISO 3166-1 alpha-2</a>)",
                        "type": "string",
                        "default": ""
                      },
                      {
                        "displayName": "Postal Code",
                        "name": "postal_code",
                        "description": "ZIP or postal code",
                        "type": "string",
                        "default": ""
                      }
                    ]
                  }
                ]
              },
              {
                "displayName": "Recipient Phone",
                "name": "phone",
                "type": "string",
                "default": "",
                "description": "Phone number of the person who will receive the shipment"
              }
            ]
          }
        ]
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
    "default": "get",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a source",
        "action": "Create a source"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a source",
        "action": "Delete a source"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a source",
        "action": "Get a source"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "source"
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
    "description": "ID of the customer to attach the source to",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "source"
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
    "default": "wechat",
    "description": "Type of source (payment instrument) to create",
    "options": [
      {
        "name": "WeChat",
        "value": "wechat"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "source"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Amount",
    "name": "amount",
    "type": "number",
    "default": 0,
    "description": "Amount in cents to be collected for this charge, e.g. enter <code>100</code> for $1.00",
    "displayOptions": {
      "show": {
        "resource": [
          "source"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "minValue": 0,
      "maxValue": 99999999
    }
  },
  {
    "displayName": "Currency Name or ID",
    "name": "currency",
    "type": "options",
    "default": "",
    "description": "Three-letter ISO currency code, e.g. <code>USD</code> or <code>EUR</code>. It must be a <a href=\"https://stripe.com/docs/currencies\">Stripe-supported currency</a>. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "resource": [
          "source"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCurrencies"
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Metadata",
        "name": "metadata",
        "type": "fixedCollection",
        "placeholder": "Add Metadata Item",
        "description": "Set of key-value pairs to attach to the source to create",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Metadata Properties",
            "name": "metadataProperties",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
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
        "displayName": "Statement Descriptor",
        "name": "statement_descriptor",
        "type": "string",
        "default": "",
        "description": "Arbitrary text to display on the customer''s statement"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "source"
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
    "description": "ID of the customer whose source to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "source"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Source ID",
    "name": "sourceId",
    "type": "string",
    "default": "",
    "description": "ID of the source to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "source"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Source ID",
    "name": "sourceId",
    "type": "string",
    "default": "",
    "description": "ID of the source to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "source"
        ],
        "operation": [
          "get"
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
        "description": "Create a token",
        "action": "Create a token"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "token"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "cardToken",
    "description": "Type of token to create",
    "options": [
      {
        "name": "Card Token",
        "value": "cardToken"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "token"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Card Number",
    "name": "number",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "token"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "cardToken"
        ]
      }
    }
  },
  {
    "displayName": "CVC",
    "name": "cvc",
    "type": "string",
    "default": "",
    "description": "Security code printed on the back of the card",
    "displayOptions": {
      "show": {
        "resource": [
          "token"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "cardToken"
        ]
      }
    }
  },
  {
    "displayName": "Expiration Month",
    "name": "expirationMonth",
    "type": "string",
    "default": "",
    "description": "Number of the month when the card will expire",
    "displayOptions": {
      "show": {
        "resource": [
          "token"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "cardToken"
        ]
      }
    }
  },
  {
    "displayName": "Expiration Year",
    "name": "expirationYear",
    "type": "string",
    "default": "",
    "description": "Year when the card will expire",
    "displayOptions": {
      "show": {
        "resource": [
          "token"
        ],
        "operation": [
          "create"
        ],
        "type": [
          "cardToken"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a balance"
  }
]', '[
  {
    "name": "stripeApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
