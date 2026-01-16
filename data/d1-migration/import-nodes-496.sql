-- Node Data Import for Cloudflare D1 (Part 496/525)
-- Generated: 2025-10-03T05:06:12.527Z
-- Nodes 496-496 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolCode', '@n8n/n8n-nodes-langchain', 'Code Tool', 'Write a tool in JS or Python', 'transform', 'programmatic', 1, 1, 'ai_tool', 0, 0, 1, '1.3', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "See an example of a conversational agent with custom tool written in JavaScript <a href=\"/templates/1963\" target=\"_blank\">here</a>.",
    "name": "noticeTemplateExample",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The name of the function to be called, could contain letters, numbers, and underscores only",
    "displayOptions": {
      "show": {
        "@version": [
          1.1
        ]
      }
    }
  },
  {
    "displayName": "Description",
    "name": "description",
    "type": "string",
    "default": "",
    "typeOptions": {
      "rows": 3
    }
  },
  {
    "displayName": "Language",
    "name": "language",
    "type": "options",
    "default": "javaScript",
    "options": [
      {
        "name": "JavaScript",
        "value": "javaScript"
      },
      {
        "name": "Python (Beta)",
        "value": "python"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "JavaScript",
    "name": "jsCode",
    "type": "string",
    "default": "// Example: convert the incoming query to uppercase and return it\nreturn query.toUpperCase()",
    "description": "E.g. Converts any text to uppercase",
    "displayOptions": {
      "show": {
        "language": [
          "javaScript"
        ]
      }
    },
    "typeOptions": {
      "editor": "jsEditor"
    },
    "noDataExpression": true
  },
  {
    "displayName": "Python",
    "name": "pythonCode",
    "type": "string",
    "default": "# Example: convert the incoming query to uppercase and return it\nreturn query.upper()",
    "description": "E.g. Converts any text to uppercase",
    "displayOptions": {
      "show": {
        "language": [
          "python"
        ]
      }
    },
    "typeOptions": {
      "editor": "codeNodeEditor",
      "editorLanguage": "python"
    },
    "noDataExpression": true
  },
  {
    "displayName": "Specify Input Schema",
    "name": "specifyInputSchema",
    "type": "boolean",
    "default": false,
    "description": "Whether to specify the schema for the function. This would require the LLM to provide the input in the correct format and would validate it against the schema.",
    "noDataExpression": true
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
        "specifyInputSchema": [
          true
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "JSON Example",
    "name": "jsonSchemaExample",
    "type": "json",
    "default": "{\n\t\"some_input\": \"some_value\"\n}",
    "description": "Example JSON object to use to generate the schema",
    "displayOptions": {
      "show": {
        "specifyInputSchema": [
          true
        ],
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
        "specifyInputSchema": [
          true
        ],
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
    "default": "{\n\"type\": \"object\",\n\"properties\": {\n\t\"some_input\": {\n\t\t\"type\": \"string\",\n\t\t\"description\": \"Some input to the function\"\n\t\t}\n\t}\n}",
    "description": "Schema to use for the function",
    "displayOptions": {
      "show": {
        "specifyInputSchema": [
          true
        ],
        "schemaType": [
          "manual"
        ]
      }
    },
    "typeOptions": {
      "rows": 10
    },
    "noDataExpression": false
  }
]', '[]', '[]', '[
  "ai_tool"
]', '[
  "Tool"
]', 1759383157);
