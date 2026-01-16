-- Node Data Import for Cloudflare D1 (Part 360/525)
-- Generated: 2025-10-03T05:06:11.176Z
-- Nodes 360-360 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.strapi', 'n8n-nodes-base', 'Strapi', 'Consume Strapi API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "password",
    "options": [
      {
        "name": "Username & Password",
        "value": "password"
      },
      {
        "name": "API Token",
        "value": "token"
      }
    ]
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "entry",
    "options": [
      {
        "name": "Entry",
        "value": "entry"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create an entry",
        "action": "Create an entry"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete an entry",
        "action": "Delete an entry"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get an entry",
        "action": "Get an entry"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many entries",
        "action": "Get many entries"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an entry",
        "action": "Update an entry"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Content Type",
    "name": "contentType",
    "type": "string",
    "default": "",
    "description": "Name of the content type",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the properties which should used as columns for the new rows",
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Content Type",
    "name": "contentType",
    "type": "string",
    "default": "",
    "description": "Name of the content type",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Entry ID",
    "name": "entryId",
    "type": "string",
    "default": "",
    "description": "The ID of the entry to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Content Type",
    "name": "contentType",
    "type": "string",
    "default": "",
    "description": "Name of the content type",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Entry ID",
    "name": "entryId",
    "type": "string",
    "default": "",
    "description": "The ID of the entry to get",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Content Type",
    "name": "contentType",
    "type": "string",
    "default": "",
    "description": "Name of the content type",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "getAll"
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
        "resource": [
          "entry"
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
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
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Publication State",
        "name": "publicationState",
        "type": "options",
        "options": [
          {
            "name": "Live",
            "value": "live"
          },
          {
            "name": "Preview",
            "value": "preview"
          }
        ],
        "default": "",
        "description": "Only select entries matching the publication state provided"
      },
      {
        "displayName": "Sort Fields",
        "name": "sort",
        "type": "string",
        "typeOptions": {
          "multipleValues": true,
          "multipleValueButtonText": "Add Sort Field"
        },
        "default": "",
        "placeholder": "name:asc",
        "description": "Name of the fields to sort the data by. By default will be sorted ascendingly. To modify that behavior, you have to add the sort direction after the name of sort field preceded by a colon. For example: <code>name:asc</code>."
      },
      {
        "displayName": "Where (JSON)",
        "name": "where",
        "type": "string",
        "default": "",
        "description": "JSON query to filter the data. <a href=\"https://strapi.io/documentation/developer-docs/latest/developer-resources/content-api/content-api.html#filters\">More info</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Content Type",
    "name": "contentType",
    "type": "string",
    "default": "",
    "description": "Name of the content type",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "update"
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
        "resource": [
          "entry"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the properties which should used as columns for the new rows",
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create an entry"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete an entry"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get an entry"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many entries"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update an entry"
  }
]', '[
  {
    "name": "strapiApi",
    "required": true,
    "testedBy": "strapiApiTest",
    "displayOptions": {
      "show": {
        "authentication": [
          "password"
        ]
      }
    }
  },
  {
    "name": "strapiTokenApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "token"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383155);
