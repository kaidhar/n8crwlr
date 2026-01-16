-- Node Data Import for Cloudflare D1 (Part 260/525)
-- Generated: 2025-10-03T05:06:10.466Z
-- Nodes 260-260 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.n8nTrainingCustomerDatastore', 'n8n-nodes-base', 'Customer Datastore (n8n training)', 'Dummy node used for n8n training', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getOnePerson",
    "options": [
      {
        "name": "Get One Person",
        "value": "getOnePerson"
      },
      {
        "name": "Get All People",
        "value": "getAllPeople"
      }
    ],
    "noDataExpression": true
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
          "getAllPeople"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 5,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "getAllPeople"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 10
    }
  }
]', '[
  {
    "operation": "getOnePerson",
    "name": "Get One Person"
  },
  {
    "operation": "getAllPeople",
    "name": "Get All People"
  }
]', '[]', '[
  "main"
]', NULL, 1759383153);
