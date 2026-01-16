-- Node Data Import for Cloudflare D1 (Part 81/525)
-- Generated: 2025-10-03T05:06:09.342Z
-- Nodes 81-81 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.debugHelper', 'n8n-nodes-base', 'DebugHelper', 'Causes problems intentionally and generates useful data for debugging', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Category",
    "name": "category",
    "type": "options",
    "default": "throwError",
    "options": [
      {
        "name": "Do Nothing",
        "value": "doNothing",
        "description": "Does nothing"
      },
      {
        "name": "Throw Error",
        "value": "throwError",
        "description": "Throws an error with the specified type and message"
      },
      {
        "name": "Out Of Memory",
        "value": "oom",
        "description": "Generates a large amount of memory to cause an out of memory error"
      },
      {
        "name": "Generate Random Data",
        "value": "randomData",
        "description": "Generates random data sets"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Error Type",
    "name": "throwErrorType",
    "type": "options",
    "default": "NodeApiError",
    "options": [
      {
        "name": "NodeApiError",
        "value": "NodeApiError"
      },
      {
        "name": "NodeOperationError",
        "value": "NodeOperationError"
      },
      {
        "name": "Error",
        "value": "Error"
      }
    ],
    "displayOptions": {
      "show": {
        "category": [
          "throwError"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Error Message",
    "name": "throwErrorMessage",
    "type": "string",
    "default": "Node has thrown an error",
    "description": "The message to send as part of the error",
    "displayOptions": {
      "show": {
        "category": [
          "throwError"
        ]
      }
    }
  },
  {
    "displayName": "Memory Size to Generate",
    "name": "memorySizeValue",
    "type": "number",
    "default": 10,
    "description": "The approximate amount of memory to generate. Be generous...",
    "displayOptions": {
      "show": {
        "category": [
          "oom"
        ]
      }
    }
  },
  {
    "displayName": "Data Type",
    "name": "randomDataType",
    "type": "options",
    "default": "user",
    "options": [
      {
        "name": "Address",
        "value": "address"
      },
      {
        "name": "Coordinates",
        "value": "latLong"
      },
      {
        "name": "Credit Card",
        "value": "creditCard"
      },
      {
        "name": "Email",
        "value": "email"
      },
      {
        "name": "IPv4",
        "value": "ipv4"
      },
      {
        "name": "IPv6",
        "value": "ipv6"
      },
      {
        "name": "MAC",
        "value": "macAddress"
      },
      {
        "name": "NanoIds",
        "value": "nanoid"
      },
      {
        "name": "URL",
        "value": "url"
      },
      {
        "name": "User Data",
        "value": "user"
      },
      {
        "name": "UUID",
        "value": "uuid"
      },
      {
        "name": "Version",
        "value": "semver"
      }
    ],
    "displayOptions": {
      "show": {
        "category": [
          "randomData"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "NanoId Alphabet",
    "name": "nanoidAlphabet",
    "type": "string",
    "default": "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
    "description": "The alphabet to use for generating the nanoIds",
    "displayOptions": {
      "show": {
        "category": [
          "randomData"
        ],
        "randomDataType": [
          "nanoid"
        ]
      }
    }
  },
  {
    "displayName": "NanoId Length",
    "name": "nanoidLength",
    "type": "string",
    "default": "16",
    "description": "The length of each nanoIds",
    "displayOptions": {
      "show": {
        "category": [
          "randomData"
        ],
        "randomDataType": [
          "nanoid"
        ]
      }
    }
  },
  {
    "displayName": "Seed",
    "name": "randomDataSeed",
    "type": "string",
    "default": "",
    "description": "If set, seed to use for generating the data (same seed will generate the same data)",
    "displayOptions": {
      "show": {
        "category": [
          "randomData"
        ]
      }
    }
  },
  {
    "displayName": "Number of Items to Generate",
    "name": "randomDataCount",
    "type": "number",
    "default": 10,
    "description": "The number of random data items to generate into an array",
    "displayOptions": {
      "show": {
        "category": [
          "randomData"
        ]
      }
    }
  },
  {
    "displayName": "Output as Single Array",
    "name": "randomDataSingleArray",
    "type": "boolean",
    "default": false,
    "description": "Whether to output a single array instead of multiple items",
    "displayOptions": {
      "show": {
        "category": [
          "randomData"
        ]
      }
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383150);
