-- Node Data Import for Cloudflare D1 (Part 21/525)
-- Generated: 2025-10-03T05:06:09.026Z
-- Nodes 21-21 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsLambda', 'n8n-nodes-base', 'AWS Lambda', 'Invoke functions on AWS Lambda', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "invoke",
    "options": [
      {
        "name": "Invoke",
        "value": "invoke",
        "description": "Invoke a function",
        "action": "Invoke a function"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Function Name or ID",
    "name": "function",
    "type": "options",
    "default": "",
    "description": "The function you want to invoke. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "invoke"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getFunctions"
    }
  },
  {
    "displayName": "Qualifier",
    "name": "qualifier",
    "type": "string",
    "default": "$LATEST",
    "description": "Specify a version or alias to invoke a published version of the function",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "invoke"
        ]
      }
    }
  },
  {
    "displayName": "Invocation Type",
    "name": "invocationType",
    "type": "options",
    "default": "RequestResponse",
    "description": "Specify if the workflow should wait for the function to return the results",
    "options": [
      {
        "name": "Wait for Results",
        "value": "RequestResponse",
        "description": "Invoke the function synchronously and wait for the response"
      },
      {
        "name": "Continue Workflow",
        "value": "Event",
        "description": "Invoke the function and immediately continue the workflow"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "invoke"
        ]
      }
    }
  },
  {
    "displayName": "JSON Input",
    "name": "payload",
    "type": "string",
    "default": "",
    "description": "The JSON that you want to provide to your Lambda function as input",
    "displayOptions": {
      "show": {
        "operation": [
          "invoke"
        ]
      }
    }
  }
]', '[
  {
    "operation": "invoke",
    "name": "Invoke",
    "description": "Invoke a function"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
