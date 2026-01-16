-- Node Data Import for Cloudflare D1 (Part 462/525)
-- Generated: 2025-10-03T05:06:12.321Z
-- Nodes 462-462 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.lmChatGoogleVertex', '@n8n/n8n-nodes-langchain', 'Google Vertex Chat Model', 'Chat Model Google Vertex', 'transform', 'programmatic', 1, 1, NULL, 0, 0, 0, '1', NULL, '[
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
    "displayName": "Project ID",
    "name": "projectId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select or enter your Google Cloud project ID",
    "required": true
  },
  {
    "displayName": "Model Name",
    "name": "modelName",
    "type": "string",
    "default": "gemini-2.5-flash",
    "description": "The model which will generate the completion. <a href=\"https://cloud.google.com/vertex-ai/generative-ai/docs/learn/models\">Learn more</a>."
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "description": "Additional options to add",
    "options": [
      {
        "displayName": "Maximum Number of Tokens",
        "name": "maxOutputTokens",
        "default": 2048,
        "description": "The maximum number of tokens to generate in the completion",
        "type": "number"
      },
      {
        "displayName": "Sampling Temperature",
        "name": "temperature",
        "default": 0.4,
        "typeOptions": {
          "maxValue": 1,
          "minValue": 0,
          "numberPrecision": 1
        },
        "description": "Controls randomness: Lowering results in less random completions. As the temperature approaches zero, the model will become deterministic and repetitive.",
        "type": "number"
      },
      {
        "displayName": "Top K",
        "name": "topK",
        "default": 32,
        "typeOptions": {
          "maxValue": 40,
          "minValue": -1,
          "numberPrecision": 1
        },
        "description": "Used to remove \"long tail\" low probability responses. Defaults to -1, which disables it.",
        "type": "number"
      },
      {
        "displayName": "Top P",
        "name": "topP",
        "default": 1,
        "typeOptions": {
          "maxValue": 1,
          "minValue": 0,
          "numberPrecision": 1
        },
        "description": "Controls diversity via nucleus sampling: 0.5 means half of all likelihood-weighted options are considered. We generally recommend altering this or temperature but not both.",
        "type": "number"
      },
      {
        "displayName": "Safety Settings",
        "name": "safetySettings",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {
          "values": {
            "category": "HARM_CATEGORY_HARASSMENT",
            "threshold": "HARM_BLOCK_THRESHOLD_UNSPECIFIED"
          }
        },
        "placeholder": "Add Option",
        "options": [
          {
            "name": "values",
            "displayName": "Values",
            "values": [
              {
                "displayName": "Safety Category",
                "name": "category",
                "type": "options",
                "description": "The category of harmful content to block",
                "default": "HARM_CATEGORY_UNSPECIFIED",
                "options": [
                  {
                    "value": "HARM_CATEGORY_HARASSMENT",
                    "name": "HARM_CATEGORY_HARASSMENT",
                    "description": "Harassment content"
                  },
                  {
                    "value": "HARM_CATEGORY_HATE_SPEECH",
                    "name": "HARM_CATEGORY_HATE_SPEECH",
                    "description": "Hate speech and content"
                  },
                  {
                    "value": "HARM_CATEGORY_SEXUALLY_EXPLICIT",
                    "name": "HARM_CATEGORY_SEXUALLY_EXPLICIT",
                    "description": "Sexually explicit content"
                  },
                  {
                    "value": "HARM_CATEGORY_DANGEROUS_CONTENT",
                    "name": "HARM_CATEGORY_DANGEROUS_CONTENT",
                    "description": "Dangerous content"
                  }
                ]
              },
              {
                "displayName": "Safety Threshold",
                "name": "threshold",
                "type": "options",
                "description": "The threshold of harmful content to block",
                "default": "HARM_BLOCK_THRESHOLD_UNSPECIFIED",
                "options": [
                  {
                    "value": "HARM_BLOCK_THRESHOLD_UNSPECIFIED",
                    "name": "HARM_BLOCK_THRESHOLD_UNSPECIFIED",
                    "description": "Threshold is unspecified"
                  },
                  {
                    "value": "BLOCK_LOW_AND_ABOVE",
                    "name": "BLOCK_LOW_AND_ABOVE",
                    "description": "Content with NEGLIGIBLE will be allowed"
                  },
                  {
                    "value": "BLOCK_MEDIUM_AND_ABOVE",
                    "name": "BLOCK_MEDIUM_AND_ABOVE",
                    "description": "Content with NEGLIGIBLE and LOW will be allowed"
                  },
                  {
                    "value": "BLOCK_ONLY_HIGH",
                    "name": "BLOCK_ONLY_HIGH",
                    "description": "Content with NEGLIGIBLE, LOW, and MEDIUM will be allowed"
                  },
                  {
                    "value": "BLOCK_NONE",
                    "name": "BLOCK_NONE",
                    "description": "All content will be allowed"
                  }
                ]
              }
            ]
          }
        ]
      },
      {
        "displayName": "Thinking Budget",
        "name": "thinkingBudget",
        "description": "Controls reasoning tokens for thinking models. Set to 0 to disable automatic thinking. Set to -1 for dynamic thinking. Leave empty for auto mode.",
        "type": "number",
        "typeOptions": {
          "minValue": -1,
          "numberPrecision": 0
        }
      }
    ]
  }
]', '[]', '[
  {
    "name": "googleApi",
    "required": true
  }
]', '[
  "ai_languageModel"
]', '[
  "Model"
]', 1759383157);
