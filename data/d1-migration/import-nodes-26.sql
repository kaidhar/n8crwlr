-- Node Data Import for Cloudflare D1 (Part 26/525)
-- Generated: 2025-10-03T05:06:09.052Z
-- Nodes 26-26 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsComprehend', 'n8n-nodes-base', 'AWS Comprehend', 'Sends data to Amazon Comprehend', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "text",
    "description": "The resource to perform",
    "options": [
      {
        "name": "Text",
        "value": "text"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "detectDominantLanguage",
    "options": [
      {
        "name": "Detect Dominant Language",
        "value": "detectDominantLanguage",
        "description": "Identify the dominant language",
        "action": "Identify the dominant language"
      },
      {
        "name": "Detect Entities",
        "value": "detectEntities",
        "description": "Inspects text for named entities, and returns information about them",
        "action": "Inspect text for named entities, and returns information about them"
      },
      {
        "name": "Detect Sentiment",
        "value": "detectSentiment",
        "description": "Analyse the sentiment of the text",
        "action": "Analyze the sentiment of the text"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Language Code",
    "name": "languageCode",
    "type": "options",
    "default": "en",
    "description": "The language code for text",
    "options": [
      {
        "name": "Arabic",
        "value": "ar"
      },
      {
        "name": "Chinese",
        "value": "zh"
      },
      {
        "name": "Chinese (T)",
        "value": "zh-TW"
      },
      {
        "name": "English",
        "value": "en"
      },
      {
        "name": "French",
        "value": "fr"
      },
      {
        "name": "German",
        "value": "de"
      },
      {
        "name": "Hindi",
        "value": "hi"
      },
      {
        "name": "Italian",
        "value": "it"
      },
      {
        "name": "Japanese",
        "value": "ja"
      },
      {
        "name": "Korean",
        "value": "ko"
      },
      {
        "name": "Portuguese",
        "value": "pt"
      },
      {
        "name": "Spanish",
        "value": "es"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "text"
        ],
        "operation": [
          "detectSentiment",
          "detectEntities"
        ]
      }
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The text to send",
    "displayOptions": {
      "show": {
        "resource": [
          "text"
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
        "resource": [
          "text"
        ],
        "operation": [
          "detectDominantLanguage"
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
        "displayName": "Endpoint Arn",
        "name": "endpointArn",
        "type": "string",
        "default": "",
        "description": "The Amazon Resource Name of an endpoint that is associated with a custom entity recognition model"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "text"
        ],
        "operation": [
          "detectEntities"
        ]
      }
    }
  }
]', '[
  {
    "operation": "detectDominantLanguage",
    "name": "Detect Dominant Language",
    "description": "Identify the dominant language"
  },
  {
    "operation": "detectEntities",
    "name": "Detect Entities",
    "description": "Inspects text for named entities, and returns information about them"
  },
  {
    "operation": "detectSentiment",
    "name": "Detect Sentiment",
    "description": "Analyse the sentiment of the text"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
