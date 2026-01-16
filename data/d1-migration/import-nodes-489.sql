-- Node Data Import for Cloudflare D1 (Part 489/525)
-- Generated: 2025-10-03T05:06:12.486Z
-- Nodes 489-489 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.retrieverVectorStore', '@n8n/n8n-nodes-langchain', 'Vector Store Retriever', 'Use a Vector Store as Retriever', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Limit",
    "name": "topK",
    "type": "number",
    "default": 4,
    "description": "The maximum number of results to return"
  }
]', '[]', '[]', '[
  "ai_retriever"
]', '[
  "Retriever"
]', 1759383157);
