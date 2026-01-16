-- Node Data Import for Cloudflare D1 (Part 66/525)
-- Generated: 2025-10-03T05:06:09.267Z
-- Nodes 66-66 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.contentful', 'n8n-nodes-base', 'Contentful', 'Consume Contentful API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Source",
    "name": "source",
    "type": "options",
    "default": "deliveryApi",
    "description": "Pick where your data comes from, delivery or preview API",
    "options": [
      {
        "name": "Delivery API",
        "value": "deliveryApi"
      },
      {
        "name": "Preview API",
        "value": "previewApi"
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
        "name": "Asset",
        "value": "asset"
      },
      {
        "name": "Content Type",
        "value": "contentType"
      },
      {
        "name": "Entry",
        "value": "entry"
      },
      {
        "name": "Locale",
        "value": "locale"
      },
      {
        "name": "Space",
        "value": "space"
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
        "name": "Get",
        "value": "get"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "space"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contentType"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get"
      },
      {
        "name": "Get Many",
        "value": "getAll"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get",
        "value": "get"
      },
      {
        "name": "Get Many",
        "value": "getAll"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "asset"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get Many",
        "value": "getAll"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "locale"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Environment ID",
    "name": "environmentId",
    "type": "string",
    "default": "master",
    "description": "The ID for the Contentful environment (e.g. master, staging, etc.). Depending on your plan, you might not have environments. In that case use \"master\".",
    "displayOptions": {
      "show": {
        "resource": [
          "contentType"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Content Type ID",
    "name": "contentTypeId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contentType"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "RAW Data",
        "name": "rawData",
        "type": "boolean",
        "default": false,
        "description": "Whether the data should be returned RAW instead of parsed"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contentType"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Environment ID",
    "name": "environmentId",
    "type": "string",
    "default": "master",
    "description": "The ID for the Contentful environment (e.g. master, staging, etc.). Depending on your plan, you might not have environments. In that case use \"master\".",
    "displayOptions": {
      "show": {
        "resource": [
          "entry"
        ],
        "operation": [
          "get",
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "entry"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "entry"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 500
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Content Type ID",
        "name": "content_type",
        "type": "string",
        "default": "",
        "description": "To search for entries with a specific content type"
      },
      {
        "displayName": "Equal",
        "name": "equal",
        "type": "string",
        "default": "",
        "placeholder": "fields.title=n8n",
        "description": "Search for all data that matches the condition: {attribute}={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Exclude",
        "name": "exclude",
        "type": "string",
        "default": "",
        "placeholder": "fields.tags[nin]=accessories,flowers",
        "description": "Search for all data that matches the condition: {attribute}[nin]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Exist",
        "name": "exist",
        "type": "string",
        "default": "",
        "placeholder": "fields.tags[exists]=true",
        "description": "Search for all data that matches the condition: {attribute}[exists]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Fields",
        "name": "select",
        "type": "string",
        "placeholder": "fields.title",
        "default": "",
        "description": "The select operator allows you to choose what fields to return from an entity. You can choose multiple values by combining comma-separated operators."
      },
      {
        "displayName": "Include",
        "name": "include",
        "type": "string",
        "default": "",
        "placeholder": "fields.tags[in]=accessories,flowers",
        "description": "Search for all data that matches the condition: {attribute}[in]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Not Equal",
        "name": "notEqual",
        "type": "string",
        "default": "",
        "placeholder": "fields.title[ne]=n8n",
        "description": "Search for all data that matches the condition: {attribute}[ne]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "string",
        "default": "",
        "placeholder": "sys.createdAt",
        "description": "You can order items in the response by specifying the order search parameter. You can use sys properties (such as sys.createdAt) or field values (such as fields.myCustomDateField) for ordering."
      },
      {
        "displayName": "Query",
        "name": "query",
        "type": "string",
        "default": "",
        "description": "Full-text search is case insensitive and might return more results than expected. A query will only take values with more than 1 character."
      },
      {
        "displayName": "RAW Data",
        "name": "rawData",
        "type": "boolean",
        "default": false,
        "description": "Whether the data should be returned RAW instead of parsed"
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
    "displayName": "Entry ID",
    "name": "entryId",
    "type": "string",
    "default": "",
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "RAW Data",
        "name": "rawData",
        "type": "boolean",
        "default": false,
        "description": "Whether the data should be returned RAW instead of parsed"
      }
    ],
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
    "displayName": "Environment ID",
    "name": "environmentId",
    "type": "string",
    "default": "master",
    "description": "The ID for the Contentful environment (e.g. master, staging, etc.). Depending on your plan, you might not have environments. In that case use \"master\".",
    "displayOptions": {
      "show": {
        "resource": [
          "asset"
        ],
        "operation": [
          "get",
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "asset"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "asset"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 500
    }
  },
  {
    "displayName": "Asset ID",
    "name": "assetId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "asset"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Equal",
        "name": "equal",
        "type": "string",
        "default": "",
        "placeholder": "fields.title=n8n",
        "description": "Search for all data that matches the condition: {attribute}={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Exclude",
        "name": "exclude",
        "type": "string",
        "default": "",
        "placeholder": "fields.tags[nin]=accessories,flowers",
        "description": "Search for all data that matches the condition: {attribute}[nin]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Exist",
        "name": "exist",
        "type": "string",
        "default": "",
        "placeholder": "fields.tags[exists]=true",
        "description": "Search for all data that matches the condition: {attribute}[exists]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Fields",
        "name": "select",
        "type": "string",
        "placeholder": "fields.title",
        "default": "",
        "description": "The select operator allows you to choose what fields to return from an entity. You can choose multiple values by combining comma-separated operators."
      },
      {
        "displayName": "Include",
        "name": "include",
        "type": "string",
        "default": "",
        "placeholder": "fields.tags[in]=accessories,flowers",
        "description": "Search for all data that matches the condition: {attribute}[in]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Not Equal",
        "name": "notEqual",
        "type": "string",
        "default": "",
        "placeholder": "fields.title[ne]=n8n",
        "description": "Search for all data that matches the condition: {attribute}[ne]={value}. Attribute can use dot notation."
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "string",
        "default": "",
        "placeholder": "sys.createdAt",
        "description": "You can order items in the response by specifying the order search parameter. You can use sys properties (such as sys.createdAt) or field values (such as fields.myCustomDateField) for ordering."
      },
      {
        "displayName": "Query",
        "name": "query",
        "type": "string",
        "default": "",
        "description": "Full-text search is case insensitive and might return more results than expected. A query will only take values with more than 1 character."
      },
      {
        "displayName": "RAW Data",
        "name": "rawData",
        "type": "boolean",
        "default": false,
        "description": "Whether the data should be returned RAW instead of parsed"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "asset"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Environment ID",
    "name": "environmentId",
    "type": "string",
    "default": "master",
    "description": "The ID for the Contentful environment (e.g. master, staging, etc.). Depending on your plan, you might not have environments. In that case use \"master\".",
    "displayOptions": {
      "show": {
        "resource": [
          "locale"
        ],
        "operation": [
          "get",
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "locale"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "locale"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 500
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get"
  }
]', '[
  {
    "name": "contentfulApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
