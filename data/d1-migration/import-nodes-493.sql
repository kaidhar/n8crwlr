-- Node Data Import for Cloudflare D1 (Part 493/525)
-- Generated: 2025-10-03T05:06:12.508Z
-- Nodes 493-493 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.textSplitterRecursiveCharacterTextSplitter', '@n8n/n8n-nodes-langchain', 'Recursive Character Text Splitter', 'Split text into chunks by characters recursively, recommended for most use cases', 'transform', 'programmatic', 1, 1, 'ai_text_splitter', 0, 0, 0, '1', NULL, '[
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
    "displayName": "Chunk Size",
    "name": "chunkSize",
    "type": "number",
    "default": 1000
  },
  {
    "displayName": "Chunk Overlap",
    "name": "chunkOverlap",
    "type": "number",
    "default": 0
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "description": "Additional options to add",
    "options": [
      {
        "displayName": "Split Code",
        "name": "splitCode",
        "default": "markdown",
        "type": "options",
        "options": [
          {
            "name": "cpp",
            "value": "cpp"
          },
          {
            "name": "go",
            "value": "go"
          },
          {
            "name": "java",
            "value": "java"
          },
          {
            "name": "js",
            "value": "js"
          },
          {
            "name": "php",
            "value": "php"
          },
          {
            "name": "proto",
            "value": "proto"
          },
          {
            "name": "python",
            "value": "python"
          },
          {
            "name": "rst",
            "value": "rst"
          },
          {
            "name": "ruby",
            "value": "ruby"
          },
          {
            "name": "rust",
            "value": "rust"
          },
          {
            "name": "scala",
            "value": "scala"
          },
          {
            "name": "swift",
            "value": "swift"
          },
          {
            "name": "markdown",
            "value": "markdown"
          },
          {
            "name": "latex",
            "value": "latex"
          },
          {
            "name": "html",
            "value": "html"
          }
        ]
      }
    ]
  }
]', '[]', '[]', '[
  "ai_textSplitter"
]', '[
  "Text Splitter"
]', 1759383157);
