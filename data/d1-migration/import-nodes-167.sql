-- Node Data Import for Cloudflare D1 (Part 167/525)
-- Generated: 2025-10-03T05:06:09.906Z
-- Nodes 167-167 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.grist', 'n8n-nodes-base', 'Grist', 'Consume the Grist API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Create Row",
        "value": "create",
        "description": "Create rows in a table",
        "action": "Create rows in a table"
      },
      {
        "name": "Delete Row",
        "value": "delete",
        "description": "Delete rows from a table",
        "action": "Delete rows from a table"
      },
      {
        "name": "Get Many Rows",
        "value": "getAll",
        "description": "Read rows from a table",
        "action": "Read rows from a table"
      },
      {
        "name": "Update Row",
        "value": "update",
        "description": "Update rows in a table",
        "action": "Update rows in a table"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Document ID",
    "name": "docId",
    "type": "string",
    "default": "",
    "description": "In your document, click your profile icon, then Document Settings, then copy the value under \"This document''s ID\"",
    "required": true
  },
  {
    "displayName": "Table ID",
    "name": "tableId",
    "type": "string",
    "default": "",
    "description": "ID of table to operate on. If unsure, look at the Code View.",
    "required": true
  },
  {
    "displayName": "Row ID",
    "name": "rowId",
    "type": "string",
    "default": "",
    "description": "ID of the row to delete, or comma-separated list of row IDs to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ]
      }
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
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
    "displayName": "Additional Options",
    "name": "additionalOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Filter",
        "name": "filter",
        "placeholder": "Add Filter",
        "description": "Only return rows matching all of the given filters. For complex filters, create a formula column and filter for the value \"true\".",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "displayName": "Filter Properties",
            "name": "filterProperties",
            "values": [
              {
                "displayName": "Column Name or ID",
                "name": "field",
                "type": "options",
                "typeOptions": {
                  "loadOptionsDependsOn": [
                    "docId",
                    "tableId"
                  ],
                  "loadOptionsMethod": "getTableColumns"
                },
                "default": "",
                "description": "Column to apply the filter in. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
                "required": true
              },
              {
                "displayName": "Values",
                "name": "values",
                "type": "string",
                "default": "",
                "description": "Comma-separated list of values to search for in the filtered column"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Sort Order",
        "name": "sort",
        "placeholder": "Add Field",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "displayName": "Sort Properties",
            "name": "sortProperties",
            "values": [
              {
                "displayName": "Column Name or ID",
                "name": "field",
                "type": "options",
                "typeOptions": {
                  "loadOptionsDependsOn": [
                    "docId",
                    "tableId"
                  ],
                  "loadOptionsMethod": "getTableColumns"
                },
                "default": "",
                "required": true,
                "description": "Column to sort on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
              },
              {
                "displayName": "Direction",
                "name": "direction",
                "type": "options",
                "options": [
                  {
                    "name": "Ascending",
                    "value": "asc"
                  },
                  {
                    "name": "Descending",
                    "value": "desc"
                  }
                ],
                "default": "asc",
                "description": "Direction to sort in"
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Row ID",
    "name": "rowId",
    "type": "string",
    "default": "",
    "description": "ID of the row to update",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Data to Send",
    "name": "dataToSend",
    "type": "options",
    "default": "defineInNode",
    "description": "Whether to insert the input data this node receives in the new row",
    "options": [
      {
        "name": "Auto-Map Input Data to Columns",
        "value": "autoMapInputs",
        "description": "Use when node input properties match destination column names"
      },
      {
        "name": "Define Below for Each Column",
        "value": "defineInNode",
        "description": "Set the value for each destination column"
      }
    ],
    "displayOptions": {
      "show": {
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
        "operation": [
          "create",
          "update"
        ],
        "dataToSend": [
          "autoMapInputs"
        ]
      }
    }
  },
  {
    "displayName": "Fields to Send",
    "name": "fieldsToSend",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Properties",
        "name": "properties",
        "values": [
          {
            "displayName": "Column Name or ID",
            "name": "fieldId",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "type": "options",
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
        "operation": [
          "create",
          "update"
        ],
        "dataToSend": [
          "defineInNode"
        ]
      }
    },
    "typeOptions": {
      "multipleValueButtonText": "Add Field to Send",
      "multipleValues": true
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create Row",
    "description": "Create rows in a table"
  },
  {
    "operation": "delete",
    "name": "Delete Row",
    "description": "Delete rows from a table"
  },
  {
    "operation": "getAll",
    "name": "Get Many Rows",
    "description": "Read rows from a table"
  },
  {
    "operation": "update",
    "name": "Update Row",
    "description": "Update rows in a table"
  }
]', '[
  {
    "name": "gristApi",
    "required": true,
    "testedBy": "gristApiTest"
  }
]', '[
  "main"
]', NULL, 1759383151);
