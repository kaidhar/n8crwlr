-- Node Data Import for Cloudflare D1 (Part 34/525)
-- Generated: 2025-10-03T05:06:09.091Z
-- Nodes 34-34 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsTextract', 'n8n-nodes-base', 'AWS Textract', 'Sends data to Amazon Textract', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "analyzeExpense",
    "options": [
      {
        "name": "Analyze Receipt or Invoice",
        "value": "analyzeExpense"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Input Data Field Name",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "The name of the input field containing the binary file data to be uploaded. Supported file types: PNG, JPEG.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeExpense"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeExpense"
        ]
      }
    }
  }
]', '[
  {
    "operation": "analyzeExpense",
    "name": "Analyze Receipt or Invoice"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
