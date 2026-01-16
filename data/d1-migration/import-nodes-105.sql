-- Node Data Import for Cloudflare D1 (Part 105/525)
-- Generated: 2025-10-03T05:06:09.475Z
-- Nodes 105-105 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.executeWorkflowTrigger', 'n8n-nodes-base', 'Execute Workflow Trigger', 'Helpers for calling other n8n workflows. Used for designing modular, microservice-like workflows.', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Events",
    "name": "events",
    "type": "hidden",
    "default": "worklfow_call",
    "options": [
      {
        "name": "Workflow Call",
        "value": "worklfow_call",
        "description": "When executed by another workflow using Execute Workflow Trigger",
        "action": "When executed by Another Workflow"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "When an ‘execute workflow’ node calls this workflow, the execution starts here. Any data passed into the ''execute workflow'' node will be output by this node.",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "eq": 1
            }
          }
        ]
      }
    }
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
              "eq": 1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Input data mode",
    "name": "inputSource",
    "type": "options",
    "default": "workflowInputs",
    "options": [
      {
        "name": "Define using fields below",
        "value": "workflowInputs",
        "description": "Provide input fields via UI"
      },
      {
        "name": "Define using JSON example",
        "value": "jsonExample",
        "description": "Generate a schema from an example JSON object"
      },
      {
        "name": "Accept all data",
        "value": "passthrough",
        "description": "Use all incoming data from the parent workflow"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Provide an example object to infer fields and their types.<br>To allow any type for a given field, set the value to null.",
    "name": "jsonExample_notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ],
        "inputSource": [
          "jsonExample"
        ]
      }
    }
  },
  {
    "displayName": "JSON Example",
    "name": "jsonExample",
    "type": "json",
    "default": "{\n  \"aField\": \"a string\",\n  \"aNumber\": 123,\n  \"thisFieldAcceptsAnyType\": null,\n  \"anArray\": []\n}",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ],
        "inputSource": [
          "jsonExample"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Workflow Input Schema",
    "name": "workflowInputs",
    "type": "fixedCollection",
    "default": {},
    "description": "Define expected input fields. If no inputs are provided, all data from the calling workflow will be passed through.",
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": "",
            "placeholder": "e.g. fieldName",
            "description": "A unique name for this workflow input, used to reference it from another workflows",
            "required": true,
            "noDataExpression": true
          },
          {
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "description": "Expected data type for this input value. Determines how this field''s values are stored, validated, and displayed.",
            "options": [
              {
                "name": "Allow Any Type",
                "value": "any"
              },
              {
                "name": "String",
                "value": "string"
              },
              {
                "name": "Number",
                "value": "number"
              },
              {
                "name": "Boolean",
                "value": "boolean"
              },
              {
                "name": "Array",
                "value": "array"
              },
              {
                "name": "Object",
                "value": "object"
              }
            ],
            "required": true,
            "default": "string",
            "noDataExpression": true
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ],
        "inputSource": [
          "workflowInputs"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "sortable": true,
      "minRequiredFields": 1
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383150);
