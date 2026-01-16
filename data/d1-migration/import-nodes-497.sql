-- Node Data Import for Cloudflare D1 (Part 497/525)
-- Generated: 2025-10-03T05:06:12.531Z
-- Nodes 497-497 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolHttpRequest', '@n8n/n8n-nodes-langchain', 'HTTP Request Tool', 'Makes an HTTP request and returns the response data', 'output', 'programmatic', 1, 1, 'ai_tool', 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Description",
    "name": "toolDescription",
    "type": "string",
    "default": "",
    "description": "Explain to LLM what this tool does, better description would allow LLM to produce expected result",
    "typeOptions": {
      "rows": 3
    }
  },
  {
    "displayName": "Method",
    "name": "method",
    "type": "options",
    "default": "GET",
    "options": [
      {
        "name": "DELETE",
        "value": "DELETE"
      },
      {
        "name": "GET",
        "value": "GET"
      },
      {
        "name": "PATCH",
        "value": "PATCH"
      },
      {
        "name": "POST",
        "value": "POST"
      },
      {
        "name": "PUT",
        "value": "PUT"
      }
    ]
  },
  {
    "displayName": "Tip: You can use a {placeholder} for any part of the request to be filled by the model. Provide more context about them in the placeholders section",
    "name": "placeholderNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "required": true
  },
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "none",
    "description": "Select the type of authentication to use if needed, authentication would be done by n8n and your credentials will not be shared with the LLM",
    "options": [
      {
        "name": "None",
        "value": "none"
      },
      {
        "name": "Predefined Credential Type",
        "value": "predefinedCredentialType",
        "description": "We''ve already implemented auth for many services so that you don''t have to set it up manually"
      },
      {
        "name": "Generic Credential Type",
        "value": "genericCredentialType",
        "description": "Fully customizable. Choose between basic, header, OAuth2, etc."
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Credential Type",
    "name": "nodeCredentialType",
    "type": "credentialsSelect",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "predefinedCredentialType"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Make sure you have specified the scope(s) for the Service Account in the credential",
    "name": "googleApiWarning",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "nodeCredentialType": [
          "googleApi"
        ]
      }
    }
  },
  {
    "displayName": "Generic Auth Type",
    "name": "genericAuthType",
    "type": "credentialsSelect",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "genericCredentialType"
        ]
      }
    }
  },
  {
    "displayName": "Send Query Parameters",
    "name": "sendQuery",
    "type": "boolean",
    "default": false,
    "description": "Whether the request has query params or not",
    "noDataExpression": true
  },
  {
    "displayName": "Specify Query Parameters",
    "name": "specifyQuery",
    "type": "options",
    "default": "keypair",
    "options": [
      {
        "name": "Using Fields Below",
        "value": "keypair"
      },
      {
        "name": "Using JSON Below",
        "value": "json"
      },
      {
        "name": "Let Model Specify Entire Body",
        "value": "model"
      }
    ],
    "displayOptions": {
      "show": {
        "sendQuery": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Query Parameters",
    "name": "parametersQuery",
    "type": "fixedCollection",
    "default": {
      "values": [
        {
          "name": ""
        }
      ]
    },
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value Provided",
            "name": "valueProvider",
            "type": "options",
            "options": [
              {
                "name": "By Model (and is required)",
                "value": "modelRequired"
              },
              {
                "name": "By Model (but is optional)",
                "value": "modelOptional"
              },
              {
                "name": "Using Field Below",
                "value": "fieldValue"
              }
            ],
            "default": "modelRequired"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "hint": "Use a {placeholder} for any data to be filled in by the model",
            "displayOptions": {
              "show": {
                "valueProvider": [
                  "fieldValue"
                ]
              }
            }
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "sendQuery": [
          true
        ],
        "specifyQuery": [
          "keypair"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "JSON",
    "name": "jsonQuery",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "sendQuery": [
          true
        ],
        "specifyQuery": [
          "json"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Send Headers",
    "name": "sendHeaders",
    "type": "boolean",
    "default": false,
    "description": "Whether the request has headers or not",
    "noDataExpression": true
  },
  {
    "displayName": "Specify Headers",
    "name": "specifyHeaders",
    "type": "options",
    "default": "keypair",
    "options": [
      {
        "name": "Using Fields Below",
        "value": "keypair"
      },
      {
        "name": "Using JSON Below",
        "value": "json"
      },
      {
        "name": "Let Model Specify Entire Body",
        "value": "model"
      }
    ],
    "displayOptions": {
      "show": {
        "sendHeaders": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Header Parameters",
    "name": "parametersHeaders",
    "type": "fixedCollection",
    "default": {
      "values": [
        {
          "name": ""
        }
      ]
    },
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value Provided",
            "name": "valueProvider",
            "type": "options",
            "options": [
              {
                "name": "By Model (and is required)",
                "value": "modelRequired"
              },
              {
                "name": "By Model (but is optional)",
                "value": "modelOptional"
              },
              {
                "name": "Using Field Below",
                "value": "fieldValue"
              }
            ],
            "default": "modelRequired"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "hint": "Use a {placeholder} for any data to be filled in by the model",
            "displayOptions": {
              "show": {
                "valueProvider": [
                  "fieldValue"
                ]
              }
            }
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "sendHeaders": [
          true
        ],
        "specifyHeaders": [
          "keypair"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "JSON",
    "name": "jsonHeaders",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "sendHeaders": [
          true
        ],
        "specifyHeaders": [
          "json"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Send Body",
    "name": "sendBody",
    "type": "boolean",
    "default": false,
    "description": "Whether the request has body or not",
    "noDataExpression": true
  },
  {
    "displayName": "Specify Body",
    "name": "specifyBody",
    "type": "options",
    "default": "keypair",
    "options": [
      {
        "name": "Using Fields Below",
        "value": "keypair"
      },
      {
        "name": "Using JSON Below",
        "value": "json"
      },
      {
        "name": "Let Model Specify Entire Body",
        "value": "model"
      }
    ],
    "displayOptions": {
      "show": {
        "sendBody": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Body Parameters",
    "name": "parametersBody",
    "type": "fixedCollection",
    "default": {
      "values": [
        {
          "name": ""
        }
      ]
    },
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value Provided",
            "name": "valueProvider",
            "type": "options",
            "options": [
              {
                "name": "By Model (and is required)",
                "value": "modelRequired"
              },
              {
                "name": "By Model (but is optional)",
                "value": "modelOptional"
              },
              {
                "name": "Using Field Below",
                "value": "fieldValue"
              }
            ],
            "default": "modelRequired"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "hint": "Use a {placeholder} for any data to be filled in by the model",
            "displayOptions": {
              "show": {
                "valueProvider": [
                  "fieldValue"
                ]
              }
            }
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "sendBody": [
          true
        ],
        "specifyBody": [
          "keypair"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "JSON",
    "name": "jsonBody",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "sendBody": [
          true
        ],
        "specifyBody": [
          "json"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Placeholder Definitions",
    "name": "placeholderDefinitions",
    "type": "fixedCollection",
    "default": [],
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Placeholder Name",
            "name": "name",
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
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "options": [
              {
                "name": "Not Specified (Default)",
                "value": "not specified"
              },
              {
                "name": "String",
                "value": "string"
              },
              {
                "name": "Number",
                "value": "number"
              },
              {
                "name": "Boolean",
                "value": "boolean"
              },
              {
                "name": "JSON",
                "value": "json"
              }
            ],
            "default": "not specified"
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Optimize Response",
    "name": "optimizeResponse",
    "type": "boolean",
    "default": false,
    "description": "Whether the optimize the tool response to reduce amount of data passed to the LLM that could lead to better result and reduce cost",
    "noDataExpression": true
  },
  {
    "displayName": "Expected Response Type",
    "name": "responseType",
    "type": "options",
    "default": "json",
    "options": [
      {
        "name": "JSON",
        "value": "json"
      },
      {
        "name": "HTML",
        "value": "html"
      },
      {
        "name": "Text",
        "value": "text"
      }
    ],
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Field Containing Data",
    "name": "dataField",
    "type": "string",
    "default": "",
    "description": "Specify the name of the field in the response containing the data",
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "json"
        ]
      }
    }
  },
  {
    "displayName": "Include Fields",
    "name": "fieldsToInclude",
    "type": "options",
    "default": "all",
    "description": "What fields response object should include",
    "options": [
      {
        "name": "All",
        "value": "all",
        "description": "Include all fields"
      },
      {
        "name": "Selected",
        "value": "selected",
        "description": "Include only fields specified below"
      },
      {
        "name": "Except",
        "value": "except",
        "description": "Exclude fields specified below"
      }
    ],
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "json"
        ]
      }
    }
  },
  {
    "displayName": "Fields",
    "name": "fields",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the field names. Supports dot notation. You can drag the selected fields from the input panel.",
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "json"
        ]
      },
      "hide": {
        "fieldsToInclude": [
          "all"
        ]
      }
    }
  },
  {
    "displayName": "Selector (CSS)",
    "name": "cssSelector",
    "type": "string",
    "default": "body",
    "description": "Select specific element(e.g. body) or multiple elements(e.g. div) of chosen type in the response HTML.",
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "html"
        ]
      }
    }
  },
  {
    "displayName": "Return Only Content",
    "name": "onlyContent",
    "type": "boolean",
    "default": false,
    "description": "Whether to return only content of html elements, stripping html tags and attributes",
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "html"
        ]
      }
    }
  },
  {
    "displayName": "Elements To Omit",
    "name": "elementsToOmit",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of selectors that would be excluded when extracting content",
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "html"
        ],
        "onlyContent": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Truncate Response",
    "name": "truncateResponse",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "text",
          "html"
        ]
      }
    }
  },
  {
    "displayName": "Max Response Characters",
    "name": "maxLength",
    "type": "number",
    "default": 1000,
    "displayOptions": {
      "show": {
        "optimizeResponse": [
          true
        ],
        "responseType": [
          "text",
          "html"
        ],
        "truncateResponse": [
          true
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  }
]', '[]', '[]', '[
  "ai_tool"
]', '[
  "Tool"
]', 1759383157);
