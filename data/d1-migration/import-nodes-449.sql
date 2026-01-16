-- Node Data Import for Cloudflare D1 (Part 449/525)
-- Generated: 2025-10-03T05:06:12.244Z
-- Nodes 449-449 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.embeddingsAzureOpenAi', '@n8n/n8n-nodes-langchain', 'Embeddings Azure OpenAI', 'Use Embeddings Azure OpenAI', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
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
    "displayName": "Model (Deployment) Name",
    "name": "model",
    "type": "string",
    "default": "",
    "description": "The name of the model(deployment) to use"
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "description": "Additional options to add",
    "options": [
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
      },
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
      }
    ]
  }
]', '[]', '[
  {
    "name": "azureOpenAiApi",
    "required": true
  }
]', '[
  "ai_embedding"
]', '[
  "Embeddings"
]', 1759383156);
