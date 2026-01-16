-- Node Data Import for Cloudflare D1 (Part 292/525)
-- Generated: 2025-10-03T05:06:10.694Z
-- Nodes 292-292 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.phantombuster', 'n8n-nodes-base', 'Phantombuster', 'Consume Phantombuster API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "agent",
    "options": [
      {
        "name": "Agent",
        "value": "agent"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "launch",
    "options": [
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete an agent by ID",
        "action": "Delete an agent"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get an agent by ID",
        "action": "Get an agent"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many agents of the current user''s organization",
        "action": "Get many agents"
      },
      {
        "name": "Get Output",
        "value": "getOutput",
        "description": "Get the output of the most recent container of an agent",
        "action": "Get the output of an agent"
      },
      {
        "name": "Launch",
        "value": "launch",
        "description": "Add an agent to the launch queue",
        "action": "Add an agent to the launch queue"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "agent"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Agent Name or ID",
    "name": "agentId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ],
        "resource": [
          "agent"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getAgents"
    }
  },
  {
    "displayName": "Agent ID",
    "name": "agentId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "agent"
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
          "agent"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 25,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "agent"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 50
    }
  },
  {
    "displayName": "Agent Name or ID",
    "name": "agentId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getOutput"
        ],
        "resource": [
          "agent"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getAgents"
    }
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the outpout is presented as string. If this option gets activated, it will resolve the data automatically.",
    "displayOptions": {
      "show": {
        "operation": [
          "getOutput"
        ],
        "resource": [
          "agent"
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
        "displayName": "Prev Container ID",
        "name": "prevContainerId",
        "type": "string",
        "default": "",
        "description": "If set, the output will be retrieved from the container after the specified previous container ID"
      },
      {
        "displayName": "Prev Status",
        "name": "prevStatus",
        "type": "options",
        "options": [
          {
            "name": "Finished",
            "value": "finished"
          },
          {
            "name": "Launch Error",
            "value": "lauch error"
          },
          {
            "name": "Never Launched",
            "value": "never launched"
          },
          {
            "name": "Running",
            "value": "running"
          },
          {
            "name": "Starting",
            "value": "starting"
          },
          {
            "name": "Unknown",
            "value": "unknown"
          }
        ],
        "default": "",
        "description": "If set, allows to define which status was previously retrieved on user-side"
      },
      {
        "displayName": "Pre Runtime Event Index",
        "name": "prevRuntimeEventIndex",
        "type": "number",
        "default": 0,
        "description": "If set, the container''s runtime events will be returned in the response starting from the provided previous runtime event index"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "agent"
        ],
        "operation": [
          "getOutput"
        ]
      }
    }
  },
  {
    "displayName": "Agent Name or ID",
    "name": "agentId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "launch"
        ],
        "resource": [
          "agent"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getAgents"
    }
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the launch just include the container ID. If this option gets activated, it will resolve the data automatically.",
    "displayOptions": {
      "show": {
        "operation": [
          "launch"
        ],
        "resource": [
          "agent"
        ]
      }
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "operation": [
          "launch"
        ],
        "resource": [
          "agent"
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
        "displayName": "Arguments (JSON)",
        "name": "argumentsJson",
        "type": "json",
        "displayOptions": {
          "show": {
            "/jsonParameters": [
              true
            ]
          }
        },
        "default": "",
        "description": "Agent argument. Can either be a JSON string or a plain object. The argument can be retrieved with buster.argument in the agent’s script."
      },
      {
        "displayName": "Arguments",
        "name": "argumentsUi",
        "placeholder": "Add Argument",
        "type": "fixedCollection",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "displayOptions": {
          "show": {
            "/jsonParameters": [
              false
            ]
          }
        },
        "options": [
          {
            "name": "argumentValues",
            "displayName": "Argument",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
                "default": "",
                "description": "Name of the argument key to add"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "Value to set for the argument key"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Bonus Argument",
        "name": "bonusArgumentUi",
        "placeholder": "Add Bonus Argument",
        "type": "fixedCollection",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "displayOptions": {
          "show": {
            "/jsonParameters": [
              false
            ]
          }
        },
        "options": [
          {
            "name": "bonusArgumentValue",
            "displayName": "Bonus Argument",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
                "default": "",
                "description": "Name of the argument key to add"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "Value to set for the argument key"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Bonus Argument (JSON)",
        "name": "bonusArgumentJson",
        "type": "string",
        "displayOptions": {
          "show": {
            "/jsonParameters": [
              true
            ]
          }
        },
        "default": "",
        "description": "Agent bonus argument. Can either be a JSON string or a plain object. This bonus argument is single-use, it will only be used for the current launch. If present, it will be merged with the original argument, resulting in an effective argument that can be retrieved with buster.argument in the agent’s script."
      },
      {
        "displayName": "Manual Launch",
        "name": "manualLaunch",
        "type": "boolean",
        "default": false,
        "description": "Whether the agent will be considered as \"launched manually\""
      },
      {
        "displayName": "Max Instance Count",
        "name": "maxInstanceCount",
        "type": "number",
        "default": 0,
        "description": "If set, the agent will only be launched if the number of already running instances is below the specified number"
      },
      {
        "displayName": "Save Argument",
        "name": "saveArgument",
        "type": "string",
        "default": "",
        "description": "If true, argument will be saved as the default launch options for the agent"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "agent"
        ],
        "operation": [
          "launch"
        ]
      }
    }
  }
]', '[
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete an agent by ID"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get an agent by ID"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many agents of the current user''s organization"
  },
  {
    "operation": "getOutput",
    "name": "Get Output",
    "description": "Get the output of the most recent container of an agent"
  },
  {
    "operation": "launch",
    "name": "Launch",
    "description": "Add an agent to the launch queue"
  }
]', '[
  {
    "name": "phantombusterApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
