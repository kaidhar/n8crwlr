-- Node Data Import for Cloudflare D1 (Part 454/525)
-- Generated: 2025-10-03T05:06:12.275Z
-- Nodes 454-454 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.embeddingsOpenAi', '@n8n/n8n-nodes-langchain', 'Embeddings OpenAI', 'Use Embeddings OpenAI', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 1, '1.2', NULL, '[
  {
    "displayName": "This node must be connected to a vector store. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-connectiontype=''ai_vectorStore''>Insert one</a>",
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
    "default": "text-embedding-ada-002",
    "description": "The model which will generate the embeddings. <a href=\"https://platform.openai.com/docs/models/overview\">Learn more</a>.",
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    },
    "typeOptions": {
      "loadOptions": {
        "routing": {
          "request": {
            "method": "GET",
            "url": "={{ $parameter.options?.baseURL?.split(\"/\").slice(-1).pop() || $credentials?.url?.split(\"/\").slice(-1).pop() || \"v1\" }}/models"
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
                "type": "filter",
                "properties": {
                  "pass": "={{\n\t\t\t\t\t\t\t\t\t($parameter.options?.baseURL && !$parameter.options?.baseURL?.startsWith(''https://api.openai.com/'')) ||\n\t\t\t\t\t\t\t\t\t($credentials?.url && !$credentials.url.startsWith(''https://api.openai.com/'')) ||\n\t\t\t\t\t\t\t\t\t$responseItem.id.includes(''embed'')\n\t\t\t\t\t\t\t\t}}"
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
    "displayName": "Model",
    "name": "model",
    "type": "options",
    "default": "text-embedding-3-small",
    "description": "The model which will generate the embeddings. <a href=\"https://platform.openai.com/docs/models/overview\">Learn more</a>.",
    "displayOptions": {
      "hide": {
        "@version": [
          1
        ]
      }
    },
    "typeOptions": {
      "loadOptions": {
        "routing": {
          "request": {
            "method": "GET",
            "url": "={{ $parameter.options?.baseURL?.split(\"/\").slice(-1).pop() || $credentials?.url?.split(\"/\").slice(-1).pop() || \"v1\" }}/models"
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
                "type": "filter",
                "properties": {
                  "pass": "={{\n\t\t\t\t\t\t\t\t\t($parameter.options?.baseURL && !$parameter.options?.baseURL?.startsWith(''https://api.openai.com/'')) ||\n\t\t\t\t\t\t\t\t\t($credentials?.url && !$credentials.url.startsWith(''https://api.openai.com/'')) ||\n\t\t\t\t\t\t\t\t\t$responseItem.id.includes(''embed'')\n\t\t\t\t\t\t\t\t}}"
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
        "displayName": "Dimensions",
        "name": "dimensions",
        "description": "The number of dimensions the resulting output embeddings should have. Only supported in text-embedding-3 and later models.",
        "type": "options",
        "options": [
          {
            "name": "256",
            "value": 256
          },
          {
            "name": "512",
            "value": 512
          },
          {
            "name": "1024",
            "value": 1024
          },
          {
            "name": "1536",
            "value": 1536
          },
          {
            "name": "3072",
            "value": 3072
          }
        ]
      },
      {
        "displayName": "Base URL",
        "name": "baseURL",
        "default": "https://api.openai.com/v1",
        "description": "Override the default base URL for the API",
        "type": "string",
        "displayOptions": {
          "hide": {
            "@version": [
              {
                "_cnd": {
                  "gte": 1.2
                }
              }
            ]
          }
        }
      },
      {
        "displayName": "Batch Size",
        "name": "batchSize",
        "default": 512,
        "typeOptions": {
          "maxValue": 2048
        },
        "description": "Maximum number of documents to send in each request",
        "type": "number"
      },
      {
        "displayName": "Strip New Lines",
        "name": "stripNewLines",
        "default": true,
        "description": "Whether to strip new lines from the input text",
        "type": "boolean"
      },
      {
        "displayName": "Timeout",
        "name": "timeout",
        "default": -1,
        "description": "Maximum amount of time a request is allowed to take in seconds. Set to -1 for no timeout.",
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
  "ai_embedding"
]', '[
  "Embeddings"
]', 1759383157);
