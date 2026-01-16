-- Node Data Import for Cloudflare D1 (Part 104/525)
-- Generated: 2025-10-03T05:06:09.471Z
-- Nodes 104-104 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.executeWorkflow', 'n8n-nodes-base', 'Execute Sub-workflow', 'Execute another workflow', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 1, '1.3', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "hidden",
    "default": "call_workflow",
    "options": [
      {
        "name": "Execute a Sub-Workflow",
        "value": "call_workflow"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "This node is out of date. Please upgrade by removing it and adding a new one",
    "name": "outdatedVersionWarning",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "lte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Source",
    "name": "source",
    "type": "options",
    "default": "database",
    "description": "Where to get the workflow to execute from",
    "options": [
      {
        "name": "Database",
        "value": "database",
        "description": "Load the workflow from the database by ID"
      },
      {
        "name": "Local File",
        "value": "localFile",
        "description": "Load the workflow from a locally saved file"
      },
      {
        "name": "Parameter",
        "value": "parameter",
        "description": "Load the workflow from a parameter"
      },
      {
        "name": "URL",
        "value": "url",
        "description": "Load the workflow from an URL"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "lte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Source",
    "name": "source",
    "type": "options",
    "default": "database",
    "description": "Where to get the workflow to execute from",
    "options": [
      {
        "name": "Database",
        "value": "database",
        "description": "Load the workflow from the database by ID"
      },
      {
        "name": "Define Below",
        "value": "parameter",
        "description": "Pass the JSON code of a workflow"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.2
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Workflow ID",
    "name": "workflowId",
    "type": "string",
    "default": "",
    "description": "Note on using an expression here: if this node is set to run once with all items, they will all be sent to the <em>same</em> workflow. That workflow''s ID will be calculated by evaluating the expression for the <strong>first input item</strong>.",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "database"
        ],
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Workflow",
    "name": "workflowId",
    "type": "workflowSelector",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "database"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Workflow Path",
    "name": "workflowPath",
    "type": "string",
    "default": "",
    "description": "The path to local JSON workflow file to execute",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "localFile"
        ]
      }
    }
  },
  {
    "displayName": "Workflow JSON",
    "name": "workflowJson",
    "type": "json",
    "default": "\n\n\n",
    "description": "The workflow JSON code to execute",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "parameter"
        ]
      }
    },
    "typeOptions": {
      "rows": 10
    }
  },
  {
    "displayName": "Workflow URL",
    "name": "workflowUrl",
    "type": "string",
    "default": "",
    "description": "The URL from which to load the workflow from",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "url"
        ]
      }
    }
  },
  {
    "displayName": "Any data you pass into this node will be output by the Execute Workflow Trigger. <a href=\"https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.executeworkflow/\" target=\"_blank\">More info</a>",
    "name": "executeWorkflowNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "lte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Workflow Inputs",
    "name": "workflowInputs",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "database"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 1.2
            }
          }
        ]
      },
      "hide": {
        "workflowId": [
          ""
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "workflowId.value"
      ],
      "resourceMapper": {
        "localResourceMapperMethod": "loadSubWorkflowInputs",
        "valuesLabel": "Workflow Inputs",
        "mode": "map",
        "fieldWords": {
          "singular": "input",
          "plural": "inputs"
        },
        "addAllFields": true,
        "multiKeyMatch": false,
        "supportAutoMap": false,
        "showTypeConversionOptions": true
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "once",
    "options": [
      {
        "name": "Run once with all items",
        "value": "once",
        "description": "Pass all items into a single execution of the sub-workflow"
      },
      {
        "name": "Run once for each item",
        "value": "each",
        "description": "Call the sub-workflow individually for each item"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Wait For Sub-Workflow Completion",
        "name": "waitForSubWorkflow",
        "type": "boolean",
        "default": true,
        "description": "Whether the main workflow should wait for the sub-workflow to complete its execution before proceeding"
      }
    ]
  }
]', '[
  {
    "operation": "call_workflow",
    "name": "Execute a Sub-Workflow"
  }
]', '[]', '[
  "main"
]', NULL, 1759383150);
