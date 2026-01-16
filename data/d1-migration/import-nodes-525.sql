-- Node Data Import for Cloudflare D1 (Part 525/525)
-- Generated: 2025-10-03T05:06:12.691Z
-- Nodes 525-525 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.modelSelector', '@n8n/n8n-nodes-langchain', 'Model Selector', 'Use this node to select one of the connected models to this node based on workflow data', 'transform', 'programmatic', 1, 1, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Number of Inputs",
    "name": "numberInputs",
    "type": "options",
    "default": 2,
    "description": "The number of data inputs you want to merge. The node waits for all connected inputs to be executed.",
    "options": [
      {
        "name": "2",
        "value": 2
      },
      {
        "name": "3",
        "value": 3
      },
      {
        "name": "4",
        "value": 4
      },
      {
        "name": "5",
        "value": 5
      },
      {
        "name": "6",
        "value": 6
      },
      {
        "name": "7",
        "value": 7
      },
      {
        "name": "8",
        "value": 8
      },
      {
        "name": "9",
        "value": 9
      },
      {
        "name": "10",
        "value": 10
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Rules",
    "name": "rules",
    "type": "fixedCollection",
    "default": {},
    "description": "Rules to map workflow data to specific models",
    "options": [
      {
        "displayName": "Rule",
        "name": "rule",
        "values": [
          {
            "displayName": "Model",
            "name": "modelIndex",
            "type": "options",
            "description": "Choose model input from the list",
            "default": 1,
            "required": true,
            "placeholder": "Choose model input from the list",
            "typeOptions": {
              "loadOptionsMethod": "getModels"
            }
          },
          {
            "displayName": "Conditions",
            "name": "conditions",
            "placeholder": "Add Condition",
            "type": "filter",
            "default": {},
            "typeOptions": {
              "filter": {
                "caseSensitive": true,
                "typeValidation": "strict",
                "version": 2
              }
            },
            "description": "Conditions that must be met to select this model"
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true,
      "sortable": true
    }
  }
]', '[]', '[]', '[
  "ai_languageModel"
]', NULL, 1759383158);
