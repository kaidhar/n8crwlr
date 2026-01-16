-- Node Data Import for Cloudflare D1 (Part 99/525)
-- Generated: 2025-10-03T05:06:09.448Z
-- Nodes 99-99 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.erpNext', 'n8n-nodes-base', 'ERPNext', 'Consume ERPNext API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "document",
    "options": [
      {
        "name": "Document",
        "value": "document"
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
        "description": "Create a document",
        "action": "Create a document"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a document",
        "action": "Delete a document"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve a document",
        "action": "Get a document"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many documents",
        "action": "Get many documents"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a document",
        "action": "Update a document"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "DocType Name or ID",
    "name": "docType",
    "type": "options",
    "default": "",
    "description": "DocType whose documents to retrieve. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getDocTypes"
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
          "document"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "document"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Field Names or IDs",
        "name": "fields",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getDocFilters",
          "loadOptionsDependsOn": [
            "docType"
          ]
        },
        "default": [],
        "description": "Comma-separated list of fields to return. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "placeholder": "name,country"
      },
      {
        "displayName": "Filters",
        "name": "filters",
        "type": "fixedCollection",
        "default": {},
        "placeholder": "Add Filter",
        "description": "Custom Properties",
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "displayName": "Property",
            "name": "customProperty",
            "values": [
              {
                "displayName": "Field Name or ID",
                "name": "field",
                "type": "options",
                "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
                "typeOptions": {
                  "loadOptionsMethod": "getDocFields",
                  "loadOptionsDependsOn": [
                    "docType"
                  ]
                },
                "default": ""
              },
              {
                "displayName": "Operator",
                "name": "operator",
                "type": "options",
                "default": "is",
                "options": [
                  {
                    "name": "EQUALS, or GREATER",
                    "value": "equalsGreater"
                  },
                  {
                    "name": "EQUALS, or LESS",
                    "value": "equalsLess"
                  },
                  {
                    "name": "IS",
                    "value": "is"
                  },
                  {
                    "name": "IS GREATER",
                    "value": "greater"
                  },
                  {
                    "name": "IS LESS",
                    "value": "less"
                  },
                  {
                    "name": "IS NOT",
                    "value": "isNot"
                  }
                ]
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "Value of the operator condition"
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "DocType Name or ID",
    "name": "docType",
    "type": "options",
    "default": "",
    "description": "DocType you would like to create. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getDocTypes"
    }
  },
  {
    "displayName": "Properties",
    "name": "properties",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Property",
        "name": "customProperty",
        "placeholder": "Add Property",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "field",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getDocFields",
              "loadOptionsDependsOn": [
                "docType"
              ]
            },
            "default": []
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "DocType Name or ID",
    "name": "docType",
    "type": "options",
    "default": "",
    "description": "The type of document you would like to get. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getDocTypes"
    }
  },
  {
    "displayName": "Document Name",
    "name": "documentName",
    "type": "string",
    "default": "",
    "description": "The name (ID) of document you would like to get",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "DocType Name or ID",
    "name": "docType",
    "type": "options",
    "default": "",
    "description": "The type of document you would like to delete. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getDocTypes"
    }
  },
  {
    "displayName": "Document Name",
    "name": "documentName",
    "type": "string",
    "default": "",
    "description": "The name (ID) of document you would like to get",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "DocType Name or ID",
    "name": "docType",
    "type": "options",
    "default": "",
    "description": "The type of document you would like to update. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getDocTypes"
    }
  },
  {
    "displayName": "Document Name",
    "name": "documentName",
    "type": "string",
    "default": "",
    "description": "The name (ID) of document you would like to get",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Properties",
    "name": "properties",
    "type": "fixedCollection",
    "default": {},
    "description": "Properties of request body",
    "options": [
      {
        "displayName": "Property",
        "name": "customProperty",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "field",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getDocFields",
              "loadOptionsDependsOn": [
                "docType"
              ]
            },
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
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a document"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a document"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Retrieve a document"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Retrieve many documents"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a document"
  }
]', '[
  {
    "name": "erpNextApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
