-- Node Data Import for Cloudflare D1 (Part 482/525)
-- Generated: 2025-10-03T05:06:12.447Z
-- Nodes 482-482 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.memoryChatRetriever', '@n8n/n8n-nodes-langchain', 'Chat Messages Retriever', 'Retrieve chat messages from memory and use them in the workflow', 'transform', 'programmatic', 1, 1, 'ai_memory', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node is deprecated. Use ''Chat Memory Manager'' node instead.",
    "name": "deprecatedNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Simplify Output",
    "name": "simplifyOutput",
    "type": "boolean",
    "default": true,
    "description": "Whether to simplify the output to only include the sender and the text"
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383157);
