-- Node Data Import for Cloudflare D1 (Part 501/525)
-- Generated: 2025-10-03T05:06:12.555Z
-- Nodes 501-501 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolVectorStore', '@n8n/n8n-nodes-langchain', 'Vector Store Question Answer Tool', 'Answer questions with a vector store', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Data Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name of the data in vector store. This will be used to fill this tool description: Useful for when you need to answer questions about [name]. Whenever you need information about [data description], you should ALWAYS use this. Input should be a fully formed question.",
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Description of Data",
    "name": "description",
    "type": "string",
    "default": "",
    "description": "Describe the data in vector store. This will be used to fill this tool description: Useful for when you need to answer questions about [name]. Whenever you need information about [data description], you should ALWAYS use this. Input should be a fully formed question.",
    "typeOptions": {
      "rows": 3
    }
  },
  {
    "displayName": "Limit",
    "name": "topK",
    "type": "number",
    "default": 4,
    "description": "The maximum number of results to return"
  }
]', '[]', '[]', '[
  "ai_tool"
]', '[
  "Tool"
]', 1759383157);
