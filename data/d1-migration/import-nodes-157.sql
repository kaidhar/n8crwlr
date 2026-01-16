-- Node Data Import for Cloudflare D1 (Part 157/525)
-- Generated: 2025-10-03T05:06:09.850Z
-- Nodes 157-157 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleSheets', 'n8n-nodes-base', 'Google Sheets', 'Read, update and write data to Google Sheets', 'input', 'programmatic', 0, 0, NULL, 0, 0, 1, '4.7', NULL, '[
  {
    "displayName": "Manage tasks in Google Sheets using our pre-built",
    "name": "preBuiltAgentsCalloutGoogleSheets",
    "type": "callout",
    "default": "",
    "typeOptions": {
      "calloutAction": {
        "label": "Task management agent",
        "icon": "bot",
        "type": "openSampleWorkflowTemplate",
        "templateId": "task_management_agent_with_google_sheets"
      }
    }
  },
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "oAuth2",
    "options": [
      {
        "name": "Service Account",
        "value": "serviceAccount"
      },
      {
        "name": "OAuth2 (recommended)",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "sheet",
    "options": [
      {
        "name": "Document",
        "value": "spreadsheet"
      },
      {
        "name": "Sheet Within Document",
        "value": "sheet"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "read",
    "options": [
      {
        "name": "Append or Update Row",
        "value": "appendOrUpdate",
        "description": "Append a new row or update an existing one (upsert)",
        "action": "Append or update row in sheet"
      },
      {
        "name": "Append Row",
        "value": "append",
        "description": "Create a new row in a sheet",
        "action": "Append row in sheet"
      },
      {
        "name": "Clear",
        "value": "clear",
        "description": "Delete all the contents or a part of a sheet",
        "action": "Clear sheet"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new sheet",
        "action": "Create sheet"
      },
      {
        "name": "Delete",
        "value": "remove",
        "description": "Permanently delete a sheet",
        "action": "Delete sheet"
      },
      {
        "name": "Delete Rows or Columns",
        "value": "delete",
        "description": "Delete columns or rows from a sheet",
        "action": "Delete rows or columns from sheet"
      },
      {
        "name": "Get Row(s)",
        "value": "read",
        "description": "Retrieve one or more rows from a sheet",
        "action": "Get row(s) in sheet"
      },
      {
        "name": "Update Row",
        "value": "update",
        "description": "Update an existing row in a sheet",
        "action": "Update row in sheet"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Document",
    "name": "documentId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ]
      }
    }
  },
  {
    "displayName": "Sheet",
    "name": "sheetName",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "append",
          "appendOrUpdate",
          "clear",
          "delete",
          "read",
          "remove",
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "documentId.value"
      ]
    }
  },
  {
    "displayName": "Data Mode",
    "name": "dataMode",
    "type": "options",
    "default": "defineBelow",
    "description": "Whether to insert the input data this node receives in the new row",
    "options": [
      {
        "name": "Auto-Map Input Data to Columns",
        "value": "autoMapInputData",
        "description": "Use when node input properties match destination column names"
      },
      {
        "name": "Map Each Column Below",
        "value": "defineBelow",
        "description": "Set the value for each destination column"
      },
      {
        "name": "Nothing",
        "value": "nothing",
        "description": "Do not send anything"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "append"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "In this mode, make sure the incoming data is named the same as the columns in your Sheet. (Use an ''Edit Fields'' node before this node to change it if required.)",
    "name": "autoMapNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "append"
        ],
        "dataMode": [
          "autoMapInputData"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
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
                "sheetName.value"
              ],
              "loadOptionsMethod": "getSheetHeaderRowAndSkipEmpty"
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
          "sheet"
        ],
        "operation": [
          "append"
        ],
        "dataMode": [
          "defineBelow"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "multipleValueButtonText": "Add Field to Send",
      "multipleValues": true
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "append"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 4
            }
          }
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "sheetName.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "add",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Cell Format",
        "name": "cellFormat",
        "type": "options",
        "options": [
          {
            "name": "Let Google Sheets format",
            "value": "USER_ENTERED",
            "description": "Cells are styled as if you typed the values into Google Sheets directly"
          },
          {
            "name": "Let n8n format",
            "value": "RAW",
            "description": "Cells have the same types as the input data"
          }
        ],
        "default": "USER_ENTERED",
        "description": "Determines how data should be interpreted"
      },
      {
        "displayName": "Data Location on Sheet",
        "name": "locationDefine",
        "type": "fixedCollection",
        "placeholder": "Select Range",
        "default": {
          "values": {}
        },
        "options": [
          {
            "displayName": "Values",
            "name": "values",
            "values": [
              {
                "displayName": "Header Row",
                "name": "headerRow",
                "type": "number",
                "typeOptions": {
                  "minValue": 1
                },
                "default": 1,
                "description": "Index of the row which contains the keys. Starts at 1. The incoming node data is matched to the keys for assignment. The matching is case sensitive."
              }
            ]
          }
        ]
      },
      {
        "displayName": "Handling extra fields in input",
        "name": "handlingExtraData",
        "type": "options",
        "options": [
          {
            "name": "Insert in New Column(s)",
            "value": "insertInNewColumn",
            "description": "Create a new column for extra data"
          },
          {
            "name": "Ignore Them",
            "value": "ignoreIt",
            "description": "Ignore extra data"
          },
          {
            "name": "Error",
            "value": "error",
            "description": "Throw an error"
          }
        ],
        "displayOptions": {
          "show": {
            "/dataMode": [
              "autoMapInputData"
            ]
          }
        },
        "default": "insertInNewColumn",
        "description": "What do to with fields that don''t match any columns in the Google Sheet"
      },
      {
        "displayName": "Handling extra fields in input",
        "name": "handlingExtraData",
        "type": "options",
        "options": [
          {
            "name": "Insert in New Column(s)",
            "value": "insertInNewColumn",
            "description": "Create a new column for extra data"
          },
          {
            "name": "Ignore Them",
            "value": "ignoreIt",
            "description": "Ignore extra data"
          },
          {
            "name": "Error",
            "value": "error",
            "description": "Throw an error"
          }
        ],
        "displayOptions": {
          "show": {
            "/columns.mappingMode": [
              "autoMapInputData"
            ]
          }
        },
        "default": "insertInNewColumn",
        "description": "What do to with fields that don''t match any columns in the Google Sheet"
      },
      {
        "displayName": "Minimise API Calls",
        "name": "useAppend",
        "type": "boolean",
        "default": false,
        "hint": "Use if your sheet has no gaps between rows or columns",
        "description": "Whether to use append instead of update(default), this is more efficient but in some cases data might be misaligned"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "append"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Clear",
    "name": "clear",
    "type": "options",
    "default": "wholeSheet",
    "description": "What to clear",
    "options": [
      {
        "name": "Whole Sheet",
        "value": "wholeSheet"
      },
      {
        "name": "Specific Rows",
        "value": "specificRows"
      },
      {
        "name": "Specific Columns",
        "value": "specificColumns"
      },
      {
        "name": "Specific Range",
        "value": "specificRange"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "clear"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Keep First Row",
    "name": "keepFirstRow",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "clear"
        ],
        "clear": [
          "wholeSheet"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Start Row Number",
    "name": "startIndex",
    "type": "number",
    "default": 1,
    "description": "The row number to delete from, The first row is 1",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "clear"
        ],
        "clear": [
          "specificRows"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Number of Rows to Delete",
    "name": "rowsToDelete",
    "type": "number",
    "default": 1,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "clear"
        ],
        "clear": [
          "specificRows"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Start Column",
    "name": "startIndex",
    "type": "string",
    "default": "A",
    "description": "The column to delete",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "clear"
        ],
        "clear": [
          "specificColumns"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Number of Columns to Delete",
    "name": "columnsToDelete",
    "type": "number",
    "default": 1,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "clear"
        ],
        "clear": [
          "specificColumns"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Range",
    "name": "range",
    "type": "string",
    "default": "A:F",
    "description": "The table range to read from or to append data to. See the Google <a href=\"https://developers.google.com/sheets/api/guides/values#writing\">documentation</a> for the details. If it contains multiple sheets it can also be added like this: \"MySheet!A:F\"",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "clear"
        ],
        "clear": [
          "specificRange"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "n8n-sheet",
    "description": "The name of the sheet",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "create"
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
        "displayName": "Hidden",
        "name": "hidden",
        "type": "boolean",
        "default": false,
        "description": "Whether the sheet is hidden in the UI, false if it''s visible"
      },
      {
        "displayName": "Right To Left",
        "name": "rightToLeft",
        "type": "boolean",
        "default": false,
        "description": "Whether the sheet is an RTL sheet instead of an LTR sheet"
      },
      {
        "displayName": "Sheet ID",
        "name": "sheetId",
        "type": "number",
        "default": 0,
        "description": "The ID of the sheet. Must be non-negative. This field cannot be changed once set."
      },
      {
        "displayName": "Sheet Index",
        "name": "index",
        "type": "number",
        "default": 0,
        "description": "The index of the sheet within the spreadsheet"
      },
      {
        "displayName": "Tab Color",
        "name": "tabColor",
        "type": "color",
        "default": "0aa55c",
        "description": "The color of the tab in the UI"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "To Delete",
    "name": "toDelete",
    "type": "options",
    "default": "rows",
    "description": "What to delete",
    "options": [
      {
        "name": "Rows",
        "value": "rows",
        "description": "Rows to delete"
      },
      {
        "name": "Columns",
        "value": "columns",
        "description": "Columns to delete"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "delete"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Start Row Number",
    "name": "startIndex",
    "type": "number",
    "default": 2,
    "description": "The row number to delete from, The first row is 2",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "delete"
        ],
        "toDelete": [
          "rows"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Number of Rows to Delete",
    "name": "numberToDelete",
    "type": "number",
    "default": 1,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "delete"
        ],
        "toDelete": [
          "rows"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Start Column",
    "name": "startIndex",
    "type": "string",
    "default": "A",
    "description": "The column to delete",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "delete"
        ],
        "toDelete": [
          "columns"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Number of Columns to Delete",
    "name": "numberToDelete",
    "type": "number",
    "default": 1,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "delete"
        ],
        "toDelete": [
          "columns"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Filters",
    "name": "filtersUI",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Filter",
        "name": "values",
        "values": [
          {
            "displayName": "Column",
            "name": "lookupColumn",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "sheetName.value"
              ],
              "loadOptionsMethod": "getSheetHeaderRowWithGeneratedColumnNames"
            },
            "default": "",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>"
          },
          {
            "displayName": "Value",
            "name": "lookupValue",
            "type": "string",
            "default": "",
            "hint": "The column must have this value to be matched"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "read"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "multipleValueButtonText": "Add Filter",
      "multipleValues": true
    }
  },
  {
    "displayName": "Combine Filters",
    "name": "combineFilters",
    "type": "options",
    "default": "OR",
    "description": "How to combine the conditions defined in \"Filters\": AND requires all conditions to be true, OR requires at least one condition to be true",
    "options": [
      {
        "name": "AND",
        "value": "AND",
        "description": "Only rows that meet all the conditions are selected"
      },
      {
        "name": "OR",
        "value": "OR",
        "description": "Rows that meet at least one condition are selected"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "lt": 4.3
            }
          }
        ],
        "resource": [
          "sheet"
        ],
        "operation": [
          "read"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Combine Filters",
    "name": "combineFilters",
    "type": "options",
    "default": "AND",
    "description": "How to combine the conditions defined in \"Filters\": AND requires all conditions to be true, OR requires at least one condition to be true",
    "options": [
      {
        "name": "AND",
        "value": "AND",
        "description": "Only rows that meet all the conditions are selected"
      },
      {
        "name": "OR",
        "value": "OR",
        "description": "Rows that meet at least one condition are selected"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 4.3
            }
          }
        ],
        "resource": [
          "sheet"
        ],
        "operation": [
          "read"
        ]
      },
      "hide": {
        "sheetName": [
          ""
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
        "displayName": "Data Location on Sheet",
        "name": "dataLocationOnSheet",
        "type": "fixedCollection",
        "placeholder": "Select Range",
        "default": {
          "values": {
            "rangeDefinition": "detectAutomatically"
          }
        },
        "options": [
          {
            "displayName": "Values",
            "name": "values",
            "values": [
              {
                "displayName": "Range Definition",
                "name": "rangeDefinition",
                "type": "options",
                "options": [
                  {
                    "name": "Detect Automatically",
                    "value": "detectAutomatically",
                    "description": "Automatically detect the data range"
                  },
                  {
                    "name": "Specify Range (A1 Notation)",
                    "value": "specifyRangeA1",
                    "description": "Manually specify the data range"
                  },
                  {
                    "name": "Specify Range (Rows)",
                    "value": "specifyRange",
                    "description": "Manually specify the data range"
                  }
                ],
                "default": ""
              },
              {
                "displayName": "Read Rows Until",
                "name": "readRowsUntil",
                "type": "options",
                "default": "lastRowInSheet",
                "options": [
                  {
                    "name": "First Empty Row",
                    "value": "firstEmptyRow"
                  },
                  {
                    "name": "Last Row In Sheet",
                    "value": "lastRowInSheet"
                  }
                ],
                "displayOptions": {
                  "show": {
                    "rangeDefinition": [
                      "detectAutomatically"
                    ]
                  }
                }
              },
              {
                "displayName": "Header Row",
                "name": "headerRow",
                "type": "number",
                "typeOptions": {
                  "minValue": 1
                },
                "default": 1,
                "description": "Index is relative to the set ''Range'', first row index is 1",
                "hint": "Index of the row which contains the column names",
                "displayOptions": {
                  "show": {
                    "rangeDefinition": [
                      "specifyRange"
                    ]
                  }
                }
              },
              {
                "displayName": "First Data Row",
                "name": "firstDataRow",
                "type": "number",
                "typeOptions": {
                  "minValue": 1
                },
                "default": 2,
                "description": "Index is relative to the set ''Range'', first row index is 1",
                "hint": "Index of first row which contains the actual data",
                "displayOptions": {
                  "show": {
                    "rangeDefinition": [
                      "specifyRange"
                    ]
                  }
                }
              },
              {
                "displayName": "Range",
                "name": "range",
                "type": "string",
                "default": "",
                "placeholder": "A:Z",
                "description": "The table range to read from or to append data to. See the Google <a href=\"https://developers.google.com/sheets/api/guides/values#writing\">documentation</a> for the details.",
                "hint": "You can specify both the rows and the columns, e.g. C4:E7",
                "displayOptions": {
                  "show": {
                    "rangeDefinition": [
                      "specifyRangeA1"
                    ]
                  }
                }
              }
            ]
          }
        ]
      },
      {
        "displayName": "Output Formatting",
        "name": "outputFormatting",
        "type": "fixedCollection",
        "placeholder": "Add Formatting",
        "default": {
          "values": {
            "general": "UNFORMATTED_VALUE",
            "date": "FORMATTED_STRING"
          }
        },
        "options": [
          {
            "displayName": "Values",
            "name": "values",
            "values": [
              {
                "displayName": "General Formatting",
                "name": "general",
                "type": "options",
                "options": [
                  {
                    "name": "Values (unformatted)",
                    "value": "UNFORMATTED_VALUE",
                    "description": "Numbers stay as numbers, but any currency signs or special formatting is lost"
                  },
                  {
                    "name": "Values (formatted)",
                    "value": "FORMATTED_VALUE",
                    "description": "Numbers are turned to text, and displayed as in Google Sheets (e.g. with commas or currency signs)"
                  },
                  {
                    "name": "Formulas",
                    "value": "FORMULA"
                  }
                ],
                "default": "",
                "description": "Determines how values should be rendered in the output"
              },
              {
                "displayName": "Date Formatting",
                "name": "date",
                "type": "options",
                "default": "",
                "options": [
                  {
                    "name": "Formatted Text",
                    "value": "FORMATTED_STRING",
                    "description": "As displayed in Google Sheets, e.g. ''01/01/2022''"
                  },
                  {
                    "name": "Serial Number",
                    "value": "SERIAL_NUMBER",
                    "description": "A number representing the number of days since Dec 30, 1899"
                  }
                ]
              }
            ]
          }
        ]
      },
      {
        "displayName": "Return only First Matching Row",
        "name": "returnFirstMatch",
        "type": "boolean",
        "default": false,
        "description": "Whether to select the first row of the sheet or the first matching row (if filters are set)",
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "gte": 4.5
                }
              }
            ]
          }
        }
      },
      {
        "displayName": "When Filter Has Multiple Matches",
        "name": "returnAllMatches",
        "type": "options",
        "default": "returnFirstMatch",
        "options": [
          {
            "name": "Return First Match",
            "value": "returnFirstMatch",
            "description": "Return only the first match"
          },
          {
            "name": "Return All Matches",
            "value": "returnAllMatches",
            "description": "Return all values that match"
          }
        ],
        "description": "By default only the first result gets returned, Set to \"Return All Matches\" to get multiple matches",
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "lt": 4.5
                }
              }
            ]
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "read"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Data Mode",
    "name": "dataMode",
    "type": "options",
    "default": "defineBelow",
    "description": "Whether to insert the input data this node receives in the new row",
    "options": [
      {
        "name": "Auto-Map Input Data to Columns",
        "value": "autoMapInputData",
        "description": "Use when node input properties match destination column names"
      },
      {
        "name": "Map Each Column Below",
        "value": "defineBelow",
        "description": "Set the value for each destination column"
      },
      {
        "name": "Nothing",
        "value": "nothing",
        "description": "Do not send anything"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "update"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Column to match on",
    "name": "columnToMatchOn",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "update"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "sheetName.value"
      ],
      "loadOptionsMethod": "getSheetHeaderRowAndSkipEmpty"
    }
  },
  {
    "displayName": "Value of Column to Match On",
    "name": "valueToMatchOn",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "update"
        ],
        "dataMode": [
          "defineBelow"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Values to Send",
    "name": "fieldsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Field",
        "name": "values",
        "values": [
          {
            "displayName": "Column",
            "name": "column",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "sheetName.value",
                "columnToMatchOn"
              ],
              "loadOptionsMethod": "getSheetHeaderRowAndAddColumn"
            },
            "default": ""
          },
          {
            "displayName": "Column Name",
            "name": "columnName",
            "type": "string",
            "default": "",
            "displayOptions": {
              "show": {
                "column": [
                  "newColumn"
                ]
              }
            }
          },
          {
            "displayName": "Value",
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
          "sheet"
        ],
        "operation": [
          "update"
        ],
        "dataMode": [
          "defineBelow"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "update"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 4.7
            }
          }
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "sheetName.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "update",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false,
        "allowEmptyValues": true
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "update"
        ],
        "@version": [
          {
            "_cnd": {
              "between": {
                "from": 4,
                "to": 4.6
              }
            }
          }
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "sheetName.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "update",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Cell Format",
        "name": "cellFormat",
        "type": "options",
        "options": [
          {
            "name": "Let Google Sheets format",
            "value": "USER_ENTERED",
            "description": "Cells are styled as if you typed the values into Google Sheets directly"
          },
          {
            "name": "Let n8n format",
            "value": "RAW",
            "description": "Cells have the same types as the input data"
          }
        ],
        "default": "USER_ENTERED",
        "description": "Determines how data should be interpreted"
      },
      {
        "displayName": "Data Location on Sheet",
        "name": "locationDefine",
        "type": "fixedCollection",
        "placeholder": "Select Range",
        "default": {
          "values": {}
        },
        "options": [
          {
            "displayName": "Values",
            "name": "values",
            "values": [
              {
                "displayName": "Header Row",
                "name": "headerRow",
                "type": "number",
                "typeOptions": {
                  "minValue": 1
                },
                "default": 1,
                "description": "Index is relative to the set ''Range'', first row index is 1",
                "hint": "Index of the row which contains the column names"
              },
              {
                "displayName": "First Data Row",
                "name": "firstDataRow",
                "type": "number",
                "typeOptions": {
                  "minValue": 1
                },
                "default": 2,
                "description": "Index is relative to the set ''Range'', first row index is 1",
                "hint": "Index of first row which contains the actual data"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Handling extra fields in input",
        "name": "handlingExtraData",
        "type": "options",
        "options": [
          {
            "name": "Insert in New Column(s)",
            "value": "insertInNewColumn",
            "description": "Create a new column for extra data"
          },
          {
            "name": "Ignore Them",
            "value": "ignoreIt",
            "description": "Ignore extra data"
          },
          {
            "name": "Error",
            "value": "error",
            "description": "Throw an error"
          }
        ],
        "displayOptions": {
          "show": {
            "/dataMode": [
              "autoMapInputData"
            ]
          }
        },
        "default": "insertInNewColumn",
        "description": "What do to with fields that don''t match any columns in the Google Sheet"
      },
      {
        "displayName": "Handling extra fields in input",
        "name": "handlingExtraData",
        "type": "options",
        "options": [
          {
            "name": "Insert in New Column(s)",
            "value": "insertInNewColumn",
            "description": "Create a new column for extra data"
          },
          {
            "name": "Ignore Them",
            "value": "ignoreIt",
            "description": "Ignore extra data"
          },
          {
            "name": "Error",
            "value": "error",
            "description": "Throw an error"
          }
        ],
        "displayOptions": {
          "show": {
            "/columns.mappingMode": [
              "autoMapInputData"
            ]
          }
        },
        "default": "insertInNewColumn",
        "description": "What do to with fields that don''t match any columns in the Google Sheet"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "update"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Data Mode",
    "name": "dataMode",
    "type": "options",
    "default": "defineBelow",
    "description": "Whether to insert the input data this node receives in the new row",
    "options": [
      {
        "name": "Auto-Map Input Data to Columns",
        "value": "autoMapInputData",
        "description": "Use when node input properties match destination column names"
      },
      {
        "name": "Map Each Column Below",
        "value": "defineBelow",
        "description": "Set the value for each destination column"
      },
      {
        "name": "Nothing",
        "value": "nothing",
        "description": "Do not send anything"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "appendOrUpdate"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Column to match on",
    "name": "columnToMatchOn",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "appendOrUpdate"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "sheetName.value"
      ],
      "loadOptionsMethod": "getSheetHeaderRowAndSkipEmpty"
    }
  },
  {
    "displayName": "Value of Column to Match On",
    "name": "valueToMatchOn",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "appendOrUpdate"
        ],
        "dataMode": [
          "defineBelow"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Values to Send",
    "name": "fieldsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Field",
        "name": "values",
        "values": [
          {
            "displayName": "Column",
            "name": "column",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "sheetName.value",
                "columnToMatchOn"
              ],
              "loadOptionsMethod": "getSheetHeaderRowAndAddColumn"
            },
            "default": ""
          },
          {
            "displayName": "Column Name",
            "name": "columnName",
            "type": "string",
            "default": "",
            "displayOptions": {
              "show": {
                "column": [
                  "newColumn"
                ]
              }
            }
          },
          {
            "displayName": "Value",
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
          "sheet"
        ],
        "operation": [
          "appendOrUpdate"
        ],
        "dataMode": [
          "defineBelow"
        ],
        "@version": [
          3
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "appendOrUpdate"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 4.7
            }
          }
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "sheetName.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "upsert",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false,
        "allowEmptyValues": true
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "appendOrUpdate"
        ],
        "@version": [
          {
            "_cnd": {
              "between": {
                "from": 4,
                "to": 4.6
              }
            }
          }
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "sheetName.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "upsert",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Cell Format",
        "name": "cellFormat",
        "type": "options",
        "options": [
          {
            "name": "Let Google Sheets format",
            "value": "USER_ENTERED",
            "description": "Cells are styled as if you typed the values into Google Sheets directly"
          },
          {
            "name": "Let n8n format",
            "value": "RAW",
            "description": "Cells have the same types as the input data"
          }
        ],
        "default": "USER_ENTERED",
        "description": "Determines how data should be interpreted"
      },
      {
        "displayName": "Data Location on Sheet",
        "name": "locationDefine",
        "type": "fixedCollection",
        "placeholder": "Select Range",
        "default": {
          "values": {}
        },
        "options": [
          {
            "displayName": "Values",
            "name": "values",
            "values": [
              {
                "displayName": "Header Row",
                "name": "headerRow",
                "type": "number",
                "typeOptions": {
                  "minValue": 1
                },
                "default": 1,
                "description": "Index is relative to the set ''Range'', first row index is 1",
                "hint": "Index of the row which contains the column names"
              },
              {
                "displayName": "First Data Row",
                "name": "firstDataRow",
                "type": "number",
                "typeOptions": {
                  "minValue": 1
                },
                "default": 2,
                "description": "Index is relative to the set ''Range'', first row index is 1",
                "hint": "Index of first row which contains the actual data"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Handling extra fields in input",
        "name": "handlingExtraData",
        "type": "options",
        "options": [
          {
            "name": "Insert in New Column(s)",
            "value": "insertInNewColumn",
            "description": "Create a new column for extra data"
          },
          {
            "name": "Ignore Them",
            "value": "ignoreIt",
            "description": "Ignore extra data"
          },
          {
            "name": "Error",
            "value": "error",
            "description": "Throw an error"
          }
        ],
        "displayOptions": {
          "show": {
            "/dataMode": [
              "autoMapInputData"
            ]
          }
        },
        "default": "insertInNewColumn",
        "description": "What do to with fields that don''t match any columns in the Google Sheet"
      },
      {
        "displayName": "Handling extra fields in input",
        "name": "handlingExtraData",
        "type": "options",
        "options": [
          {
            "name": "Insert in New Column(s)",
            "value": "insertInNewColumn",
            "description": "Create a new column for extra data"
          },
          {
            "name": "Ignore Them",
            "value": "ignoreIt",
            "description": "Ignore extra data"
          },
          {
            "name": "Error",
            "value": "error",
            "description": "Throw an error"
          }
        ],
        "displayOptions": {
          "show": {
            "/columns.mappingMode": [
              "autoMapInputData"
            ]
          }
        },
        "default": "insertInNewColumn",
        "description": "What do to with fields that don''t match any columns in the Google Sheet"
      },
      {
        "displayName": "Minimise API Calls",
        "name": "useAppend",
        "type": "boolean",
        "default": false,
        "hint": "Use if your sheet has no gaps between rows or columns",
        "description": "Whether to use append instead of update(default), this is more efficient but in some cases data might be misaligned"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sheet"
        ],
        "operation": [
          "appendOrUpdate"
        ]
      },
      "hide": {
        "sheetName": [
          ""
        ]
      }
    }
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
        "description": "Create a spreadsheet",
        "action": "Create spreadsheet"
      },
      {
        "name": "Delete",
        "value": "deleteSpreadsheet",
        "description": "Delete a spreadsheet",
        "action": "Delete spreadsheet"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "spreadsheet"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "The title of the spreadsheet",
    "displayOptions": {
      "show": {
        "resource": [
          "spreadsheet"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Sheets",
    "name": "sheetsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "sheetValues",
        "displayName": "Sheet",
        "values": [
          {
            "displayName": "Title",
            "name": "title",
            "type": "string",
            "default": "",
            "description": "Title of the property to create"
          },
          {
            "displayName": "Hidden",
            "name": "hidden",
            "type": "boolean",
            "default": false,
            "description": "Whether the Sheet should be hidden in the UI"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "spreadsheet"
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Locale",
        "name": "locale",
        "type": "string",
        "default": "",
        "placeholder": "en_US",
        "description": "The locale of the spreadsheet in one of the following formats:\n\t\t\t\t<ul>\n\t\t\t\t\t<li>en (639-1)</li>\n\t\t\t\t\t<li>fil (639-2 if no 639-1 format exists)</li>\n\t\t\t\t\t<li>en_US (combination of ISO language an country)</li>\n\t\t\t\t<ul>"
      },
      {
        "displayName": "Recalculation Interval",
        "name": "autoRecalc",
        "type": "options",
        "options": [
          {
            "name": "Default",
            "value": "",
            "description": "Default value"
          },
          {
            "name": "On Change",
            "value": "ON_CHANGE",
            "description": "Volatile functions are updated on every change"
          },
          {
            "name": "Minute",
            "value": "MINUTE",
            "description": "Volatile functions are updated on every change and every minute"
          },
          {
            "name": "Hour",
            "value": "HOUR",
            "description": "Volatile functions are updated on every change and hourly"
          }
        ],
        "default": "",
        "description": "Cell recalculation interval options"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "spreadsheet"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Document",
    "name": "documentId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "spreadsheet"
        ],
        "operation": [
          "deleteSpreadsheet"
        ]
      }
    }
  }
]', '[
  {
    "operation": "appendOrUpdate",
    "name": "Append or Update Row",
    "description": "Append a new row or update an existing one (upsert)"
  },
  {
    "operation": "append",
    "name": "Append Row",
    "description": "Create a new row in a sheet"
  },
  {
    "operation": "clear",
    "name": "Clear",
    "description": "Delete all the contents or a part of a sheet"
  },
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new sheet"
  },
  {
    "operation": "remove",
    "name": "Delete",
    "description": "Permanently delete a sheet"
  },
  {
    "operation": "delete",
    "name": "Delete Rows or Columns",
    "description": "Delete columns or rows from a sheet"
  },
  {
    "operation": "read",
    "name": "Get Row(s)",
    "description": "Retrieve one or more rows from a sheet"
  },
  {
    "operation": "update",
    "name": "Update Row",
    "description": "Update an existing row in a sheet"
  }
]', '[
  {
    "name": "googleApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "serviceAccount"
        ]
      }
    },
    "testedBy": "googleApiCredentialTest"
  },
  {
    "name": "googleSheetsOAuth2Api",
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
