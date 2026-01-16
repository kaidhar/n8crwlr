-- Node Data Import for Cloudflare D1 (Part 515/525)
-- Generated: 2025-10-03T05:06:12.637Z
-- Nodes 515-515 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStorePineconeInsert', '@n8n/n8n-nodes-langchain', 'Pinecone: Insert', 'Insert data into Pinecone Vector Store index', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Pinecone Index",
    "name": "pineconeIndex",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true
  },
  {
    "displayName": "Pinecone Namespace",
    "name": "pineconeNamespace",
    "type": "string",
    "default": ""
  },
  {
    "displayName": "Specify the document to load in the document loader sub-node",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Clear Namespace",
    "name": "clearNamespace",
    "type": "boolean",
    "default": false,
    "description": "Whether to clear the namespace before inserting new data"
  }
]', '[]', '[
  {
    "name": "pineconeApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383158);
