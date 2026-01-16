-- Node Data Import for Cloudflare D1 (Part 79/525)
-- Generated: 2025-10-03T05:06:09.334Z
-- Nodes 79-79 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.dataTable', 'n8n-nodes-base', 'Data table', 'Permanently save data across workflow executions in a table', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
    "default": "insert",
    "options": [
      {
        "name": "Delete",
        "value": "deleteRows",
        "description": "Delete row(s)",
        "action": "Delete row(s)"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get row(s)",
        "action": "Get row(s)"
      },
      {
        "name": "If Row Exists",
        "value": "rowExists",
        "description": "Match input items that are in the data table",
        "action": "If row exists"
      },
      {
        "name": "If Row Does Not Exist",
        "value": "rowNotExists",
        "description": "Match input items that are not in the data table",
        "action": "If row does not exist"
      },
      {
        "name": "Insert",
        "value": "insert",
        "description": "Insert a new row",
        "action": "Insert row"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update row(s) matching certain fields",
        "action": "Update row(s)"
      },
      {
        "name": "Upsert",
        "value": "upsert",
        "description": "Update row(s), or insert if there is no match",
        "action": "Upsert row(s)"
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
    "displayName": "Data table",
    "name": "dataTableId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ]
      }
    }
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyCondition",
    "options": [
      {
        "name": "Any Condition",
        "value": "anyCondition"
      },
      {
        "name": "All Conditions",
        "value": "allConditions"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "deleteRows"
        ]
      }
    }
  },
  {
    "displayName": "Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Column",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "dataTableId.value"
              ],
              "loadOptionsMethod": "getDataTableColumns"
            },
            "default": "id"
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "&keyName"
              ],
              "loadOptionsMethod": "getConditionsForColumn"
            },
            "default": "eq"
          },
          {
            "displayName": "Value",
            "name": "keyValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "hide": {
                "condition": [
                  "isEmpty",
                  "isNotEmpty",
                  "isTrue",
                  "isFalse"
                ]
              }
            }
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
          "deleteRows"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "minRequiredFields": 0
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Dry Run",
        "name": "dryRun",
        "type": "boolean",
        "default": false,
        "description": "Whether the operation should only be simulated, returning the rows that would have been affected"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "deleteRows"
        ]
      }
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
          "row"
        ],
        "operation": [
          "insert"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "dataTableId.value"
      ],
      "resourceMapper": {
        "valuesLabel": "Values to insert",
        "resourceMapperMethod": "getDataTables",
        "mode": "add",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": true,
        "hideNoDataError": true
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
        "displayName": "Optimize Bulk",
        "name": "optimizeBulk",
        "type": "boolean",
        "default": false,
        "noDataExpression": true,
        "description": "Whether to improve bulk insert performance 5x by not returning inserted data"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyCondition",
    "options": [
      {
        "name": "Any Condition",
        "value": "anyCondition"
      },
      {
        "name": "All Conditions",
        "value": "allConditions"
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
    }
  },
  {
    "displayName": "Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Column",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "dataTableId.value"
              ],
              "loadOptionsMethod": "getDataTableColumns"
            },
            "default": "id"
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "&keyName"
              ],
              "loadOptionsMethod": "getConditionsForColumn"
            },
            "default": "eq"
          },
          {
            "displayName": "Value",
            "name": "keyValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "hide": {
                "condition": [
                  "isEmpty",
                  "isNotEmpty",
                  "isTrue",
                  "isFalse"
                ]
              }
            }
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
      "multipleValues": true,
      "minRequiredFields": 0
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
          "get"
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
        "resource": [
          "row"
        ],
        "operation": [
          "get"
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
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyCondition",
    "options": [
      {
        "name": "Any Condition",
        "value": "anyCondition"
      },
      {
        "name": "All Conditions",
        "value": "allConditions"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "rowExists"
        ]
      }
    }
  },
  {
    "displayName": "Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Column",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "dataTableId.value"
              ],
              "loadOptionsMethod": "getDataTableColumns"
            },
            "default": "id"
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "&keyName"
              ],
              "loadOptionsMethod": "getConditionsForColumn"
            },
            "default": "eq",
            "displayOptions": {
              "show": {
                "@version": [
                  {
                    "_cnd": {
                      "lt": 0
                    }
                  }
                ]
              }
            }
          },
          {
            "displayName": "Value",
            "name": "keyValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "hide": {
                "condition": [
                  "isEmpty",
                  "isNotEmpty",
                  "isTrue",
                  "isFalse"
                ]
              }
            }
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
          "rowExists"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "minRequiredFields": 1
    }
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyCondition",
    "options": [
      {
        "name": "Any Condition",
        "value": "anyCondition"
      },
      {
        "name": "All Conditions",
        "value": "allConditions"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "rowNotExists"
        ]
      }
    }
  },
  {
    "displayName": "Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Column",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "dataTableId.value"
              ],
              "loadOptionsMethod": "getDataTableColumns"
            },
            "default": "id"
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "&keyName"
              ],
              "loadOptionsMethod": "getConditionsForColumn"
            },
            "default": "eq",
            "displayOptions": {
              "show": {
                "@version": [
                  {
                    "_cnd": {
                      "lt": 0
                    }
                  }
                ]
              }
            }
          },
          {
            "displayName": "Value",
            "name": "keyValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "hide": {
                "condition": [
                  "isEmpty",
                  "isNotEmpty",
                  "isTrue",
                  "isFalse"
                ]
              }
            }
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
          "rowNotExists"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "minRequiredFields": 1
    }
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyCondition",
    "options": [
      {
        "name": "Any Condition",
        "value": "anyCondition"
      },
      {
        "name": "All Conditions",
        "value": "allConditions"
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
    "displayName": "Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Column",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "dataTableId.value"
              ],
              "loadOptionsMethod": "getDataTableColumns"
            },
            "default": "id"
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "&keyName"
              ],
              "loadOptionsMethod": "getConditionsForColumn"
            },
            "default": "eq"
          },
          {
            "displayName": "Value",
            "name": "keyValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "hide": {
                "condition": [
                  "isEmpty",
                  "isNotEmpty",
                  "isTrue",
                  "isFalse"
                ]
              }
            }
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
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "minRequiredFields": 0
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
          "row"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "dataTableId.value"
      ],
      "resourceMapper": {
        "valuesLabel": "Values to update",
        "resourceMapperMethod": "getDataTables",
        "mode": "add",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": true,
        "hideNoDataError": true
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Must Match",
    "name": "matchType",
    "type": "options",
    "default": "anyCondition",
    "options": [
      {
        "name": "Any Condition",
        "value": "anyCondition"
      },
      {
        "name": "All Conditions",
        "value": "allConditions"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "row"
        ],
        "operation": [
          "upsert"
        ]
      }
    }
  },
  {
    "displayName": "Conditions",
    "name": "filters",
    "type": "fixedCollection",
    "default": {},
    "description": "Filter to decide which rows get",
    "options": [
      {
        "displayName": "Conditions",
        "name": "conditions",
        "values": [
          {
            "displayName": "Column",
            "name": "keyName",
            "type": "options",
            "description": "Choose from the list, or specify using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "dataTableId.value"
              ],
              "loadOptionsMethod": "getDataTableColumns"
            },
            "default": "id"
          },
          {
            "displayName": "Condition",
            "name": "condition",
            "type": "options",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "&keyName"
              ],
              "loadOptionsMethod": "getConditionsForColumn"
            },
            "default": "eq"
          },
          {
            "displayName": "Value",
            "name": "keyValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "hide": {
                "condition": [
                  "isEmpty",
                  "isNotEmpty",
                  "isTrue",
                  "isFalse"
                ]
              }
            }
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
          "upsert"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "minRequiredFields": 0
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
          "row"
        ],
        "operation": [
          "upsert"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "dataTableId.value"
      ],
      "resourceMapper": {
        "valuesLabel": "Values to upsert",
        "resourceMapperMethod": "getDataTables",
        "mode": "add",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": true,
        "hideNoDataError": true
      }
    },
    "noDataExpression": true
  }
]', '[
  {
    "operation": "deleteRows",
    "name": "Delete",
    "description": "Delete row(s)"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get row(s)"
  },
  {
    "operation": "rowExists",
    "name": "If Row Exists",
    "description": "Match input items that are in the data table"
  },
  {
    "operation": "rowNotExists",
    "name": "If Row Does Not Exist",
    "description": "Match input items that are not in the data table"
  },
  {
    "operation": "insert",
    "name": "Insert",
    "description": "Insert a new row"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update row(s) matching certain fields"
  },
  {
    "operation": "upsert",
    "name": "Upsert",
    "description": "Update row(s), or insert if there is no match"
  }
]', '[]', '[
  "main"
]', NULL, 1759383150);
