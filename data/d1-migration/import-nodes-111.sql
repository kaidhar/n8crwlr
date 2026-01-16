-- Node Data Import for Cloudflare D1 (Part 111/525)
-- Generated: 2025-10-03T05:06:09.513Z
-- Nodes 111-111 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.filemaker', 'n8n-nodes-base', 'FileMaker', 'Retrieve data from the FileMaker data API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Action",
    "name": "action",
    "type": "options",
    "default": "record",
    "options": [
      {
        "name": "Create Record",
        "value": "create"
      },
      {
        "name": "Delete Record",
        "value": "delete"
      },
      {
        "name": "Duplicate Record",
        "value": "duplicate"
      },
      {
        "name": "Edit Record",
        "value": "edit"
      },
      {
        "name": "Find Records",
        "value": "find"
      },
      {
        "name": "Get Records",
        "value": "records"
      },
      {
        "name": "Get Records By ID",
        "value": "record"
      },
      {
        "name": "Perform Script",
        "value": "performscript"
      }
    ]
  },
  {
    "displayName": "Layout Name or ID",
    "name": "layout",
    "type": "options",
    "default": "",
    "description": "FileMaker Layout Name. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {},
    "typeOptions": {
      "loadOptionsMethod": "getLayouts"
    }
  },
  {
    "displayName": "Record ID",
    "name": "recid",
    "type": "number",
    "default": "",
    "description": "Internal Record ID returned by get (recordid)",
    "required": true,
    "displayOptions": {
      "show": {
        "action": [
          "record",
          "edit",
          "delete",
          "duplicate"
        ]
      }
    }
  },
  {
    "displayName": "Offset",
    "name": "offset",
    "type": "number",
    "default": 1,
    "description": "The record number of the first record in the range of records",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "records"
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
        "action": [
          "find",
          "records"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Get Portals",
    "name": "getPortals",
    "type": "boolean",
    "default": false,
    "description": "Whether to get portal data as well",
    "displayOptions": {
      "show": {
        "action": [
          "record",
          "records",
          "find"
        ]
      }
    }
  },
  {
    "displayName": "Portals Name or ID",
    "name": "portals",
    "type": "options",
    "default": [],
    "description": "The portal result set to return. Use the portal object name or portal table name. If this parameter is omitted, the API will return all portal objects and records in the layout. For best performance, pass the portal object name or portal table name. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "displayOptions": {
      "show": {
        "action": [
          "record",
          "records",
          "find"
        ],
        "getPortals": [
          true
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "multipleValueButtonText": "Add portal",
      "loadOptionsMethod": "getPortals"
    }
  },
  {
    "displayName": "Response Layout Name or ID",
    "name": "responseLayout",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "options": [],
    "displayOptions": {
      "show": {
        "action": [
          "find"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getResponseLayouts"
    }
  },
  {
    "displayName": "Queries",
    "name": "queries",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "query",
        "displayName": "Query",
        "values": [
          {
            "displayName": "Fields",
            "name": "fields",
            "placeholder": "Add field",
            "type": "fixedCollection",
            "default": {},
            "typeOptions": {
              "multipleValues": true
            },
            "options": [
              {
                "name": "field",
                "displayName": "Field",
                "values": [
                  {
                    "displayName": "Field Name or ID",
                    "name": "name",
                    "type": "options",
                    "default": "",
                    "typeOptions": {
                      "loadOptionsMethod": "getFields"
                    },
                    "options": [],
                    "description": "Search Field. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
                  },
                  {
                    "displayName": "Value",
                    "name": "value",
                    "type": "string",
                    "default": "",
                    "description": "Value to search"
                  }
                ]
              }
            ],
            "description": "Field Name"
          },
          {
            "displayName": "Omit",
            "name": "omit",
            "type": "boolean",
            "default": false
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "action": [
          "find"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Sort Data?",
    "name": "setSort",
    "type": "boolean",
    "default": false,
    "description": "Whether to sort data",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ]
      }
    }
  },
  {
    "displayName": "Sort",
    "name": "sortParametersUi",
    "type": "fixedCollection",
    "default": {},
    "description": "Sort rules",
    "options": [
      {
        "name": "rules",
        "displayName": "Rules",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "name",
            "type": "options",
            "default": "",
            "typeOptions": {
              "loadOptionsMethod": "getFields"
            },
            "options": [],
            "description": "Field Name. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
          },
          {
            "displayName": "Order",
            "name": "value",
            "type": "options",
            "default": "ascend",
            "options": [
              {
                "name": "Ascend",
                "value": "ascend"
              },
              {
                "name": "Descend",
                "value": "descend"
              }
            ],
            "description": "Sort order"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "setSort": [
          true
        ],
        "action": [
          "find",
          "records"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Before Find Script",
    "name": "setScriptBefore",
    "type": "boolean",
    "default": false,
    "description": "Whether to define a script to be run before the action specified by the API call and after the subsequent sort",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ]
      }
    }
  },
  {
    "displayName": "Script Name or ID",
    "name": "scriptBefore",
    "type": "options",
    "default": "",
    "description": "The name of the FileMaker script to be run after the action specified by the API call and after the subsequent sort. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ],
        "setScriptBefore": [
          true
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getScripts"
    }
  },
  {
    "displayName": "Script Parameter",
    "name": "scriptBeforeParam",
    "type": "string",
    "default": "",
    "description": "A parameter for the FileMaker script",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ],
        "setScriptBefore": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Before Sort Script",
    "name": "setScriptSort",
    "type": "boolean",
    "default": false,
    "description": "Whether to define a script to be run after the action specified by the API call but before the subsequent sort",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ]
      }
    }
  },
  {
    "displayName": "Script Name or ID",
    "name": "scriptSort",
    "type": "options",
    "default": "",
    "description": "The name of the FileMaker script to be run after the action specified by the API call but before the subsequent sort. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ],
        "setScriptSort": [
          true
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getScripts"
    }
  },
  {
    "displayName": "Script Parameter",
    "name": "scriptSortParam",
    "type": "string",
    "default": "",
    "description": "A parameter for the FileMaker script",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ],
        "setScriptSort": [
          true
        ]
      }
    }
  },
  {
    "displayName": "After Sort Script",
    "name": "setScriptAfter",
    "type": "boolean",
    "default": false,
    "description": "Whether to define a script to be run after the action specified by the API call but before the subsequent sort",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ]
      }
    }
  },
  {
    "displayName": "Script Name or ID",
    "name": "scriptAfter",
    "type": "options",
    "default": "",
    "description": "The name of the FileMaker script to be run after the action specified by the API call and after the subsequent sort. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ],
        "setScriptAfter": [
          true
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getScripts"
    }
  },
  {
    "displayName": "Script Parameter",
    "name": "scriptAfterParam",
    "type": "string",
    "default": "",
    "description": "A parameter for the FileMaker script",
    "displayOptions": {
      "show": {
        "action": [
          "find",
          "record",
          "records"
        ],
        "setScriptAfter": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Mod ID",
    "name": "modId",
    "type": "number",
    "default": "",
    "description": "The last modification ID. When you use modId, a record is edited only when the modId matches.",
    "displayOptions": {
      "show": {
        "action": [
          "edit"
        ]
      }
    }
  },
  {
    "displayName": "Fields",
    "name": "fieldsParametersUi",
    "type": "fixedCollection",
    "default": {},
    "description": "Fields to define",
    "options": [
      {
        "name": "fields",
        "displayName": "Fields",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "name",
            "type": "options",
            "default": "",
            "typeOptions": {
              "loadOptionsMethod": "getFields"
            },
            "options": [],
            "description": "Field Name. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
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
        "action": [
          "create",
          "edit"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Script Name or ID",
    "name": "script",
    "type": "options",
    "default": "",
    "description": "The name of the FileMaker script to be run. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "action": [
          "performscript"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getScripts"
    }
  },
  {
    "displayName": "Script Parameter",
    "name": "scriptParam",
    "type": "string",
    "default": "",
    "description": "A parameter for the FileMaker script",
    "displayOptions": {
      "show": {
        "action": [
          "performscript"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create Record"
  },
  {
    "operation": "delete",
    "name": "Delete Record"
  },
  {
    "operation": "duplicate",
    "name": "Duplicate Record"
  },
  {
    "operation": "edit",
    "name": "Edit Record"
  },
  {
    "operation": "find",
    "name": "Find Records"
  },
  {
    "operation": "records",
    "name": "Get Records"
  },
  {
    "operation": "record",
    "name": "Get Records By ID"
  },
  {
    "operation": "performscript",
    "name": "Perform Script"
  }
]', '[
  {
    "name": "fileMaker",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
