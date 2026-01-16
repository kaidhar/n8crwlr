-- Node Data Import for Cloudflare D1 (Part 234/525)
-- Generated: 2025-10-03T05:06:10.305Z
-- Nodes 234-234 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.metabase', 'n8n-nodes-base', 'Metabase', 'Use the Metabase API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "questions",
    "options": [
      {
        "name": "Alert",
        "value": "alerts"
      },
      {
        "name": "Database",
        "value": "databases"
      },
      {
        "name": "Metric",
        "value": "metrics"
      },
      {
        "name": "Question",
        "value": "questions"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get a specific question",
        "routing": {
          "request": {
            "method": "GET",
            "url": "={{\"/api/card/\" + $parameter.questionId}}"
          }
        },
        "action": "Get a questions"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many questions",
        "routing": {
          "request": {
            "method": "GET",
            "url": "/api/card/"
          }
        },
        "action": "Get many questions"
      },
      {
        "name": "Result Data",
        "value": "resultData",
        "description": "Return the result of the question to a specific file format",
        "routing": {
          "request": {
            "method": "POST",
            "url": "={{\"/api/card/\" + $parameter.questionId + \"/query/\" + $parameter.format}}",
            "returnFullResponse": true,
            "encoding": "arraybuffer"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Get the results from a question"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "questions"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Question ID",
    "name": "questionId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "questions"
        ],
        "operation": [
          "get",
          "resultData"
        ]
      }
    }
  },
  {
    "displayName": "Format",
    "name": "format",
    "type": "options",
    "default": "csv",
    "options": [
      {
        "name": "CSV",
        "value": "csv"
      },
      {
        "name": "JSON",
        "value": "json"
      },
      {
        "name": "XLSX",
        "value": "xlsx"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "questions"
        ],
        "operation": [
          "resultData"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get a specific metric",
        "routing": {
          "request": {
            "method": "GET",
            "url": "={{\"/api/metric/\" + $parameter.metricId}}",
            "returnFullResponse": true
          }
        },
        "action": "Get a metric"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many metrics",
        "routing": {
          "request": {
            "method": "GET",
            "url": "/api/metric/"
          }
        },
        "action": "Get many metrics"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "metrics"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Metric ID",
    "name": "metricId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "metrics"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Add",
        "value": "addNewDatasource",
        "description": "Add a new datasource to the metabase instance",
        "routing": {
          "request": {
            "method": "POST",
            "url": "/api/database"
          }
        },
        "action": "Add a databases"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many databases",
        "routing": {
          "request": {
            "method": "GET",
            "url": "/api/database/"
          },
          "output": {
            "postReceive": [
              {
                "type": "rootProperty",
                "properties": {
                  "property": "data"
                }
              }
            ]
          }
        },
        "action": "Get many databases"
      },
      {
        "name": "Get Fields",
        "value": "getFields",
        "description": "Get fields from database",
        "routing": {
          "request": {
            "method": "GET",
            "url": "={{\"/api/database/\" + $parameter.databaseId + \"/fields\"}}"
          }
        },
        "action": "Get Fields a databases"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Database ID",
    "name": "databaseId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "getFields"
        ]
      }
    }
  },
  {
    "displayName": "Engine",
    "name": "engine",
    "type": "options",
    "default": "postgres",
    "options": [
      {
        "name": "H2",
        "value": "h2"
      },
      {
        "name": "MongoDB",
        "value": "mongo"
      },
      {
        "name": "Mysql",
        "value": "mysql"
      },
      {
        "name": "PostgreSQL",
        "value": "postgres"
      },
      {
        "name": "Redshift",
        "value": "redshift"
      },
      {
        "name": "Sqlite",
        "value": "sqlite"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ]
      }
    }
  },
  {
    "displayName": "Host",
    "name": "host",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ],
        "engine": [
          "postgres",
          "redshift",
          "mysql",
          "mongo"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ]
      }
    }
  },
  {
    "displayName": "Port",
    "name": "port",
    "type": "number",
    "default": 5432,
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ],
        "engine": [
          "postgres",
          "redshift",
          "mysql",
          "mongo"
        ]
      }
    }
  },
  {
    "displayName": "User",
    "name": "user",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ],
        "engine": [
          "postgres",
          "redshift",
          "mysql",
          "mongo"
        ]
      }
    }
  },
  {
    "displayName": "Password",
    "name": "password",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ],
        "engine": [
          "postgres",
          "redshift",
          "mysql",
          "mongo"
        ]
      }
    },
    "typeOptions": {
      "password": true
    }
  },
  {
    "displayName": "Database Name",
    "name": "dbName",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ],
        "engine": [
          "postgres",
          "redshift",
          "mysql",
          "mongo"
        ]
      }
    }
  },
  {
    "displayName": "File Path",
    "name": "filePath",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ],
        "engine": [
          "h2",
          "sqlite"
        ]
      }
    }
  },
  {
    "displayName": "Full Sync",
    "name": "fullSync",
    "type": "boolean",
    "default": true,
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "addNewDatasource"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "resource": [
          "databases"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get specific alert",
        "routing": {
          "request": {
            "method": "GET",
            "url": "={{\"/api/alert/\" + $parameter.alertId}}"
          }
        },
        "action": "Get an alert"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many alerts",
        "routing": {
          "request": {
            "method": "GET",
            "url": "/api/alert/"
          }
        },
        "action": "Get many alerts"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "alerts"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Alert ID",
    "name": "alertId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "alerts"
        ],
        "operation": [
          "get"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a specific question"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many questions"
  },
  {
    "operation": "resultData",
    "name": "Result Data",
    "description": "Return the result of the question to a specific file format"
  }
]', '[
  {
    "name": "metabaseApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
