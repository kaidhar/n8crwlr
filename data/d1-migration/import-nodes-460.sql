-- Node Data Import for Cloudflare D1 (Part 460/525)
-- Generated: 2025-10-03T05:06:12.310Z
-- Nodes 460-460 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.lmChatDeepSeek', '@n8n/n8n-nodes-langchain', 'DeepSeek Chat Model', 'For advanced usage with an AI chain', 'transform', 'programmatic', 1, 1, NULL, 0, 0, 1, '1', NULL, '[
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
    "displayName": "If using JSON response format, you must include word \"json\" in the prompt in your chain or agent. Also, make sure to select latest models released post November 2023.",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "/options.responseFormat": [
          "json_object"
        ]
      }
    }
  },
  {
    "displayName": "Model",
    "name": "model",
    "type": "options",
    "default": "deepseek-chat",
    "description": "The model which will generate the completion. <a href=\"https://api-docs.deepseek.com/quick_start/pricing\">Learn more</a>.",
    "typeOptions": {
      "loadOptions": {
        "routing": {
          "request": {
            "method": "GET",
            "url": "/models"
          },
          "output": {
            "postReceive": [
              {
                "type": "rootProperty",
                "properties": {
                  "property": "data"
                }
              },
              {
                "type": "setKeyValue",
                "properties": {
                  "name": "={{$responseItem.id}}",
                  "value": "={{$responseItem.id}}"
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
        "displayName": "Frequency Penalty",
        "name": "frequencyPenalty",
        "default": 0,
        "typeOptions": {
          "maxValue": 2,
          "minValue": -2,
          "numberPrecision": 1
        },
        "description": "Positive values penalize new tokens based on their existing frequency in the text so far, decreasing the model''s likelihood to repeat the same line verbatim",
        "type": "number"
      },
      {
        "displayName": "Maximum Number of Tokens",
        "name": "maxTokens",
        "default": -1,
        "description": "The maximum number of tokens to generate in the completion. Most models have a context length of 2048 tokens (except for the newest models, which support 32,768).",
        "type": "number",
        "typeOptions": {
          "maxValue": 32768
        }
      },
      {
        "displayName": "Response Format",
        "name": "responseFormat",
        "default": "text",
        "type": "options",
        "options": [
          {
            "name": "Text",
            "value": "text",
            "description": "Regular text response"
          },
          {
            "name": "JSON",
            "value": "json_object",
            "description": "Enables JSON mode, which should guarantee the message the model generates is valid JSON"
          }
        ]
      },
      {
        "displayName": "Presence Penalty",
        "name": "presencePenalty",
        "default": 0,
        "typeOptions": {
          "maxValue": 2,
          "minValue": -2,
          "numberPrecision": 1
        },
        "description": "Positive values penalize new tokens based on whether they appear in the text so far, increasing the model''s likelihood to talk about new topics",
        "type": "number"
      },
      {
        "displayName": "Sampling Temperature",
        "name": "temperature",
        "default": 0.7,
        "typeOptions": {
          "maxValue": 2,
          "minValue": 0,
          "numberPrecision": 1
        },
        "description": "Controls randomness: Lowering results in less random completions. As the temperature approaches zero, the model will become deterministic and repetitive.",
        "type": "number"
      },
      {
        "displayName": "Timeout",
        "name": "timeout",
        "default": 360000,
        "description": "Maximum amount of time a request is allowed to take in milliseconds",
        "type": "number"
      },
      {
        "displayName": "Max Retries",
        "name": "maxRetries",
        "default": 2,
        "description": "Maximum number of retries to attempt",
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
      }
    ]
  }
]', '[]', '[
  {
    "name": "deepSeekApi",
    "required": true
  }
]', '[
  "ai_languageModel"
]', '[
  "Model"
]', 1759383157);
