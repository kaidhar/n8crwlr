-- Node Data Import for Cloudflare D1 (Part 166/525)
-- Generated: 2025-10-03T05:06:09.900Z
-- Nodes 166-166 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.graphql', 'n8n-nodes-base', 'GraphQL', 'Makes a GraphQL request and returns the received data', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "none",
    "description": "The way to authenticate",
    "options": [
      {
        "name": "Basic Auth",
        "value": "basicAuth"
      },
      {
        "name": "Custom Auth",
        "value": "customAuth"
      },
      {
        "name": "Digest Auth",
        "value": "digestAuth"
      },
      {
        "name": "Header Auth",
        "value": "headerAuth"
      },
      {
        "name": "None",
        "value": "none"
      },
      {
        "name": "OAuth1",
        "value": "oAuth1"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      },
      {
        "name": "Query Auth",
        "value": "queryAuth"
      }
    ]
  },
  {
    "displayName": "HTTP Request Method",
    "name": "requestMethod",
    "type": "options",
    "default": "POST",
    "description": "The underlying HTTP request method to use",
    "options": [
      {
        "name": "GET",
        "value": "GET"
      },
      {
        "name": "POST",
        "value": "POST"
      }
    ]
  },
  {
    "displayName": "Endpoint",
    "name": "endpoint",
    "type": "string",
    "default": "",
    "description": "The GraphQL endpoint",
    "required": true
  },
  {
    "displayName": "Ignore SSL Issues (Insecure)",
    "name": "allowUnauthorizedCerts",
    "type": "boolean",
    "default": false,
    "description": "Whether to download the response even if SSL certificate validation is not possible"
  },
  {
    "displayName": "Request Format",
    "name": "requestFormat",
    "type": "options",
    "default": "graphql",
    "description": "The format for the query payload",
    "options": [
      {
        "name": "GraphQL (Raw)",
        "value": "graphql"
      },
      {
        "name": "JSON",
        "value": "json"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "requestMethod": [
          "POST"
        ],
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Request Format",
    "name": "requestFormat",
    "type": "options",
    "default": "json",
    "description": "The request format for the query payload",
    "options": [
      {
        "name": "JSON (Recommended)",
        "value": "json",
        "description": "JSON object with query, variables, and operationName properties. The standard and most widely supported format for GraphQL requests."
      },
      {
        "name": "GraphQL (Raw)",
        "value": "graphql",
        "description": "Raw GraphQL query string. Not all servers support this format. Use JSON for better compatibility."
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "requestMethod": [
          "POST"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "",
    "description": "GraphQL query",
    "required": true,
    "typeOptions": {
      "rows": 6
    }
  },
  {
    "displayName": "Variables",
    "name": "variables",
    "type": "json",
    "default": "",
    "description": "Query variables as JSON object",
    "displayOptions": {
      "show": {
        "requestFormat": [
          "json"
        ],
        "requestMethod": [
          "POST"
        ]
      }
    }
  },
  {
    "displayName": "Operation Name",
    "name": "operationName",
    "type": "string",
    "default": "",
    "description": "Name of operation to execute",
    "displayOptions": {
      "show": {
        "requestFormat": [
          "json"
        ],
        "requestMethod": [
          "POST"
        ]
      }
    }
  },
  {
    "displayName": "Response Format",
    "name": "responseFormat",
    "type": "options",
    "default": "json",
    "description": "The format in which the data gets returned from the URL",
    "options": [
      {
        "name": "JSON",
        "value": "json"
      },
      {
        "name": "String",
        "value": "string"
      }
    ]
  },
  {
    "displayName": "Response Data Property Name",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the property to which to write the response data",
    "required": true,
    "displayOptions": {
      "show": {
        "responseFormat": [
          "string"
        ]
      }
    }
  },
  {
    "displayName": "Headers",
    "name": "headerParametersUi",
    "type": "fixedCollection",
    "default": {},
    "description": "The headers to send",
    "options": [
      {
        "name": "parameter",
        "displayName": "Header",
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
            "description": "Value to set for the header"
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true
    }
  }
]', '[]', '[
  {
    "name": "httpBasicAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "basicAuth"
        ]
      }
    }
  },
  {
    "name": "httpCustomAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "customAuth"
        ]
      }
    }
  },
  {
    "name": "httpDigestAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "digestAuth"
        ]
      }
    }
  },
  {
    "name": "httpHeaderAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "headerAuth"
        ]
      }
    }
  },
  {
    "name": "httpQueryAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "queryAuth"
        ]
      }
    }
  },
  {
    "name": "oAuth1Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth1"
        ]
      }
    }
  },
  {
    "name": "oAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383151);
