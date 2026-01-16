-- Node Data Import for Cloudflare D1 (Part 297/525)
-- Generated: 2025-10-03T05:06:10.728Z
-- Nodes 297-297 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.postBin', 'n8n-nodes-base', 'PostBin', 'Consume PostBin API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "bin",
    "options": [
      {
        "name": "Bin",
        "value": "bin"
      },
      {
        "name": "Request",
        "value": "request"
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
        "description": "Create bin",
        "routing": {
          "request": {
            "method": "POST",
            "url": "/api/bin"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Create a bin"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a bin",
        "routing": {
          "request": {
            "method": "GET"
          },
          "output": {
            "postReceive": [
              null
            ]
          },
          "send": {
            "preSend": [
              null
            ]
          }
        },
        "action": "Get a bin"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a bin",
        "routing": {
          "request": {
            "method": "DELETE"
          },
          "send": {
            "preSend": [
              null
            ]
          }
        },
        "action": "Delete a bin"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "bin"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Bin ID",
    "name": "binId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for each bin",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "bin"
        ],
        "operation": [
          "get",
          "delete"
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
        "description": "Get a request",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/api/bin/{{$parameter[\"binId\"]}}/req/{{$parameter[\"requestId\"]}}"
          },
          "send": {
            "preSend": [
              null
            ]
          }
        },
        "action": "Get a request"
      },
      {
        "name": "Remove First",
        "value": "removeFirst",
        "description": "Remove the first request from bin",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/api/bin/{{$parameter[\"binId\"]}}/req/shift"
          },
          "send": {
            "preSend": [
              null
            ]
          }
        },
        "action": "Remove First a request"
      },
      {
        "name": "Send",
        "value": "send",
        "description": "Send a test request to the bin",
        "routing": {
          "request": {
            "method": "POST"
          },
          "send": {
            "preSend": [
              null
            ]
          },
          "output": {
            "postReceive": [
              {
                "type": "set",
                "properties": {
                  "value": "={{ { \"requestId\": $response.body } }}"
                }
              }
            ]
          }
        },
        "action": "Send a request"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "request"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Bin ID",
    "name": "binId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for each bin",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "request"
        ],
        "operation": [
          "get",
          "removeFirst",
          "send"
        ]
      }
    }
  },
  {
    "displayName": "Bin Content",
    "name": "binContent",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "request"
        ],
        "operation": [
          "send"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Request ID",
    "name": "requestId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for each request",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "request"
        ],
        "operation": [
          "get"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create bin"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a bin"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a bin"
  }
]', '[]', '[
  "main"
]', NULL, 1759383154);
