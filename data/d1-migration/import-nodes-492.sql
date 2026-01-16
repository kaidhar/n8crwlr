-- Node Data Import for Cloudflare D1 (Part 492/525)
-- Generated: 2025-10-03T05:06:12.503Z
-- Nodes 492-492 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.textSplitterCharacterTextSplitter', '@n8n/n8n-nodes-langchain', 'Character Text Splitter', 'Split text into chunks by characters', 'transform', 'programmatic', 1, 1, 'ai_text_splitter', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node must be connected to a document loader. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-connectiontype=''ai_document''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Separator",
    "name": "separator",
    "type": "string",
    "default": ""
  },
  {
    "displayName": "Chunk Size",
    "name": "chunkSize",
    "type": "number",
    "default": 1000,
    "description": "Maximum number of characters per chunk"
  },
  {
    "displayName": "Chunk Overlap",
    "name": "chunkOverlap",
    "type": "number",
    "default": 0,
    "description": "Number of characters shared between consecutive chunks to preserve context"
  }
]', '[]', '[]', '[
  "ai_textSplitter"
]', '[
  "Text Splitter"
]', 1759383157);
