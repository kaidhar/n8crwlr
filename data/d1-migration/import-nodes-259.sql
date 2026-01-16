-- Node Data Import for Cloudflare D1 (Part 259/525)
-- Generated: 2025-10-03T05:06:10.460Z
-- Nodes 259-259 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.n8n', 'n8n-nodes-base', 'n8n', 'Handle events and perform actions on your n8n instance', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "workflow",
    "options": [
      {
        "name": "Audit",
        "value": "audit"
      },
      {
        "name": "Credential",
        "value": "credential"
      },
      {
        "name": "Execution",
        "value": "execution"
      },
      {
        "name": "Workflow",
        "value": "workflow"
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
        "name": "Generate",
        "value": "generate",
        "action": "Generate a security audit",
        "description": "Generate a security audit for this n8n instance",
        "routing": {
          "request": {
            "method": "POST",
            "url": "/audit"
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "audit"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Additional Options",
    "name": "additionalOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Categories",
        "name": "categories",
        "description": "Risk categories to include in the audit",
        "type": "multiOptions",
        "default": [],
        "options": [
          {
            "name": "Credentials",
            "value": "credentials"
          },
          {
            "name": "Database",
            "value": "database"
          },
          {
            "name": "Filesystem",
            "value": "filesystem"
          },
          {
            "name": "Instance",
            "value": "instance"
          },
          {
            "name": "Nodes",
            "value": "nodes"
          }
        ]
      },
      {
        "displayName": "Days Abandoned Workflow",
        "name": "daysAbandonedWorkflow",
        "description": "Days for a workflow to be considered abandoned if not executed",
        "type": "number",
        "default": 90
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "audit"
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
        "action": "Create a credential",
        "routing": {
          "request": {
            "method": "POST",
            "url": "/credentials"
          }
        }
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a credential",
        "routing": {
          "request": {
            "method": "DELETE",
            "url": "=/credentials/{{ $parameter.credentialId }}"
          }
        }
      },
      {
        "name": "Get Schema",
        "value": "getSchema",
        "action": "Get credential data schema for type",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/credentials/schema/{{ $parameter.credentialTypeName }}"
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "credential"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name of the new credential",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "credential"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Credential Type",
    "name": "credentialTypeName",
    "type": "string",
    "default": "",
    "description": "The available types depend on nodes installed on the n8n instance. Some built-in types include e.g. ''githubApi'', ''notionApi'', and ''slackApi''.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "credential"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Data",
    "name": "data",
    "type": "json",
    "default": "",
    "description": "A valid JSON object with properties required for this Credential Type. To see the expected format, you can use ''Get Schema'' operation.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "credential"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Credential ID",
    "name": "credentialId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "credential"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Credential Type",
    "name": "credentialTypeName",
    "type": "string",
    "default": "",
    "description": "The available types depend on nodes installed on the n8n instance. Some built-in types include e.g. ''githubApi'', ''notionApi'', and ''slackApi''.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "credential"
        ],
        "operation": [
          "getSchema"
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
        "action": "Get an execution",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/executions/{{ $parameter.executionId }}"
          }
        }
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many executions",
        "routing": {
          "request": {
            "method": "GET",
            "url": "/executions"
          },
          "send": {
            "paginate": true
          },
          "operations": {}
        }
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete an execution",
        "routing": {
          "request": {
            "method": "DELETE",
            "url": "=/executions/{{ $parameter.executionId }}"
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "execution"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Execution ID",
    "name": "executionId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "execution"
        ],
        "operation": [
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
        "resource": [
          "execution"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "execution"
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
      "maxValue": 250
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Workflow",
        "name": "workflowId",
        "type": "resourceLocator",
        "default": {
          "mode": "list",
          "value": ""
        },
        "description": "Workflow to filter the executions by",
        "modes": [
          {
            "displayName": "From List",
            "name": "list",
            "type": "list",
            "placeholder": "Select a Workflow...",
            "initType": "workflow",
            "typeOptions": {
              "searchListMethod": "searchWorkflows",
              "searchFilterRequired": false,
              "searchable": true
            }
          },
          {
            "displayName": "By URL",
            "name": "url",
            "type": "string",
            "placeholder": "https://myinstance.app.n8n.cloud/workflow/1",
            "validation": [
              {
                "type": "regex",
                "properties": {
                  "regex": ".*/workflow/([0-9a-zA-Z]{1,})",
                  "errorMessage": "Not a valid Workflow URL"
                }
              }
            ],
            "extractValue": {
              "type": "regex",
              "regex": ".*/workflow/([0-9a-zA-Z]{1,})"
            }
          },
          {
            "displayName": "ID",
            "name": "id",
            "type": "string",
            "validation": [
              {
                "type": "regex",
                "properties": {
                  "regex": "[0-9a-zA-Z]{1,}",
                  "errorMessage": "Not a valid Workflow ID"
                }
              }
            ],
            "placeholder": "1"
          }
        ],
        "routing": {
          "send": {
            "type": "query",
            "property": "workflowId",
            "value": "={{ $value || undefined }}"
          }
        }
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Error",
            "value": "error"
          },
          {
            "name": "Success",
            "value": "success"
          },
          {
            "name": "Waiting",
            "value": "waiting"
          }
        ],
        "default": "success",
        "routing": {
          "send": {
            "type": "query",
            "property": "status",
            "value": "={{ $value }}"
          }
        },
        "description": "Status to filter the executions by"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "execution"
        ],
        "operation": [
          "getAll"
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
        "displayName": "Include Execution Details",
        "name": "activeWorkflows",
        "type": "boolean",
        "default": false,
        "routing": {
          "send": {
            "type": "query",
            "property": "includeData",
            "value": "={{ $value }}"
          }
        },
        "description": "Whether to include the detailed execution data"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "execution"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Execution ID",
    "name": "executionId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "execution"
        ],
        "operation": [
          "get"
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
        "displayName": "Include Execution Details",
        "name": "activeWorkflows",
        "type": "boolean",
        "default": false,
        "routing": {
          "send": {
            "type": "query",
            "property": "includeData",
            "value": "={{ $value }}"
          }
        },
        "description": "Whether to include the detailed execution data"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "execution"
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
        "name": "Activate",
        "value": "activate",
        "action": "Activate a workflow"
      },
      {
        "name": "Create",
        "value": "create",
        "action": "Create a workflow",
        "routing": {
          "request": {
            "method": "POST",
            "url": "/workflows"
          }
        }
      },
      {
        "name": "Deactivate",
        "value": "deactivate",
        "action": "Deactivate a workflow"
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a workflow"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a workflow"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many workflows",
        "routing": {
          "request": {
            "method": "GET",
            "url": "/workflows"
          },
          "send": {
            "paginate": true
          },
          "operations": {}
        }
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a workflow"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Workflow",
    "name": "workflowId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Workflow to filter the executions by",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "activate"
        ]
      }
    }
  },
  {
    "displayName": "Workflow Object",
    "name": "workflowObject",
    "type": "json",
    "default": "{ \"name\": \"My workflow\", \"nodes\": [], \"connections\": {}, \"settings\": {} }",
    "description": "A valid JSON object with required fields: ''name'', ''nodes'', ''connections'' and ''settings''. More information can be found in the <a href=\"https://docs.n8n.io/api/api-reference/#tag/Workflow/paths/~1workflows/post\">documentation</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  },
  {
    "displayName": "Workflow",
    "name": "workflowId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Workflow to filter the executions by",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "deactivate"
        ]
      }
    }
  },
  {
    "displayName": "Workflow",
    "name": "workflowId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Workflow to filter the executions by",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": true,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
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
      "maxValue": 250
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Return Only Active Workflows",
        "name": "activeWorkflows",
        "type": "boolean",
        "default": true,
        "routing": {
          "request": {
            "qs": {
              "active": "={{ $value }}"
            }
          }
        }
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "routing": {
          "send": {
            "type": "query",
            "property": "tags",
            "value": "={{ $value !== \"\" ? $value : undefined }}"
          }
        },
        "description": "Include only workflows with these tags",
        "hint": "Comma separated list of tags (empty value is ignored)"
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "routing": {
          "request": {
            "qs": {
              "name": "={{ $value }}"
            }
          }
        }
      },
      {
        "displayName": "Project ID",
        "name": "projectId",
        "type": "string",
        "default": "",
        "routing": {
          "request": {
            "qs": {
              "projectId": "={{ $value }}"
            }
          }
        }
      },
      {
        "displayName": "Exclude Pinned Data",
        "name": "excludePinnedData",
        "description": "Whether to exclude pinned data from the response",
        "type": "boolean",
        "default": false,
        "routing": {
          "request": {
            "qs": {
              "excludePinnedData": "={{ $value }}"
            }
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Workflow",
    "name": "workflowId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Workflow to filter the executions by",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Workflow",
    "name": "workflowId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Workflow to filter the executions by",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Workflow Object",
    "name": "workflowObject",
    "type": "json",
    "default": "",
    "description": "A valid JSON object with required fields: ''name'', ''nodes'', ''connections'' and ''settings''. More information can be found in the <a href=\"https://docs.n8n.io/api/api-reference/#tag/Workflow/paths/~1workflows~1%7Bid%7D/put\">documentation</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workflow"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true
    }
  }
]', '[
  {
    "operation": "generate",
    "name": "Generate",
    "description": "Generate a security audit for this n8n instance"
  }
]', '[
  {
    "name": "n8nApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
