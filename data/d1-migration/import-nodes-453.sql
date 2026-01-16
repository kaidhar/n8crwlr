-- Node Data Import for Cloudflare D1 (Part 453/525)
-- Generated: 2025-10-03T05:06:12.269Z
-- Nodes 453-453 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.embeddingsMistralCloud', '@n8n/n8n-nodes-langchain', 'Embeddings Mistral Cloud', 'Use Embeddings Mistral Cloud', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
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
    "default": "mistral-embed",
    "description": "The model which will compute the embeddings. <a href=\"https://docs.mistral.ai/platform/endpoints/\">Learn more</a>.",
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
                "type": "filter",
                "properties": {
                  "pass": "={{ $responseItem.id.includes(''embed'') }}"
                }
              },
              {
                "type": "setKeyValue",
                "properties": {
                  "name": "={{ $responseItem.id }}",
                  "value": "={{ $responseItem.id }}"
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
      }
    ]
  }
]', '[]', '[
  {
    "name": "mistralCloudApi",
    "required": true
  }
]', '[
  "ai_embedding"
]', '[
  "Embeddings"
]', 1759383156);
