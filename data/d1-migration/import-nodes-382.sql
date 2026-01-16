-- Node Data Import for Cloudflare D1 (Part 382/525)
-- Generated: 2025-10-03T05:06:11.302Z
-- Nodes 382-382 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.travisCi', 'n8n-nodes-base', 'TravisCI', 'Consume TravisCI API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "build",
    "options": [
      {
        "name": "Build",
        "value": "build"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "cancel",
    "options": [
      {
        "name": "Cancel",
        "value": "cancel",
        "description": "Cancel a build",
        "action": "Cancel a build"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a build",
        "action": "Get a build"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many builds",
        "action": "Get many builds"
      },
      {
        "name": "Restart",
        "value": "restart",
        "description": "Restart a build",
        "action": "Restart a build"
      },
      {
        "name": "Trigger",
        "value": "trigger",
        "description": "Trigger a build",
        "action": "Trigger a build"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "build"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Build ID",
    "name": "buildId",
    "type": "string",
    "default": "",
    "description": "Value uniquely identifying the build",
    "displayOptions": {
      "show": {
        "operation": [
          "cancel"
        ],
        "resource": [
          "build"
        ]
      }
    }
  },
  {
    "displayName": "Build ID",
    "name": "buildId",
    "type": "string",
    "default": "",
    "description": "Value uniquely identifying the build",
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "build"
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
        "displayName": "Include",
        "name": "include",
        "type": "string",
        "default": "",
        "placeholder": "build.commit",
        "description": "List of attributes to eager load"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "build"
        ],
        "operation": [
          "get"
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
          "build"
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
          "build"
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
        "displayName": "Include",
        "name": "include",
        "type": "string",
        "default": "",
        "placeholder": "build.commit",
        "description": "List of attributes to eager load"
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "options",
        "options": [
          {
            "name": "ASC",
            "value": "asc"
          },
          {
            "name": "DESC",
            "value": "desc"
          }
        ],
        "default": "asc",
        "description": "You may specify order to sort your response"
      },
      {
        "displayName": "Sort By",
        "name": "sortBy",
        "type": "options",
        "options": [
          {
            "name": "Created At",
            "value": "created_at"
          },
          {
            "name": "Finished At",
            "value": "finished_at"
          },
          {
            "name": "ID",
            "value": "id"
          },
          {
            "name": "Number",
            "value": "number"
          },
          {
            "name": "Started At",
            "value": "started_at"
          }
        ],
        "default": "number"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "build"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Build ID",
    "name": "buildId",
    "type": "string",
    "default": "",
    "description": "Value uniquely identifying the build",
    "displayOptions": {
      "show": {
        "operation": [
          "restart"
        ],
        "resource": [
          "build"
        ]
      }
    }
  },
  {
    "displayName": "Slug",
    "name": "slug",
    "type": "string",
    "default": "",
    "description": "Same as {ownerName}/{repositoryName}",
    "displayOptions": {
      "show": {
        "operation": [
          "trigger"
        ],
        "resource": [
          "build"
        ]
      }
    }
  },
  {
    "displayName": "Branch",
    "name": "branch",
    "type": "string",
    "default": "",
    "description": "Branch requested to be built",
    "displayOptions": {
      "show": {
        "operation": [
          "trigger"
        ],
        "resource": [
          "build"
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
        "displayName": "Message",
        "name": "message",
        "type": "string",
        "default": "",
        "description": "Travis-ci status message attached to the request"
      },
      {
        "displayName": "Merge Mode",
        "name": "mergeMode",
        "type": "options",
        "options": [
          {
            "name": "Deep Merge",
            "value": "deep_merge"
          },
          {
            "name": "Deep Merge Append",
            "value": "deep_merge_append"
          },
          {
            "name": "Deep Merge Prepend",
            "value": "deep_merge_prepend"
          },
          {
            "name": "Merge",
            "value": "merge"
          },
          {
            "name": "Replace",
            "value": "replace"
          }
        ],
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "build"
        ],
        "operation": [
          "trigger"
        ]
      }
    }
  }
]', '[
  {
    "operation": "cancel",
    "name": "Cancel",
    "description": "Cancel a build"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a build"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many builds"
  },
  {
    "operation": "restart",
    "name": "Restart",
    "description": "Restart a build"
  },
  {
    "operation": "trigger",
    "name": "Trigger",
    "description": "Trigger a build"
  }
]', '[
  {
    "name": "travisCiApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
