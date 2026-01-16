-- Node Data Import for Cloudflare D1 (Part 321/525)
-- Generated: 2025-10-03T05:06:10.887Z
-- Nodes 321-321 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.respondToWebhook', 'n8n-nodes-base', 'Respond to Webhook', 'Returns data for Webhook', 'transform', 'programmatic', 0, 0, NULL, 0, 1, 1, '1.5', NULL, '[
  {
    "displayName": "Enable Response Output Branch",
    "name": "enableResponseOutput",
    "type": "boolean",
    "default": false,
    "description": "Whether to provide an additional output branch with the response sent to the webhook",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.4
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Verify that the \"Webhook\" node''s \"Respond\" parameter is set to \"Using Respond to Webhook Node\". <a href=\"https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.respondtowebhook/\" target=\"_blank\">More details",
    "name": "generalNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Respond With",
    "name": "respondWith",
    "type": "options",
    "default": "firstIncomingItem",
    "description": "The data that should be returned",
    "options": [
      {
        "name": "All Incoming Items",
        "value": "allIncomingItems",
        "description": "Respond with all input JSON items"
      },
      {
        "name": "Binary File",
        "value": "binary",
        "description": "Respond with incoming file binary data"
      },
      {
        "name": "First Incoming Item",
        "value": "firstIncomingItem",
        "description": "Respond with the first input JSON item"
      },
      {
        "name": "JSON",
        "value": "json",
        "description": "Respond with a custom JSON body"
      },
      {
        "name": "JWT Token",
        "value": "jwt",
        "description": "Respond with a JWT token"
      },
      {
        "name": "No Data",
        "value": "noData",
        "description": "Respond with an empty body"
      },
      {
        "name": "Redirect",
        "value": "redirect",
        "description": "Respond with a redirect to a given URL"
      },
      {
        "name": "Text",
        "value": "text",
        "description": "Respond with a simple text message body"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1,
          1.1
        ]
      }
    }
  },
  {
    "displayName": "Respond With",
    "name": "respondWith",
    "type": "options",
    "default": "firstIncomingItem",
    "description": "The data that should be returned",
    "options": [
      {
        "name": "All Incoming Items",
        "value": "allIncomingItems",
        "description": "Respond with all input JSON items"
      },
      {
        "name": "Binary File",
        "value": "binary",
        "description": "Respond with incoming file binary data"
      },
      {
        "name": "First Incoming Item",
        "value": "firstIncomingItem",
        "description": "Respond with the first input JSON item"
      },
      {
        "name": "JSON",
        "value": "json",
        "description": "Respond with a custom JSON body"
      },
      {
        "name": "JWT Token",
        "value": "jwt",
        "description": "Respond with a JWT token"
      },
      {
        "name": "No Data",
        "value": "noData",
        "description": "Respond with an empty body"
      },
      {
        "name": "Redirect",
        "value": "redirect",
        "description": "Respond with a redirect to a given URL"
      },
      {
        "name": "Text",
        "value": "text",
        "description": "Respond with a simple text message body"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.2
            }
          }
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Credentials",
    "name": "credentials",
    "type": "credentials",
    "default": "",
    "displayOptions": {
      "show": {
        "respondWith": [
          "jwt"
        ]
      }
    }
  },
  {
    "displayName": "When using expressions, note that this node will only run for the first item in the input data",
    "name": "webhookNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "respondWith": [
          "json",
          "text",
          "jwt"
        ]
      }
    }
  },
  {
    "displayName": "Redirect URL",
    "name": "redirectURL",
    "type": "string",
    "default": "",
    "description": "The URL to redirect to",
    "required": true,
    "displayOptions": {
      "show": {
        "respondWith": [
          "redirect"
        ]
      }
    }
  },
  {
    "displayName": "Response Body",
    "name": "responseBody",
    "type": "json",
    "default": "{\n  \"myField\": \"value\"\n}",
    "description": "The HTTP response JSON data",
    "displayOptions": {
      "show": {
        "respondWith": [
          "json"
        ]
      }
    },
    "typeOptions": {
      "rows": 4
    }
  },
  {
    "displayName": "Payload",
    "name": "payload",
    "type": "json",
    "default": "{\n  \"myField\": \"value\"\n}",
    "description": "The payload to include in the JWT token",
    "displayOptions": {
      "show": {
        "respondWith": [
          "jwt"
        ]
      }
    },
    "typeOptions": {
      "rows": 4
    }
  },
  {
    "displayName": "Response Body",
    "name": "responseBody",
    "type": "string",
    "default": "",
    "description": "The HTTP response text data",
    "displayOptions": {
      "show": {
        "respondWith": [
          "text"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Response Data Source",
    "name": "responseDataSource",
    "type": "options",
    "default": "automatically",
    "options": [
      {
        "name": "Choose Automatically From Input",
        "value": "automatically",
        "description": "Use if input data will contain a single piece of binary data"
      },
      {
        "name": "Specify Myself",
        "value": "set",
        "description": "Enter the name of the input field the binary data will be in"
      }
    ],
    "displayOptions": {
      "show": {
        "respondWith": [
          "binary"
        ]
      }
    }
  },
  {
    "displayName": "Input Field Name",
    "name": "inputFieldName",
    "type": "string",
    "default": "data",
    "description": "The name of the node input field with the binary data",
    "required": true,
    "displayOptions": {
      "show": {
        "respondWith": [
          "binary"
        ],
        "responseDataSource": [
          "set"
        ]
      }
    }
  },
  {
    "displayName": "To avoid unexpected behavior, add a \"Content-Type\" response header with the appropriate value",
    "name": "contentTypeNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "respondWith": [
          "text"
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
        "displayName": "Response Code",
        "name": "responseCode",
        "type": "number",
        "typeOptions": {
          "minValue": 100,
          "maxValue": 599
        },
        "default": 200,
        "description": "The HTTP response code to return. Defaults to 200."
      },
      {
        "displayName": "Response Headers",
        "name": "responseHeaders",
        "placeholder": "Add Response Header",
        "description": "Add headers to the webhook response",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "entries",
            "displayName": "Entries",
            "values": [
              {
                "displayName": "Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Name of the header"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "Value of the header"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Put Response in Field",
        "name": "responseKey",
        "type": "string",
        "displayOptions": {
          "show": {
            "/respondWith": [
              "allIncomingItems",
              "firstIncomingItem"
            ]
          }
        },
        "default": "",
        "description": "The name of the response field to put all items in",
        "placeholder": "e.g. data"
      },
      {
        "displayName": "Enable Streaming",
        "name": "enableStreaming",
        "type": "boolean",
        "default": true,
        "description": "Whether to enable streaming to the response",
        "displayOptions": {
          "show": {
            "/respondWith": [
              "allIncomingItems",
              "firstIncomingItem",
              "text",
              "json",
              "jwt"
            ],
            "@version": [
              {
                "_cnd": {
                  "gte": 1.5
                }
              }
            ]
          }
        }
      }
    ]
  }
]', '[]', '[
  {
    "name": "jwtAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "respondWith": [
          "jwt"
        ]
      }
    }
  }
]', '[
  "={{((version, parameters) => {\n    const multipleOutputs = version === 1.3 || (version >= 1.4 && parameters.enableResponseOutput);\n    if (multipleOutputs) {\n        return [\n            {\n                type: ''main'',\n                displayName: ''Input Data'',\n            },\n            {\n                type: ''main'',\n                displayName: ''Response'',\n            },\n        ];\n    }\n    return [''main''];\n})($nodeVersion, $parameter)}}"
]', NULL, 1759383154);
