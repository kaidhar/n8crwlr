-- Node Data Import for Cloudflare D1 (Part 509/525)
-- Generated: 2025-10-03T05:06:12.603Z
-- Nodes 509-509 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStoreInMemoryInsert', '@n8n/n8n-nodes-langchain', 'In Memory Vector Store Insert', 'Insert data into an in-memory vector store', 'transform', 'programmatic', 1, 1, 'ai_memory', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "The embbded data are stored in the server memory, so they will be lost when the server is restarted. Additionally, if the amount of data is too large, it may cause the server to crash due to insufficient memory.",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Clear Store",
    "name": "clearStore",
    "type": "boolean",
    "default": false,
    "description": "Whether to clear the store before inserting new data"
  },
  {
    "displayName": "Memory Key",
    "name": "memoryKey",
    "type": "string",
    "default": "vector_store_key",
    "description": "The key to use to store the vector memory in the workflow data. The key will be prefixed with the workflow ID to avoid collisions."
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383158);
