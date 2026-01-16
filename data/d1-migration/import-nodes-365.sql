-- Node Data Import for Cloudflare D1 (Part 365/525)
-- Generated: 2025-10-03T05:06:11.205Z
-- Nodes 365-365 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.supabase', 'n8n-nodes-base', 'Supabase', 'Add, get, delete and update data in a table', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Use Custom Schema",
    "name": "useCustomSchema",
    "type": "boolean",
    "default": false,
    "description": "Whether to use a database schema different from the default \"public\" schema (requires schema exposure in the <a href=\"https://supabase.com/docs/guides/api/using-custom-schemas?queryGroups=language&language=curl#exposing-custom-schemas\">Supabase API</a>)",
    "noDataExpression": true
  },
  {
    "displayName": "Schema",
    "name": "schema",
    "type": "string",
    "default": "public",
    "description": "Name of database schema to use for table",
    "displayOptions": {
      "show": {
        "useCustomSchema": [
          true
        ]
      }
    },
    "noDataExpression": false
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "row",
    "options": [
      {
        "name": "Row",
        "value": "row"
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
        "description": "Create a new row",
        "action": "Create a row"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a row",
        "action": "Delete a row"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a row",
        "action": "Get a row"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many rows",
        "action": "Get many rows"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a row",
        "action": "Update a row"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Table Name or ID",
    "name": "tableId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "create",
          "delete",
          "get",
          "getAll",
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "useCustomSchema",
        "schema"
      ],
      "loadOptionsMethod": "getTables"
    }
  },
  {
    "displayName": "Select Type",
    "name": "filterType",
    "type": "options",
    "default": "manual",
    "options": [
      {
        "name": "Build Manually",
        "value": "manual"
      },
      {
        "name": "String",
        "value": "string"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyFilter",
    "options": [
      {
        "name": "Any Select Condition",
        "value": "anyFilter"
      },
      {
        "name": "All Select Conditions",
        "value": "allFilters"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "update"
        ],
        "filterType": [
          "manual"
        ]
      }
    }
  },
  {
    "displayName": "Select Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get updated",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "tableId"
              ],
              "loadOptionsMethod": "getTableColumns"
            },
            "default": ""
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "options": [
              {
                "name": "Equals",
                "value": "eq"
              },
              {
                "name": "Full-Text",
                "value": "fullText"
              },
              {
                "name": "Greater Than",
                "value": "gt"
              },
              {
                "name": "Greater Than or Equal",
                "value": "gte"
              },
              {
                "name": "ILIKE operator",
                "value": "ilike",
                "description": "Use * in place of %"
              },
              {
                "name": "Is",
                "value": "is",
                "description": "Checking for exact equality (null,true,false,unknown)"
              },
              {
                "name": "Less Than",
                "value": "lt"
              },
              {
                "name": "Less Than or Equal",
                "value": "lte"
              },
              {
                "name": "LIKE operator",
                "value": "like",
                "description": "Use * in place of %"
              },
              {
                "name": "Not Equals",
                "value": "neq"
              }
            ],
            "default": ""
          },
          {
            "displayName": "Search Function",
            "name": "searchFunction",
            "type": "options",
            "displayOptions": {
              "show": {
                "condition": [
                  "fullText"
                ]
              }
            },
            "options": [
              {
                "name": "to_tsquery",
                "value": "fts"
              },
              {
                "name": "plainto_tsquery",
                "value": "plfts"
              },
              {
                "name": "phraseto_tsquery",
                "value": "phfts"
              },
              {
                "name": "websearch_to_tsquery",
                "value": "wfts"
              }
            ],
            "default": ""
          },
          {
            "displayName": "Field Value",
            "name": "keyValue",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "update"
        ],
        "filterType": [
          "manual"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "See <a href=\"https://postgrest.org/en/stable/references/api/tables_views.html#horizontal-filtering\" target=\"_blank\">PostgREST guide</a> to creating filters",
    "name": "jsonNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "update"
        ],
        "filterType": [
          "string"
        ]
      }
    }
  },
  {
    "displayName": "Filters (String)",
    "name": "filterString",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "update"
        ],
        "filterType": [
          "string"
        ]
      }
    }
  },
  {
    "displayName": "Data to Send",
    "name": "dataToSend",
    "type": "options",
    "default": "defineBelow",
    "options": [
      {
        "name": "Auto-Map Input Data to Columns",
        "value": "autoMapInputData",
        "description": "Use when node input properties match destination column names"
      },
      {
        "name": "Define Below for Each Column",
        "value": "defineBelow",
        "description": "Set the value for each destination column"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "create",
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Inputs to Ignore",
    "name": "inputsToIgnore",
    "type": "string",
    "default": "",
    "description": "List of input properties to avoid sending, separated by commas. Leave empty to send all properties.",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "create",
          "update"
        ],
        "dataToSend": [
          "autoMapInputData"
        ]
      }
    }
  },
  {
    "displayName": "Fields to Send",
    "name": "fieldsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Field",
        "name": "fieldValues",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "fieldId",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "tableId"
              ],
              "loadOptionsMethod": "getTableColumns"
            },
            "default": ""
          },
          {
            "displayName": "Field Value",
            "name": "fieldValue",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "create",
          "update"
        ],
        "dataToSend": [
          "defineBelow"
        ]
      }
    },
    "typeOptions": {
      "multipleValueButtonText": "Add Field to Send",
      "multipleValues": true
    }
  },
  {
    "displayName": "Select Type",
    "name": "filterType",
    "type": "options",
    "default": "manual",
    "options": [
      {
        "name": "Build Manually",
        "value": "manual"
      },
      {
        "name": "String",
        "value": "string"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyFilter",
    "options": [
      {
        "name": "Any Select Condition",
        "value": "anyFilter"
      },
      {
        "name": "All Select Conditions",
        "value": "allFilters"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "delete"
        ],
        "filterType": [
          "manual"
        ]
      }
    }
  },
  {
    "displayName": "Select Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get deleted",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "tableId"
              ],
              "loadOptionsMethod": "getTableColumns"
            },
            "default": ""
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "options": [
              {
                "name": "Equals",
                "value": "eq"
              },
              {
                "name": "Full-Text",
                "value": "fullText"
              },
              {
                "name": "Greater Than",
                "value": "gt"
              },
              {
                "name": "Greater Than or Equal",
                "value": "gte"
              },
              {
                "name": "ILIKE operator",
                "value": "ilike",
                "description": "Use * in place of %"
              },
              {
                "name": "Is",
                "value": "is",
                "description": "Checking for exact equality (null,true,false,unknown)"
              },
              {
                "name": "Less Than",
                "value": "lt"
              },
              {
                "name": "Less Than or Equal",
                "value": "lte"
              },
              {
                "name": "LIKE operator",
                "value": "like",
                "description": "Use * in place of %"
              },
              {
                "name": "Not Equals",
                "value": "neq"
              }
            ],
            "default": ""
          },
          {
            "displayName": "Search Function",
            "name": "searchFunction",
            "type": "options",
            "displayOptions": {
              "show": {
                "condition": [
                  "fullText"
                ]
              }
            },
            "options": [
              {
                "name": "to_tsquery",
                "value": "fts"
              },
              {
                "name": "plainto_tsquery",
                "value": "plfts"
              },
              {
                "name": "phraseto_tsquery",
                "value": "phfts"
              },
              {
                "name": "websearch_to_tsquery",
                "value": "wfts"
              }
            ],
            "default": ""
          },
          {
            "displayName": "Field Value",
            "name": "keyValue",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "delete"
        ],
        "filterType": [
          "manual"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "See <a href=\"https://postgrest.org/en/stable/references/api/tables_views.html#horizontal-filtering\" target=\"_blank\">PostgREST guide</a> to creating filters",
    "name": "jsonNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "delete"
        ],
        "filterType": [
          "string"
        ]
      }
    }
  },
  {
    "displayName": "Filters (String)",
    "name": "filterString",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "delete"
        ],
        "filterType": [
          "string"
        ]
      }
    }
  },
  {
    "displayName": "Select Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Name or ID",
            "name": "keyName",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "tableId"
              ],
              "loadOptionsMethod": "getTableColumns"
            },
            "default": "",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>"
          },
          {
            "displayName": "Value",
            "name": "keyValue",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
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
          "row"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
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
    "displayName": "Filter",
    "name": "filterType",
    "type": "options",
    "default": "manual",
    "options": [
      {
        "name": "None",
        "value": "none"
      },
      {
        "name": "Build Manually",
        "value": "manual"
      },
      {
        "name": "String",
        "value": "string"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyFilter",
    "options": [
      {
        "name": "Any Filter",
        "value": "anyFilter"
      },
      {
        "name": "All Filters",
        "value": "allFilters"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "getAll"
        ],
        "filterType": [
          "manual"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get retrieved",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "tableId"
              ],
              "loadOptionsMethod": "getTableColumns"
            },
            "default": ""
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "options": [
              {
                "name": "Equals",
                "value": "eq"
              },
              {
                "name": "Full-Text",
                "value": "fullText"
              },
              {
                "name": "Greater Than",
                "value": "gt"
              },
              {
                "name": "Greater Than or Equal",
                "value": "gte"
              },
              {
                "name": "ILIKE operator",
                "value": "ilike",
                "description": "Use * in place of %"
              },
              {
                "name": "Is",
                "value": "is",
                "description": "Checking for exact equality (null,true,false,unknown)"
              },
              {
                "name": "Less Than",
                "value": "lt"
              },
              {
                "name": "Less Than or Equal",
                "value": "lte"
              },
              {
                "name": "LIKE operator",
                "value": "like",
                "description": "Use * in place of %"
              },
              {
                "name": "Not Equals",
                "value": "neq"
              }
            ],
            "default": ""
          },
          {
            "displayName": "Search Function",
            "name": "searchFunction",
            "type": "options",
            "displayOptions": {
              "show": {
                "condition": [
                  "fullText"
                ]
              }
            },
            "options": [
              {
                "name": "to_tsquery",
                "value": "fts"
              },
              {
                "name": "plainto_tsquery",
                "value": "plfts"
              },
              {
                "name": "phraseto_tsquery",
                "value": "phfts"
              },
              {
                "name": "websearch_to_tsquery",
                "value": "wfts"
              }
            ],
            "default": ""
          },
          {
            "displayName": "Field Value",
            "name": "keyValue",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "getAll"
        ],
        "filterType": [
          "manual"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "See <a href=\"https://postgrest.org/en/stable/references/api/tables_views.html#horizontal-filtering\" target=\"_blank\">PostgREST guide</a> to creating filters",
    "name": "jsonNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "getAll"
        ],
        "filterType": [
          "string"
        ]
      }
    }
  },
  {
    "displayName": "Filters (String)",
    "name": "filterString",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "getAll"
        ],
        "filterType": [
          "string"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new row"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a row"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a row"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many rows"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a row"
  }
]', '[
  {
    "name": "supabaseApi",
    "required": true,
    "testedBy": "supabaseApiCredentialTest"
  }
]', '[
  "main"
]', NULL, 1759383155);
