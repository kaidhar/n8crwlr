-- Node Data Import for Cloudflare D1 (Part 450/525)
-- Generated: 2025-10-03T05:06:12.250Z
-- Nodes 450-450 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.embeddingsGoogleGemini', '@n8n/n8n-nodes-langchain', 'Embeddings Google Gemini', 'Use Google Gemini Embeddings', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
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
    "displayName": "Each model is using different dimensional density for embeddings. Please make sure to use the same dimensionality for your vector store. The default model is using 768-dimensional embeddings.",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Model",
    "name": "modelName",
    "type": "options",
    "default": "models/text-embedding-004",
    "description": "The model which will generate the embeddings. <a href=\"https://developers.generativeai.google/api/rest/generativelanguage/models/list\">Learn more</a>.",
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
                  "pass": "={{ $responseItem.name.includes(''embedding'') }}"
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
  }
]', '[]', '[
  {
    "name": "googlePalmApi",
    "required": true
  }
]', '[
  "ai_embedding"
]', '[
  "Embeddings"
]', 1759383156);
