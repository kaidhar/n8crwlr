-- Node Data Import for Cloudflare D1 (Part 264/525)
-- Generated: 2025-10-03T05:06:10.489Z
-- Nodes 264-264 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.netlify', 'n8n-nodes-base', 'Netlify', 'Consume Netlify API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "deploy",
    "options": [
      {
        "name": "Deploy",
        "value": "deploy"
      },
      {
        "name": "Site",
        "value": "site"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Cancel",
        "value": "cancel",
        "description": "Cancel a deployment",
        "action": "Cancel a deployment"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new deployment",
        "action": "Create a deployment"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a deployment",
        "action": "Get a deployment"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many deployments",
        "action": "Get many deployments"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "deploy"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "Enter the Site ID. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deploy"
        ],
        "operation": [
          "get",
          "create",
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Deploy ID",
    "name": "deployId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "deploy"
        ],
        "operation": [
          "get",
          "cancel"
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
          "deploy"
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
        "resource": [
          "deploy"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 200
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Branch",
        "name": "branch",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "deploy"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "delete",
    "options": [
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a site",
        "action": "Delete a site"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a site",
        "action": "Get a site"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Returns many sites",
        "action": "Get many sites"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Site ID",
    "name": "siteId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "site"
        ],
        "operation": [
          "get",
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
        ],
        "resource": [
          "site"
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
        "resource": [
          "site"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 200
    }
  }
]', '[
  {
    "operation": "cancel",
    "name": "Cancel",
    "description": "Cancel a deployment"
  },
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new deployment"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a deployment"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many deployments"
  }
]', '[
  {
    "name": "netlifyApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
