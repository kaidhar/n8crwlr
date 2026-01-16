-- Node Data Import for Cloudflare D1 (Part 15/525)
-- Generated: 2025-10-03T05:06:08.993Z
-- Nodes 15-15 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.apiTemplateIo', 'n8n-nodes-base', 'APITemplate.io', 'Consume the APITemplate.io API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "image",
    "options": [
      {
        "name": "Account",
        "value": "account"
      },
      {
        "name": "Image",
        "value": "image"
      },
      {
        "name": "PDF",
        "value": "pdf"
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
        "action": "Create an image"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ]
      }
    },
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
        "action": "Create a pdf"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "pdf"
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
        "name": "Get",
        "value": "get",
        "action": "Get an account"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "account"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Template Name or ID",
    "name": "imageTemplateId",
    "type": "options",
    "default": "",
    "description": "ID of the image template to use. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getImageTemplates"
    }
  },
  {
    "displayName": "Template Name or ID",
    "name": "pdfTemplateId",
    "type": "options",
    "default": "",
    "description": "ID of the PDF template to use. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "pdf"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getPdfTemplates"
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
          "pdf",
          "image"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Download",
    "name": "download",
    "type": "boolean",
    "default": false,
    "description": "Name of the binary property to which to write the data of the read file",
    "displayOptions": {
      "show": {
        "resource": [
          "pdf",
          "image"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Put Output File in Field",
    "name": "binaryProperty",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "pdf",
          "image"
        ],
        "operation": [
          "create"
        ],
        "download": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Overrides (JSON)",
    "name": "overridesJson",
    "type": "json",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ],
        "operation": [
          "create"
        ],
        "jsonParameters": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Properties (JSON)",
    "name": "propertiesJson",
    "type": "json",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "pdf"
        ],
        "operation": [
          "create"
        ],
        "jsonParameters": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Overrides",
    "name": "overridesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "overrideValues",
        "displayName": "Override",
        "values": [
          {
            "displayName": "Properties",
            "name": "propertiesUi",
            "placeholder": "Add Property",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": true
            },
            "default": {},
            "options": [
              {
                "name": "propertyValues",
                "displayName": "Property",
                "values": [
                  {
                    "displayName": "Key",
                    "name": "key",
                    "type": "string",
                    "default": "",
                    "description": "Name of the property"
                  },
                  {
                    "displayName": "Value",
                    "name": "value",
                    "type": "string",
                    "default": "",
                    "description": "Value to the property"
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
          "image"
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
    "displayName": "Properties",
    "name": "propertiesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "propertyValues",
        "displayName": "Property",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": "",
            "description": "Name of the property"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value to the property"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "pdf"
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "File Name",
        "name": "fileName",
        "type": "string",
        "default": "",
        "description": "The name of the downloaded image/pdf. It has to include the extension. For example: report.pdf"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "pdf",
          "image"
        ],
        "download": [
          true
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create"
  }
]', '[
  {
    "name": "apiTemplateIoApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
