-- Node Data Import for Cloudflare D1 (Part 343/525)
-- Generated: 2025-10-03T05:06:11.066Z
-- Nodes 343-343 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.simulate', 'n8n-nodes-base', 'Simulate', 'Simulate a node', 'organization', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Icon to Display on Canvas",
    "name": "icon",
    "type": "options",
    "default": "n8n-nodes-base.noOp",
    "description": "Select a type of node to show corresponding icon",
    "typeOptions": {
      "loadOptionsMethod": "getNodeTypes"
    }
  },
  {
    "displayName": "Subtitle",
    "name": "subtitle",
    "type": "string",
    "default": ""
  },
  {
    "displayName": "Output",
    "name": "output",
    "type": "options",
    "default": "all",
    "options": [
      {
        "name": "Returns all input items",
        "value": "all"
      },
      {
        "name": "Specify how many of input items to return",
        "value": "specify"
      },
      {
        "name": "Specify output as JSON",
        "value": "custom"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Number of Items",
    "name": "numberOfItems",
    "type": "number",
    "default": 1,
    "description": "Number input of items to return, if greater then input length all items will be returned",
    "displayOptions": {
      "show": {
        "output": [
          "specify"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "JSON",
    "name": "jsonOutput",
    "type": "json",
    "default": "[\n  {\n  \"my_field_1\": \"value\",\n  \"my_field_2\": 1\n  }\n]",
    "displayOptions": {
      "show": {
        "output": [
          "custom"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Execution Duration (MS)",
    "name": "executionDuration",
    "type": "number",
    "default": 150,
    "description": "Execution duration in milliseconds",
    "typeOptions": {
      "minValue": 0
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383155);
