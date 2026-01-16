-- Node Data Import for Cloudflare D1 (Part 456/525)
-- Generated: 2025-10-03T05:06:12.286Z
-- Nodes 456-456 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.lmChatAnthropic', '@n8n/n8n-nodes-langchain', 'Anthropic Chat Model', 'Language Model Anthropic', 'transform', 'programmatic', 1, 1, 'ai_service_anthropic', 0, 0, 1, '1.3', NULL, '[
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
    "name": "model",
    "type": "options",
    "default": "claude-2",
    "description": "The model which will generate the completion. <a href=\"https://docs.anthropic.com/claude/docs/models-overview\">Learn more</a>.",
    "options": [
      {
        "name": "Claude 3.5 Sonnet(20241022)",
        "value": "claude-3-5-sonnet-20241022"
      },
      {
        "name": "Claude 3 Opus(20240229)",
        "value": "claude-3-opus-20240229"
      },
      {
        "name": "Claude 3.5 Sonnet(20240620)",
        "value": "claude-3-5-sonnet-20240620"
      },
      {
        "name": "Claude 3 Sonnet(20240229)",
        "value": "claude-3-sonnet-20240229"
      },
      {
        "name": "Claude 3.5 Haiku(20241022)",
        "value": "claude-3-5-haiku-20241022"
      },
      {
        "name": "Claude 3 Haiku(20240307)",
        "value": "claude-3-haiku-20240307"
      },
      {
        "name": "LEGACY: Claude 2",
        "value": "claude-2"
      },
      {
        "name": "LEGACY: Claude 2.1",
        "value": "claude-2.1"
      },
      {
        "name": "LEGACY: Claude Instant 1.2",
        "value": "claude-instant-1.2"
      },
      {
        "name": "LEGACY: Claude Instant 1",
        "value": "claude-instant-1"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Model",
    "name": "model",
    "type": "options",
    "default": "claude-3-sonnet-20240229",
    "description": "The model which will generate the completion. <a href=\"https://docs.anthropic.com/claude/docs/models-overview\">Learn more</a>.",
    "options": [
      {
        "name": "Claude 3.5 Sonnet(20241022)",
        "value": "claude-3-5-sonnet-20241022"
      },
      {
        "name": "Claude 3 Opus(20240229)",
        "value": "claude-3-opus-20240229"
      },
      {
        "name": "Claude 3.5 Sonnet(20240620)",
        "value": "claude-3-5-sonnet-20240620"
      },
      {
        "name": "Claude 3 Sonnet(20240229)",
        "value": "claude-3-sonnet-20240229"
      },
      {
        "name": "Claude 3.5 Haiku(20241022)",
        "value": "claude-3-5-haiku-20241022"
      },
      {
        "name": "Claude 3 Haiku(20240307)",
        "value": "claude-3-haiku-20240307"
      },
      {
        "name": "LEGACY: Claude 2",
        "value": "claude-2"
      },
      {
        "name": "LEGACY: Claude 2.1",
        "value": "claude-2.1"
      },
      {
        "name": "LEGACY: Claude Instant 1.2",
        "value": "claude-instant-1.2"
      },
      {
        "name": "LEGACY: Claude Instant 1",
        "value": "claude-instant-1"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1.1
        ]
      }
    }
  },
  {
    "displayName": "Model",
    "name": "model",
    "type": "options",
    "default": "claude-3-5-sonnet-20240620",
    "description": "The model which will generate the completion. <a href=\"https://docs.anthropic.com/claude/docs/models-overview\">Learn more</a>.",
    "options": [
      {
        "name": "Claude 3.5 Sonnet(20241022)",
        "value": "claude-3-5-sonnet-20241022"
      },
      {
        "name": "Claude 3 Opus(20240229)",
        "value": "claude-3-opus-20240229"
      },
      {
        "name": "Claude 3.5 Sonnet(20240620)",
        "value": "claude-3-5-sonnet-20240620"
      },
      {
        "name": "Claude 3 Sonnet(20240229)",
        "value": "claude-3-sonnet-20240229"
      },
      {
        "name": "Claude 3.5 Haiku(20241022)",
        "value": "claude-3-5-haiku-20241022"
      },
      {
        "name": "Claude 3 Haiku(20240307)",
        "value": "claude-3-haiku-20240307"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "lte": 1.2
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Model",
    "name": "model",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": "claude-sonnet-4-20250514",
      "cachedResultName": "Claude 4 Sonnet"
    },
    "description": "The model. Choose from the list, or specify an ID. <a href=\"https://docs.anthropic.com/claude/docs/models-overview\">Learn more</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.3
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
        "displayName": "Maximum Number of Tokens",
        "name": "maxTokensToSample",
        "default": 4096,
        "description": "The maximum number of tokens to generate in the completion",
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
        "type": "number",
        "displayOptions": {
          "hide": {
            "thinking": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Top K",
        "name": "topK",
        "default": -1,
        "typeOptions": {
          "maxValue": 1,
          "minValue": -1,
          "numberPrecision": 1
        },
        "description": "Used to remove \"long tail\" low probability responses. Defaults to -1, which disables it.",
        "type": "number",
        "displayOptions": {
          "hide": {
            "thinking": [
              true
            ]
          }
        }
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
        "type": "number",
        "displayOptions": {
          "hide": {
            "thinking": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Enable Thinking",
        "name": "thinking",
        "type": "boolean",
        "default": false,
        "description": "Whether to enable thinking mode for the model"
      },
      {
        "displayName": "Thinking Budget (Tokens)",
        "name": "thinkingBudget",
        "type": "number",
        "default": 1024,
        "description": "The maximum number of tokens to use for thinking",
        "displayOptions": {
          "show": {
            "thinking": [
              true
            ]
          }
        }
      }
    ]
  }
]', '[]', '[
  {
    "name": "anthropicApi",
    "required": true
  }
]', '[
  "ai_languageModel"
]', '[
  "Model"
]', 1759383157);
