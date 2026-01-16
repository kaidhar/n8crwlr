-- Node Data Import for Cloudflare D1 (Part 138/525)
-- Generated: 2025-10-03T05:06:09.731Z
-- Nodes 138-138 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleBigQuery', 'n8n-nodes-base', 'Google BigQuery', 'Consume Google BigQuery API', 'input', 'programmatic', 0, 0, NULL, 0, 0, 1, '2.1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "oAuth2",
    "options": [
      {
        "name": "OAuth2 (recommended)",
        "value": "oAuth2"
      },
      {
        "name": "Service Account",
        "value": "serviceAccount"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "hidden",
    "default": "database",
    "options": [
      {
        "name": "Database",
        "value": "database"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "executeQuery",
    "options": [
      {
        "name": "Execute Query",
        "value": "executeQuery",
        "description": "Execute a SQL query",
        "action": "Execute a SQL query"
      },
      {
        "name": "Insert",
        "value": "insert",
        "description": "Insert rows in a table",
        "action": "Insert rows in a table"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "database"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Project",
    "name": "projectId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Projects to which you have been granted any project role",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "database"
        ],
        "operation": [
          "executeQuery",
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "Dataset",
    "name": "datasetId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "database"
        ],
        "operation": [
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "Table",
    "name": "tableId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "database"
        ],
        "operation": [
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "SQL Query",
    "name": "sqlQuery",
    "type": "string",
    "default": "",
    "description": "SQL query to execute, you can find more information <a href=\"https://cloud.google.com/bigquery/docs/reference/standard-sql/query-syntax\" target=\"_blank\">here</a>. Standard SQL syntax used by default, but you can also use Legacy SQL syntax by using optinon ''Use Legacy SQL''.",
    "displayOptions": {
      "hide": {
        "/options.useLegacySql": [
          true
        ]
      },
      "show": {
        "resource": [
          "database"
        ],
        "operation": [
          "executeQuery"
        ]
      }
    },
    "typeOptions": {
      "editor": "sqlEditor"
    },
    "noDataExpression": true
  },
  {
    "displayName": "SQL Query",
    "name": "sqlQuery",
    "type": "string",
    "default": "",
    "description": "SQL query to execute, you can find more information about Legacy SQL syntax <a href=\"https://cloud.google.com/bigquery/docs/reference/standard-sql/query-syntax\" target=\"_blank\">here</a>",
    "displayOptions": {
      "show": {
        "/options.useLegacySql": [
          true
        ],
        "resource": [
          "database"
        ],
        "operation": [
          "executeQuery"
        ]
      }
    },
    "typeOptions": {
      "editor": "sqlEditor"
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
        "displayName": "Default Dataset Name or ID",
        "name": "defaultDataset",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getDatasets",
          "loadOptionsDependsOn": [
            "projectId.value"
          ]
        },
        "default": "",
        "description": "If not set, all table names in the query string must be qualified in the format ''datasetId.tableId''. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Dry Run",
        "name": "dryRun",
        "type": "boolean",
        "default": false,
        "description": "Whether set to true BigQuery doesn''t run the job. Instead, if the query is valid, BigQuery returns statistics about the job such as how many bytes would be processed. If the query is invalid, an error returns."
      },
      {
        "displayName": "Include Schema in Output",
        "name": "includeSchema",
        "type": "boolean",
        "default": false,
        "description": "Whether to include the schema in the output. If set to true, the output will contain key ''_schema'' with the schema of the table.",
        "displayOptions": {
          "hide": {
            "rawOutput": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Location (Region)",
        "name": "location",
        "type": "string",
        "default": "",
        "placeholder": "e.g. europe-west3",
        "description": "Location or the region where data would be stored and processed. Pricing for storage and analysis is also defined by location of data and reservations, more information <a href=\"https://cloud.google.com/bigquery/docs/locations\" target=\"_blank\">here</a>."
      },
      {
        "displayName": "Maximum Bytes Billed",
        "name": "maximumBytesBilled",
        "type": "string",
        "default": "",
        "description": "Limits the bytes billed for this query. Queries with bytes billed above this limit will fail (without incurring a charge). String in <a href=\"https://developers.google.com/discovery/v1/type-format?utm_source=cloud.google.com&utm_medium=referral\" target=\"_blank\">Int64Value</a> format"
      },
      {
        "displayName": "Max Results Per Page",
        "name": "maxResults",
        "type": "number",
        "default": 1000,
        "description": "Maximum number of results to return per page of results. This is particularly useful when dealing with large datasets. It will not affect the total number of results returned, e.g. rows in a table. You can use LIMIT in your SQL query to limit the number of rows returned."
      },
      {
        "displayName": "Timeout",
        "name": "timeoutMs",
        "type": "number",
        "default": 10000,
        "hint": "How long to wait for the query to complete, in milliseconds",
        "description": "Specifies the maximum amount of time, in milliseconds, that the client is willing to wait for the query to complete. Be aware that the call is not guaranteed to wait for the specified timeout; it typically returns after around 200 seconds (200,000 milliseconds), even if the query is not complete."
      },
      {
        "displayName": "Raw Output",
        "name": "rawOutput",
        "type": "boolean",
        "default": false,
        "displayOptions": {
          "hide": {
            "dryRun": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Use Legacy SQL",
        "name": "useLegacySql",
        "type": "boolean",
        "default": false,
        "description": "Whether to use BigQuery''s legacy SQL dialect for this query. If set to false, the query will use BigQuery''s standard SQL."
      },
      {
        "displayName": "Return Integers as Numbers",
        "name": "returnAsNumbers",
        "type": "boolean",
        "default": false,
        "description": "Whether all integer values will be returned as numbers. If set to false, all integer values will be returned as strings."
      },
      {
        "displayName": "Query Parameters (Named)",
        "name": "queryParameters",
        "type": "fixedCollection",
        "description": "Use <a href=\"https://cloud.google.com/bigquery/docs/parameterized-queries#using_structs_in_parameterized_queries\" target=\"_blank\">parameterized queries</a> to prevent SQL injections. Positional arguments are not supported at the moment. This feature won''t be available when using legacy SQL.",
        "displayOptions": {
          "hide": {
            "/options.useLegacySql": [
              true
            ]
          }
        },
        "typeOptions": {
          "multipleValues": true
        },
        "placeholder": "Add Parameter",
        "default": {
          "namedParameters": [
            {
              "name": "",
              "value": ""
            }
          ]
        },
        "options": [
          {
            "name": "namedParameters",
            "displayName": "Named Parameter",
            "values": [
              {
                "displayName": "Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Name of the parameter"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "The substitute value. It must be a string. Arrays, dates and struct types mentioned in <a href=\"https://cloud.google.com/bigquery/docs/parameterized-queries#using_structs_in_parameterized_queries\" target=\"_blank\">the official documentation</a> are not yet supported."
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "database"
        ],
        "operation": [
          "executeQuery"
        ]
      }
    }
  },
  {
    "displayName": "Data Mode",
    "name": "dataMode",
    "type": "options",
    "default": "autoMap",
    "description": "Whether to insert the input data this node receives in the new row",
    "options": [
      {
        "name": "Auto-Map Input Data",
        "value": "autoMap",
        "description": "Use when node input properties match destination field names"
      },
      {
        "name": "Map Each Field Below",
        "value": "define",
        "description": "Set the value for each destination field"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "database"
        ],
        "operation": [
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "In this mode, make sure the incoming data fields are named the same as the columns in BigQuery. (Use an ''Edit Fields'' node before this node to change them if required.)",
    "name": "info",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "dataMode": [
          "autoMap"
        ],
        "resource": [
          "database"
        ],
        "operation": [
          "insert"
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
        "name": "values",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "fieldId",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsDependsOn": [
                "projectId.value",
                "datasetId.value",
                "tableId.value"
              ],
              "loadOptionsMethod": "getSchema"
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
        "dataMode": [
          "define"
        ],
        "resource": [
          "database"
        ],
        "operation": [
          "insert"
        ]
      }
    },
    "typeOptions": {
      "multipleValueButtonText": "Add Field",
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
        "displayName": "Batch Size",
        "name": "batchSize",
        "type": "number",
        "default": 100,
        "typeOptions": {
          "minValue": 1
        }
      },
      {
        "displayName": "Ignore Unknown Values",
        "name": "ignoreUnknownValues",
        "type": "boolean",
        "default": false,
        "description": "Whether to gnore row values that do not match the schema"
      },
      {
        "displayName": "Skip Invalid Rows",
        "name": "skipInvalidRows",
        "type": "boolean",
        "default": false,
        "description": "Whether to skip rows with values that do not match the schema"
      },
      {
        "displayName": "Template Suffix",
        "name": "templateSuffix",
        "type": "string",
        "default": "",
        "description": "Create a new table based on the destination table and insert rows into the new table. The new table will be named <code>{destinationTable}{templateSuffix}</code>"
      },
      {
        "displayName": "Trace ID",
        "name": "traceId",
        "type": "string",
        "default": "",
        "description": "Unique ID for the request, for debugging only. It is case-sensitive, limited to up to 36 ASCII characters. A UUID is recommended."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "database"
        ],
        "operation": [
          "insert"
        ]
      }
    }
  }
]', '[
  {
    "operation": "executeQuery",
    "name": "Execute Query",
    "description": "Execute a SQL query"
  },
  {
    "operation": "insert",
    "name": "Insert",
    "description": "Insert rows in a table"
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
    }
  },
  {
    "name": "googleBigQueryOAuth2Api",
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
