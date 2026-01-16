-- Node Data Import for Cloudflare D1 (Part 487/525)
-- Generated: 2025-10-03T05:06:12.473Z
-- Nodes 487-487 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.rerankerCohere', '@n8n/n8n-nodes-langchain', 'Reranker Cohere', 'Use Cohere Reranker to reorder documents after retrieval from a vector store by relevance to the given query.', 'transform', 'programmatic', 1, 1, 'ai_service_cohere', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Model",
    "name": "modelName",
    "type": "options",
    "default": "rerank-v3.5",
    "description": "The model that should be used to rerank the documents. <a href=\"https://docs.cohere.com/docs/models\">Learn more</a>.",
    "options": [
      {
        "name": "rerank-v3.5",
        "value": "rerank-v3.5"
      },
      {
        "name": "rerank-english-v3.0",
        "value": "rerank-english-v3.0"
      },
      {
        "name": "rerank-multilingual-v3.0",
        "value": "rerank-multilingual-v3.0"
      }
    ]
  },
  {
    "displayName": "Top N",
    "name": "topN",
    "type": "number",
    "default": 3,
    "description": "The maximum number of documents to return after reranking"
  }
]', '[]', '[
  {
    "name": "cohereApi",
    "required": true
  }
]', '[
  "ai_reranker"
]', '[
  "Reranker"
]', 1759383157);
