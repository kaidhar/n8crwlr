-- Node Data Import for Cloudflare D1 (Part 490/525)
-- Generated: 2025-10-03T05:06:12.490Z
-- Nodes 490-490 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.retrieverMultiQuery', '@n8n/n8n-nodes-langchain', 'MultiQuery Retriever', 'Automates prompt tuning, generates diverse queries and expands document pool for enhanced retrieval.', 'transform', 'programmatic', 1, 1, 'ai_retrieval', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "description": "Additional options to add",
    "options": [
      {
        "displayName": "Query Count",
        "name": "queryCount",
        "default": 3,
        "typeOptions": {
          "minValue": 1
        },
        "description": "Number of different versions of the given question to generate",
        "type": "number"
      }
    ]
  }
]', '[]', '[]', '[
  {
    "displayName": "Retriever",
    "maxConnections": 1,
    "type": "ai_retriever"
  }
]', NULL, 1759383157);
