-- Node Data Import for Cloudflare D1 (Part 277/525)
-- Generated: 2025-10-03T05:06:10.573Z
-- Nodes 277-277 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.npm', 'n8n-nodes-base', 'Npm', 'Consume NPM registry API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "package",
    "options": [
      {
        "name": "Package",
        "value": "package"
      },
      {
        "name": "Distribution Tag",
        "value": "distTag"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getMetadata",
    "options": [
      {
        "name": "Get Metadata",
        "value": "getMetadata",
        "action": "Returns all the metadata for a package at a specific version",
        "description": "Returns all the metadata for a package at a specific version",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/{{ encodeURIComponent($parameter.packageName) }}/{{ $parameter.packageVersion }}"
          }
        }
      },
      {
        "name": "Get Versions",
        "value": "getVersions",
        "action": "Returns all the versions for a package",
        "description": "Returns all the versions for a package",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/{{ encodeURIComponent($parameter.packageName) }}"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
      },
      {
        "name": "Search",
        "value": "search",
        "action": "Search for packages",
        "description": "Search for packages",
        "routing": {
          "request": {
            "method": "GET",
            "url": "/-/v1/search",
            "qs": {
              "text": "={{$parameter.query}}",
              "size": "={{$parameter.limit}}",
              "from": "={{$parameter.offset}}",
              "popularity": 0.99
            }
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "package"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Package Name",
    "name": "packageName",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "package"
        ],
        "operation": [
          "getMetadata",
          "getVersions"
        ]
      }
    }
  },
  {
    "displayName": "Package Version",
    "name": "packageVersion",
    "type": "string",
    "default": "latest",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "package"
        ],
        "operation": [
          "getMetadata"
        ]
      }
    }
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "",
    "description": "The query text used to search for packages",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "package"
        ],
        "operation": [
          "search"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "package"
        ],
        "operation": [
          "search"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Offset",
    "name": "offset",
    "type": "number",
    "default": 0,
    "description": "Offset to return results from",
    "displayOptions": {
      "show": {
        "resource": [
          "package"
        ],
        "operation": [
          "search"
        ]
      }
    },
    "typeOptions": {
      "minValue": 0
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getMany",
    "options": [
      {
        "name": "Get All",
        "value": "getMany",
        "action": "Returns all the dist-tags for a package",
        "description": "Returns all the dist-tags for a package",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/-/package/{{ encodeURIComponent($parameter.packageName) }}/dist-tags"
          }
        }
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a the dist-tags for a package",
        "description": "Update a the dist-tags for a package",
        "routing": {
          "request": {
            "method": "PUT",
            "url": "=/-/package/{{ encodeURIComponent($parameter.packageName) }}/dist-tags/{{ encodeURIComponent($parameter.distTagName) }}"
          },
          "send": {
            "preSend": [
              null
            ]
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "distTag"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Package Name",
    "name": "packageName",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "distTag"
        ],
        "operation": [
          "getMany",
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Package Version",
    "name": "packageVersion",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "distTag"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Distribution Tag Name",
    "name": "distTagName",
    "type": "string",
    "default": "latest",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "distTag"
        ],
        "operation": [
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "getMetadata",
    "name": "Get Metadata",
    "description": "Returns all the metadata for a package at a specific version"
  },
  {
    "operation": "getVersions",
    "name": "Get Versions",
    "description": "Returns all the versions for a package"
  },
  {
    "operation": "search",
    "name": "Search",
    "description": "Search for packages"
  }
]', '[
  {
    "name": "npmApi",
    "required": false
  }
]', '[
  "main"
]', NULL, 1759383153);
