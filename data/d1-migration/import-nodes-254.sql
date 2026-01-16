-- Node Data Import for Cloudflare D1 (Part 254/525)
-- Generated: 2025-10-03T05:06:10.429Z
-- Nodes 254-254 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mongoDb', 'n8n-nodes-base', 'MongoDB', 'Find, insert and update documents in MongoDB', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '1.2', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "document",
    "options": [
      {
        "name": "Search Index",
        "value": "searchIndexes"
      },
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
    "default": "find",
    "options": [
      {
        "name": "Aggregate",
        "value": "aggregate",
        "description": "Aggregate documents",
        "action": "Aggregate documents"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete documents",
        "action": "Delete documents"
      },
      {
        "name": "Find",
        "value": "find",
        "description": "Find documents",
        "action": "Find documents"
      },
      {
        "name": "Find And Replace",
        "value": "findOneAndReplace",
        "description": "Find and replace documents",
        "action": "Find and replace documents"
      },
      {
        "name": "Find And Update",
        "value": "findOneAndUpdate",
        "description": "Find and update documents",
        "action": "Find and update documents"
      },
      {
        "name": "Insert",
        "value": "insert",
        "description": "Insert documents",
        "action": "Insert documents"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update documents",
        "action": "Update documents"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "createSearchIndex",
    "options": [
      {
        "name": "Create",
        "value": "createSearchIndex",
        "action": "Create Search Index"
      },
      {
        "name": "Drop",
        "value": "dropSearchIndex",
        "action": "Drop Search Index"
      },
      {
        "name": "List",
        "value": "listSearchIndexes",
        "action": "List Search Indexes"
      },
      {
        "name": "Update",
        "value": "updateSearchIndex",
        "action": "Update Search Index"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "searchIndexes"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Collection",
    "name": "collection",
    "type": "string",
    "default": "",
    "description": "MongoDB Collection",
    "required": true
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "json",
    "default": "",
    "description": "MongoDB aggregation pipeline query in JSON format",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "aggregate"
        ],
        "resource": [
          "document"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Delete Query (JSON Format)",
    "name": "query",
    "type": "json",
    "default": "{}",
    "description": "MongoDB Delete query",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ],
        "resource": [
          "document"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "description": "Add query options",
    "options": [
      {
        "displayName": "Limit",
        "name": "limit",
        "type": "number",
        "typeOptions": {
          "minValue": 1
        },
        "default": 0,
        "description": "Use limit to specify the maximum number of documents or 0 for unlimited documents"
      },
      {
        "displayName": "Skip",
        "name": "skip",
        "type": "number",
        "default": 0,
        "description": "The number of documents to skip in the results set"
      },
      {
        "displayName": "Sort (JSON Format)",
        "name": "sort",
        "type": "json",
        "typeOptions": {
          "rows": 2
        },
        "default": "{}",
        "placeholder": "{ \"field\": -1 }",
        "description": "A JSON that defines the sort order of the result set"
      },
      {
        "displayName": "Projection (JSON Format)",
        "name": "projection",
        "type": "json",
        "typeOptions": {
          "rows": 4
        },
        "default": "{}",
        "placeholder": "{ \"_id\": 0, \"field\": 1 }",
        "description": "A JSON that defines a selection of fields to retrieve or exclude from the result set"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "find"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Query (JSON Format)",
    "name": "query",
    "type": "json",
    "default": "{}",
    "description": "MongoDB Find query",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "find"
        ],
        "resource": [
          "document"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Fields",
    "name": "fields",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the fields to be included into the new document",
    "displayOptions": {
      "show": {
        "operation": [
          "insert"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Update Key",
    "name": "updateKey",
    "type": "string",
    "default": "id",
    "description": "Name of the property which decides which rows in the database should be updated. Normally that would be \"id\".",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update",
          "findOneAndReplace",
          "findOneAndUpdate"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Fields",
    "name": "fields",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the fields to be included into the new document",
    "displayOptions": {
      "show": {
        "operation": [
          "update",
          "findOneAndReplace",
          "findOneAndUpdate"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Upsert",
    "name": "upsert",
    "type": "boolean",
    "default": false,
    "description": "Whether to perform an insert if no documents match the update key",
    "displayOptions": {
      "show": {
        "operation": [
          "update",
          "findOneAndReplace",
          "findOneAndUpdate"
        ],
        "resource": [
          "document"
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
        "displayName": "Date Fields",
        "name": "dateFields",
        "type": "string",
        "default": "",
        "description": "Comma-separated list of fields that will be parsed as Mongo Date type"
      },
      {
        "displayName": "Use Dot Notation",
        "name": "useDotNotation",
        "type": "boolean",
        "default": false,
        "description": "Whether to use dot notation to access date fields"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "update",
          "insert",
          "findOneAndReplace",
          "findOneAndUpdate"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Index Name",
    "name": "indexName",
    "type": "string",
    "default": "",
    "description": "If provided, only lists indexes with the specified name",
    "displayOptions": {
      "show": {
        "operation": [
          "listSearchIndexes"
        ],
        "resource": [
          "searchIndexes"
        ]
      }
    }
  },
  {
    "displayName": "Index Name",
    "name": "indexNameRequired",
    "type": "string",
    "default": "",
    "description": "The name of the search index",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "createSearchIndex",
          "dropSearchIndex",
          "updateSearchIndex"
        ],
        "resource": [
          "searchIndexes"
        ]
      }
    }
  },
  {
    "displayName": "Index Definition",
    "name": "indexDefinition",
    "type": "json",
    "default": "{}",
    "description": "The search index definition",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "createSearchIndex",
          "updateSearchIndex"
        ],
        "resource": [
          "searchIndexes"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Index Type",
    "name": "indexType",
    "type": "options",
    "default": "vectorSearch",
    "description": "The search index index type",
    "options": [
      {
        "value": "vectorSearch",
        "name": "Vector Search"
      },
      {
        "name": "Search",
        "value": "search"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "createSearchIndex"
        ],
        "resource": [
          "searchIndexes"
        ]
      }
    }
  }
]', '[
  {
    "operation": "aggregate",
    "name": "Aggregate",
    "description": "Aggregate documents"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete documents"
  },
  {
    "operation": "find",
    "name": "Find",
    "description": "Find documents"
  },
  {
    "operation": "findOneAndReplace",
    "name": "Find And Replace",
    "description": "Find and replace documents"
  },
  {
    "operation": "findOneAndUpdate",
    "name": "Find And Update",
    "description": "Find and update documents"
  },
  {
    "operation": "insert",
    "name": "Insert",
    "description": "Insert documents"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update documents"
  }
]', '[
  {
    "name": "mongoDb",
    "required": true,
    "testedBy": "mongoDbCredentialTest"
  }
]', '[
  "main"
]', NULL, 1759383153);
