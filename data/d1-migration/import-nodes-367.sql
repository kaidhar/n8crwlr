-- Node Data Import for Cloudflare D1 (Part 367/525)
-- Generated: 2025-10-03T05:06:11.213Z
-- Nodes 367-367 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.switch', 'n8n-nodes-base', 'Switch', 'Route items depending on defined expression or rules', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 1, '3.3', NULL, '[
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "rules",
    "description": "How data should be routed",
    "options": [
      {
        "name": "Rules",
        "value": "rules",
        "description": "Build a matching rule for each output"
      },
      {
        "name": "Expression",
        "value": "expression",
        "description": "Write an expression to return the output index"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Number of Outputs",
    "name": "numberOutputs",
    "type": "number",
    "default": 4,
    "description": "How many outputs to create",
    "displayOptions": {
      "show": {
        "mode": [
          "expression"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 3.3
            }
          }
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Number of Outputs",
    "name": "numberOutputs",
    "type": "number",
    "default": 4,
    "description": "How many outputs to create",
    "displayOptions": {
      "show": {
        "mode": [
          "expression"
        ],
        "@version": [
          {
            "_cnd": {
              "lt": 3.3
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Output Index",
    "name": "output",
    "type": "number",
    "default": "={{}}",
    "description": "The output index to send the input item to. Use an expression to calculate which input item should be routed to which output. The expression must return a number.",
    "displayOptions": {
      "show": {
        "mode": [
          "expression"
        ]
      }
    }
  },
  {
    "displayName": "Routing Rules",
    "name": "rules",
    "type": "fixedCollection",
    "default": {
      "values": [
        {
          "conditions": {
            "options": {
              "caseSensitive": true,
              "leftValue": "",
              "typeValidation": "strict"
            },
            "conditions": [
              {
                "leftValue": "",
                "rightValue": "",
                "operator": {
                  "type": "string",
                  "operation": "equals"
                }
              }
            ],
            "combinator": "and"
          }
        }
      ]
    },
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Conditions",
            "name": "conditions",
            "placeholder": "Add Condition",
            "type": "filter",
            "default": {},
            "typeOptions": {
              "multipleValues": false,
              "filter": {
                "caseSensitive": "={{!$parameter.options.ignoreCase}}",
                "typeValidation": "={{ ($nodeVersion < 3.1 ? $parameter.options.looseTypeValidation :  $parameter.looseTypeValidation) ? \"loose\" : \"strict\" }}",
                "version": "={{ $nodeVersion >= 3.2 ? 2 : 1 }}"
              }
            }
          },
          {
            "displayName": "Rename Output",
            "name": "renameOutput",
            "type": "boolean",
            "default": false
          },
          {
            "displayName": "Output Name",
            "name": "outputKey",
            "type": "string",
            "default": "",
            "description": "The label of output to which to send data to if rule matches",
            "displayOptions": {
              "show": {
                "renameOutput": [
                  true
                ]
              }
            }
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "rules"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "sortable": true
    }
  },
  {
    "displayName": "Convert types where required",
    "name": "looseTypeValidation",
    "type": "boolean",
    "default": false,
    "description": "If the type of an expression doesn''t match the type of the comparison, n8n will try to cast the expression to the required type. E.g. for booleans <code>\"false\"</code> or <code>0</code> will be cast to <code>false</code>",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 3.1
            }
          }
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
        "displayName": "Fallback Output",
        "name": "fallbackOutput",
        "type": "options",
        "typeOptions": {
          "loadOptionsDependsOn": [
            "rules.values",
            "/rules",
            "/rules.values"
          ],
          "loadOptionsMethod": "getFallbackOutputOptions"
        },
        "default": "none",
        "description": "If no rule matches the item will be sent to this output, by default they will be ignored"
      },
      {
        "displayName": "Ignore Case",
        "description": "Whether to ignore letter case when evaluating conditions",
        "name": "ignoreCase",
        "type": "boolean",
        "default": true
      },
      {
        "displayName": "Convert types where required",
        "description": "If the type of an expression doesn''t match the type of the comparison, n8n will try to cast the expression to the required type. E.g. for booleans <code>\"false\"</code> or <code>0</code> will be cast to <code>false</code>",
        "name": "looseTypeValidation",
        "type": "boolean",
        "default": true,
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "lt": 3.1
                }
              }
            ]
          }
        }
      },
      {
        "displayName": "Rename Fallback Output",
        "name": "renameFallbackOutput",
        "type": "string",
        "placeholder": "e.g. Fallback",
        "default": "",
        "displayOptions": {
          "show": {
            "fallbackOutput": [
              "extra"
            ]
          }
        }
      },
      {
        "displayName": "Send data to all matching outputs",
        "name": "allMatchingOutputs",
        "type": "boolean",
        "default": false,
        "description": "Whether to send data to all outputs meeting conditions (and not just the first one)"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "rules"
        ]
      }
    }
  }
]', '[]', '[]', '[
  "={{((parameters) => {\n    const mode = parameters.mode;\n    if (mode === ''expression'') {\n        return Array.from({ length: parameters.numberOutputs }, (_, i) => ({\n            type: ''main'',\n            displayName: i.toString(),\n        }));\n    }\n    else {\n        const rules = parameters.rules?.values ?? [];\n        const ruleOutputs = rules.map((rule, index) => {\n            return {\n                type: ''main'',\n                displayName: rule.outputKey || index.toString(),\n            };\n        });\n        if (parameters.options?.fallbackOutput === ''extra'') {\n            const renameFallbackOutput = parameters.options?.renameFallbackOutput;\n            ruleOutputs.push({\n                type: ''main'',\n                displayName: renameFallbackOutput || ''Fallback'',\n            });\n        }\n        return ruleOutputs;\n    }\n})($parameter)}}"
]', NULL, 1759383155);
