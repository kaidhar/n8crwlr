-- Node Data Import for Cloudflare D1 (Part 519/525)
-- Generated: 2025-10-03T05:06:12.660Z
-- Nodes 519-519 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStoreSupabaseInsert', '@n8n/n8n-nodes-langchain', 'Supabase: Insert', 'Insert data into Supabase Vector Store index [https://supabase.com/docs/guides/ai/langchain]', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Please refer to the <a href=\"https://supabase.com/docs/guides/ai/langchain\" target=\"_blank\">Supabase documentation</a> for more information on how to setup your database as a Vector Store.",
    "name": "setupNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Table Name",
    "name": "tableName",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true
  },
  {
    "displayName": "Query Name",
    "name": "queryName",
    "type": "string",
    "default": "match_documents",
    "description": "Name of the query to use for matching documents",
    "required": true
  },
  {
    "displayName": "Specify the document to load in the document loader sub-node",
    "name": "notice",
    "type": "notice",
    "default": ""
  }
]', '[]', '[
  {
    "name": "supabaseApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383158);
