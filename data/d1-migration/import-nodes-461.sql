-- Node Data Import for Cloudflare D1 (Part 461/525)
-- Generated: 2025-10-03T05:06:12.318Z
-- Nodes 461-461 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.lmChatGoogleGemini', '@n8n/n8n-nodes-langchain', 'Google Gemini Chat Model', 'Chat Model Google Gemini', 'transform', 'programmatic', 1, 1, NULL, 0, 0, 0, '1', NULL, '[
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
    "displayName": "Model",
    "name": "modelName",
    "type": "options",
    "default": "models/gemini-2.5-flash",
    "description": "The model which will generate the completion. <a href=\"https://developers.generativeai.google/api/rest/generativelanguage/models/list\">Learn more</a>.",
    "typeOptions": {
      "loadOptions": {
        "routing": {
          "request": {
            "method": "GET",
            "url": "/v1beta/models"
          },
          "output": {
            "postReceive": [
              {
                "type": "rootProperty",
                "properties": {
                  "property": "models"
                }
              },
              {
                "type": "filter",
                "properties": {
                  "pass": "={{ !$responseItem.name.includes(''embedding'') }}"
                }
              },
              {
                "type": "setKeyValue",
                "properties": {
                  "name": "={{$responseItem.name}}",
                  "value": "={{$responseItem.name}}",
                  "description": "={{$responseItem.description}}"
                }
              },
              {
                "type": "sort",
                "properties": {
                  "key": "name"
                }
              }
            ]
          }
        }
      }
    }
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
      }
    ]
  }
]', '[]', '[
  {
    "name": "googlePalmApi",
    "required": true
  }
]', '[
  "ai_languageModel"
]', '[
  "Model"
]', 1759383157);
