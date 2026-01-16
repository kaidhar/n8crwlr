-- Node Data Import for Cloudflare D1 (Part 249/525)
-- Generated: 2025-10-03T05:06:10.399Z
-- Nodes 249-249 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mindee', 'n8n-nodes-base', 'Mindee', 'Consume Mindee API', 'input', 'programmatic', 0, 0, NULL, 0, 0, 1, '3', NULL, '[
  {
    "displayName": "API Version",
    "name": "apiVersion",
    "type": "options",
    "default": 1,
    "description": "Which Mindee API Version to use",
    "options": [
      {
        "name": "1",
        "value": 1
      },
      {
        "name": "3",
        "value": 3
      },
      {
        "name": "4",
        "value": 4
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "API Version",
    "name": "apiVersion",
    "type": "options",
    "default": 3,
    "description": "Which Mindee API Version to use",
    "options": [
      {
        "name": "1",
        "value": 1
      },
      {
        "name": "3",
        "value": 3
      },
      {
        "name": "4",
        "value": 4
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    }
  },
  {
    "displayName": "API Version",
    "name": "apiVersion",
    "type": "options",
    "default": 4,
    "description": "Which Mindee API Version to use",
    "options": [
      {
        "name": "1",
        "value": 1
      },
      {
        "name": "3",
        "value": 3
      },
      {
        "name": "4",
        "value": 4
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          3
        ]
      }
    }
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "receipt",
    "options": [
      {
        "name": "Invoice",
        "value": "invoice"
      },
      {
        "name": "Receipt",
        "value": "receipt"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "predict",
    "options": [
      {
        "name": "Predict",
        "value": "predict"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "predict"
        ],
        "resource": [
          "receipt",
          "invoice"
        ]
      }
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether to return the data exactly in the way it got received from the API"
  }
]', '[
  {
    "operation": "predict",
    "name": "Predict"
  }
]', '[
  {
    "name": "mindeeReceiptApi",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "receipt"
        ]
      }
    }
  },
  {
    "name": "mindeeInvoiceApi",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "invoice"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383153);
