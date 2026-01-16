-- Node Data Import for Cloudflare D1 (Part 288/525)
-- Generated: 2025-10-03T05:06:10.660Z
-- Nodes 288-288 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.payPal', 'n8n-nodes-base', 'PayPal', 'Consume PayPal API', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "payout",
    "options": [
      {
        "name": "Payout",
        "value": "payout"
      },
      {
        "name": "Payout Item",
        "value": "payoutItem"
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
        "description": "Create a batch payout",
        "action": "Create a payout"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Show batch payout details",
        "action": "Get a payout"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "payout"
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
        "name": "Cancel",
        "value": "cancel",
        "description": "Cancels an unclaimed payout item",
        "action": "Cancel a payout item"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Show payout item details",
        "action": "Get a payout item"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "payoutItem"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Sender Batch ID",
    "name": "senderBatchId",
    "type": "string",
    "default": "",
    "description": "A sender-specified ID number. Tracks the payout in an accounting system.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "payout"
        ],
        "operation": [
          "create"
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
          "payout"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Items",
    "name": "itemsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "itemsValues",
        "displayName": "Item",
        "values": [
          {
            "displayName": "Recipient Type",
            "name": "recipientType",
            "type": "options",
            "options": [
              {
                "name": "Phone",
                "value": "phone",
                "description": "The unencrypted phone number"
              },
              {
                "name": "Email",
                "value": "email",
                "description": "The unencrypted email"
              },
              {
                "name": "PayPal ID",
                "value": "paypalId",
                "description": "The encrypted PayPal account number"
              }
            ],
            "default": "email",
            "description": "The ID type that identifies the recipient of the payment"
          },
          {
            "displayName": "Receiver Value",
            "name": "receiverValue",
            "type": "string",
            "required": true,
            "default": "",
            "description": "The receiver of the payment. Corresponds to the recipient_type value in the request. Max length: 127 characters."
          },
          {
            "displayName": "Currency",
            "name": "currency",
            "type": "options",
            "options": [
              {
                "name": "Australian Dollar",
                "value": "AUD"
              },
              {
                "name": "Brazilian Real",
                "value": "BRL"
              },
              {
                "name": "Canadian Dollar",
                "value": "CAD"
              },
              {
                "name": "Czech Koruna",
                "value": "CZK"
              },
              {
                "name": "Danish Krone",
                "value": "DKK"
              },
              {
                "name": "Euro",
                "value": "EUR"
              },
              {
                "name": "United States Dollar",
                "value": "USD"
              }
            ],
            "default": "USD"
          },
          {
            "displayName": "Amount",
            "name": "amount",
            "type": "string",
            "required": true,
            "default": "",
            "description": "The value, which might be"
          },
          {
            "displayName": "Note",
            "name": "note",
            "type": "string",
            "default": "",
            "description": "The sender-specified note for notifications. Supports up to 4000 ASCII characters and 1000 non-ASCII characters."
          },
          {
            "displayName": "Sender Item ID",
            "name": "senderItemId",
            "type": "string",
            "default": "",
            "description": "The sender-specified ID number. Tracks the payout in an accounting system."
          },
          {
            "displayName": "Recipient Wallet",
            "name": "recipientWallet",
            "type": "options",
            "options": [
              {
                "name": "PayPal",
                "value": "paypal",
                "description": "PayPal Wallet"
              },
              {
                "name": "Venmo",
                "value": "venmo",
                "description": "Venmo Wallet"
              }
            ],
            "default": "paypal"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "payout"
        ],
        "operation": [
          "create"
        ],
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Items",
    "name": "itemsJson",
    "type": "json",
    "default": "",
    "description": "An array of individual payout items",
    "displayOptions": {
      "show": {
        "resource": [
          "payout"
        ],
        "operation": [
          "create"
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
        "displayName": "Email Subject",
        "name": "emailSubject",
        "type": "string",
        "default": "",
        "description": "The subject line for the email that PayPal sends when payment for a payout item completes. The subject line is the same for all recipients. Max length: 255 characters."
      },
      {
        "displayName": "Email Message",
        "name": "emailMessage",
        "type": "string",
        "default": "",
        "description": "The email message that PayPal sends when the payout item completes. The message is the same for all recipients."
      },
      {
        "displayName": "Note",
        "name": "note",
        "type": "string",
        "default": "",
        "description": "The payouts and item-level notes are concatenated in the email. Max length: 1000 characters."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "payout"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Payout Batch ID",
    "name": "payoutBatchId",
    "type": "string",
    "default": "",
    "description": "The ID of the payout for which to show details",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "payout"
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
          "payout"
        ],
        "operation": [
          "get"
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
          "payout"
        ],
        "operation": [
          "get"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "maxValue": 1000,
      "minValue": 1
    }
  },
  {
    "displayName": "Payout Item ID",
    "name": "payoutItemId",
    "type": "string",
    "default": "",
    "description": "The ID of the payout item for which to show details",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "payoutItem"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Payout Item ID",
    "name": "payoutItemId",
    "type": "string",
    "default": "",
    "description": "The ID of the payout item to cancel",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "payoutItem"
        ],
        "operation": [
          "cancel"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a batch payout"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Show batch payout details"
  }
]', '[
  {
    "name": "payPalApi",
    "required": true,
    "testedBy": "payPalApiTest"
  }
]', '[
  "main"
]', NULL, 1759383154);
