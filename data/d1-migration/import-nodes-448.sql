-- Node Data Import for Cloudflare D1 (Part 448/525)
-- Generated: 2025-10-03T05:06:12.237Z
-- Nodes 448-448 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.embeddingsAwsBedrock', '@n8n/n8n-nodes-langchain', 'Embeddings AWS Bedrock', 'Use Embeddings AWS Bedrock', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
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
    "default": "",
    "description": "The model which will generate the completion. <a href=\"https://docs.aws.amazon.com/bedrock/latest/userguide/foundation-models.html\">Learn more</a>.",
    "typeOptions": {
      "loadOptions": {
        "routing": {
          "request": {
            "method": "GET",
            "url": "/foundation-models?byInferenceType=ON_DEMAND&byOutputModality=EMBEDDING"
          },
          "output": {
            "postReceive": [
              {
                "type": "rootProperty",
                "properties": {
                  "property": "modelSummaries"
                }
              },
              {
                "type": "setKeyValue",
                "properties": {
                  "name": "={{$responseItem.modelName}}",
                  "description": "={{$responseItem.modelArn}}",
                  "value": "={{$responseItem.modelId}}"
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
  }
]', '[]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "ai_embedding"
]', '[
  "Embeddings"
]', 1759383156);
