-- Node Data Import for Cloudflare D1 (Part 488/525)
-- Generated: 2025-10-03T05:06:12.481Z
-- Nodes 488-488 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.retrieverContextualCompression', '@n8n/n8n-nodes-langchain', 'Contextual Compression Retriever', 'Enhances document similarity search by contextual compression.', 'transform', 'programmatic', 1, 1, 'ai_retrieval', 0, 0, 0, '1', NULL, '[]', '[]', '[]', '[
  {
    "displayName": "Retriever",
    "maxConnections": 1,
    "type": "ai_retriever"
  }
]', NULL, 1759383157);
