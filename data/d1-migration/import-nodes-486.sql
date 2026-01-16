-- Node Data Import for Cloudflare D1 (Part 486/525)
-- Generated: 2025-10-03T05:06:12.467Z
-- Nodes 486-486 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.outputParserStructured', '@n8n/n8n-nodes-langchain', 'Structured Output Parser', 'Return data in a defined JSON format', 'transform', 'programmatic', 1, 1, 'ai_output_parser', 0, 0, 1, '1.3', NULL, '[
  {
    "displayName": "This node must be connected to an AI chain. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Schema Type",
    "name": "schemaType",
    "type": "options",
    "default": "fromJson",
    "description": "How to specify the schema for the function",
    "options": [
      {
        "name": "Generate From JSON Example",
        "value": "fromJson",
        "description": "Generate a schema from an example JSON object"
      },
      {
        "name": "Define using JSON Schema",
        "value": "manual",
        "description": "Define the JSON schema manually"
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
    },
    "noDataExpression": true
  },
  {
    "displayName": "JSON Example",
    "name": "jsonSchemaExample",
    "type": "json",
    "default": "{\n\t\"state\": \"California\",\n\t\"cities\": [\"Los Angeles\", \"San Francisco\", \"San Diego\"]\n}",
    "description": "Example JSON object to use to generate the schema",
    "displayOptions": {
      "show": {
        "schemaType": [
          "fromJson"
        ]
      }
    },
    "typeOptions": {
      "rows": 10
    },
    "noDataExpression": true
  },
  {
    "displayName": "All properties will be required. To make them optional, use the ''JSON Schema'' schema type instead",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.3
            }
          }
        ],
        "schemaType": [
          "fromJson"
        ]
      }
    }
  },
  {
    "displayName": "Input Schema",
    "name": "inputSchema",
    "type": "json",
    "default": "{\n\t\"type\": \"object\",\n\t\"properties\": {\n\t\t\"state\": {\n\t\t\t\"type\": \"string\"\n\t\t},\n\t\t\"cities\": {\n\t\t\t\"type\": \"array\",\n\t\t\t\"items\": {\n\t\t\t\t\"type\": \"string\"\n\t\t\t}\n\t\t}\n\t}\n}",
    "description": "Schema to use for the function",
    "displayOptions": {
      "show": {
        "schemaType": [
          "manual"
        ]
      }
    },
    "typeOptions": {
      "rows": 10
    },
    "noDataExpression": false
  },
  {
    "displayName": "JSON Schema",
    "name": "jsonSchema",
    "type": "json",
    "default": "{\n  \"type\": \"object\",\n  \"properties\": {\n    \"state\": {\n      \"type\": \"string\"\n    },\n    \"cities\": {\n      \"type\": \"array\",\n      \"items\": {\n        \"type\": \"string\"\n      }\n    }\n  }\n}",
    "description": "JSON Schema to structure and validate the output against",
    "required": true,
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
    },
    "typeOptions": {
      "rows": 10
    }
  },
  {
    "displayName": "Auto-Fix Format",
    "name": "autoFix",
    "type": "boolean",
    "default": false,
    "description": "Whether to automatically fix the output when it is not in the correct format. Will cause another LLM call."
  },
  {
    "displayName": "Customize Retry Prompt",
    "name": "customizeRetryPrompt",
    "type": "boolean",
    "default": false,
    "description": "Whether to customize the prompt used for retrying the output parsing. If disabled, a default prompt will be used.",
    "displayOptions": {
      "show": {
        "autoFix": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Custom Prompt",
    "name": "prompt",
    "type": "string",
    "default": "Instructions:\n--------------\n{instructions}\n--------------\nCompletion:\n--------------\n{completion}\n--------------\n\nAbove, the Completion did not satisfy the constraints given in the Instructions.\nError:\n--------------\n{error}\n--------------\n\nPlease try again. Please only respond with an answer that satisfies the constraints laid out in the Instructions:",
    "description": "Prompt template used for fixing the output. Uses placeholders: \"{instructions}\" for parsing rules, \"{completion}\" for the failed attempt, and \"{error}\" for the validation error message.",
    "displayOptions": {
      "show": {
        "autoFix": [
          true
        ],
        "customizeRetryPrompt": [
          true
        ]
      }
    },
    "typeOptions": {
      "rows": 10
    }
  }
]', '[]', '[]', '[
  "ai_outputParser"
]', '[
  "Output Parser"
]', 1759383157);
