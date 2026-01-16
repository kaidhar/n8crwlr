-- Node Data Import for Cloudflare D1 (Part 455/525)
-- Generated: 2025-10-03T05:06:12.280Z
-- Nodes 455-455 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.embeddingsOllama', '@n8n/n8n-nodes-langchain', 'Embeddings Ollama', 'Use Ollama Embeddings', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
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
    "default": "llama3.2",
    "description": "The model which will generate the completion. To download models, visit <a href=\"https://ollama.ai/library\">Ollama Models Library</a>.",
    "required": true,
    "typeOptions": {
      "loadOptions": {
        "routing": {
          "request": {
            "method": "GET",
            "url": "/api/tags"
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
                "type": "setKeyValue",
                "properties": {
                  "name": "={{$responseItem.name}}",
                  "value": "={{$responseItem.name}}"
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
    "name": "ollamaApi",
    "required": true
  }
]', '[
  "ai_embedding"
]', '[
  "Embeddings"
]', 1759383157);
