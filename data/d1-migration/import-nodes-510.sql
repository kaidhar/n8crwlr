-- Node Data Import for Cloudflare D1 (Part 510/525)
-- Generated: 2025-10-03T05:06:12.607Z
-- Nodes 510-510 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStoreInMemoryLoad', '@n8n/n8n-nodes-langchain', 'In Memory Vector Store Load', 'Load embedded data from an in-memory vector store', 'transform', 'programmatic', 1, 1, 'ai_memory', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Memory Key",
    "name": "memoryKey",
    "type": "string",
    "default": "vector_store_key",
    "description": "The key to use to store the vector memory in the workflow data. The key will be prefixed with the workflow ID to avoid collisions."
  }
]', '[]', '[]', '[
  "ai_vectorStore"
]', '[
  "Vector Store"
]', 1759383158);
