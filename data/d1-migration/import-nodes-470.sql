-- Node Data Import for Cloudflare D1 (Part 470/525)
-- Generated: 2025-10-03T05:06:12.379Z
-- Nodes 470-470 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.lmOpenAi', '@n8n/n8n-nodes-langchain', 'OpenAI Model', 'For advanced usage with an AI chain', 'transform', 'programmatic', 1, 1, 'ai_service_openai', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node is using OpenAI completions which are now deprecated. Please use the OpenAI Chat Model node instead.",
    "name": "deprecated",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Model",
    "name": "model",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": "gpt-3.5-turbo-instruct"
    },
    "description": "The model which will generate the completion. <a href=\"https://beta.openai.com/docs/models/overview\">Learn more</a>.",
    "required": true
  },
  {
    "displayName": "When using non OpenAI models via Base URL override, not all models might be chat-compatible or support other features, like tools calling or JSON response format.",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "/options.baseURL": [
          {
            "_cnd": {
              "exists": true
            }
          }
        ]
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
        "displayName": "Base URL",
        "name": "baseURL",
        "default": "https://api.openai.com/v1",
        "description": "Override the default base URL for the API",
        "type": "string"
      },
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
          "maxValue": 1,
          "minValue": 0,
          "numberPrecision": 1
        },
        "description": "Controls randomness: Lowering results in less random completions. As the temperature approaches zero, the model will become deterministic and repetitive.",
        "type": "number"
      },
      {
        "displayName": "Timeout",
        "name": "timeout",
        "default": 60000,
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
    "name": "openAiApi",
    "required": true
  }
]', '[
  "ai_languageModel"
]', '[
  "Model"
]', 1759383157);
