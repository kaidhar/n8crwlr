-- Node Data Import for Cloudflare D1 (Part 451/525)
-- Generated: 2025-10-03T05:06:12.254Z
-- Nodes 451-451 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.embeddingsGoogleVertex', '@n8n/n8n-nodes-langchain', 'Embeddings Google Vertex', 'Use Google Vertex Embeddings', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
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
    "displayName": "Each model is using different dimensional density for embeddings. Please make sure to use the same dimensionality for your vector store. The default model is using 768-dimensional embeddings. You can find available models <a href=\"https://cloud.google.com/vertex-ai/generative-ai/docs/model-reference/text-embeddings-api\">here</a>.",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Project ID",
    "name": "projectId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select or enter your Google Cloud project ID",
    "required": true
  },
  {
    "displayName": "Model Name",
    "name": "modelName",
    "type": "string",
    "default": "text-embedding-005",
    "description": "The model which will generate the embeddings. <a href=\"https://cloud.google.com/vertex-ai/generative-ai/docs/model-reference/text-embeddings-api\">Learn more</a>."
  }
]', '[]', '[
  {
    "name": "googleApi",
    "required": true
  }
]', '[
  "ai_embedding"
]', '[
  "Embeddings"
]', 1759383156);
