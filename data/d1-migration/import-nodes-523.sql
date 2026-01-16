-- Node Data Import for Cloudflare D1 (Part 523/525)
-- Generated: 2025-10-03T05:06:12.684Z
-- Nodes 523-523 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStoreZepLoad', '@n8n/n8n-nodes-langchain', 'Zep Vector Store: Load', 'Load data from Zep Vector Store index', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This Zep integration is deprecated and will be removed in a future version.",
    "name": "deprecationNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Collection Name",
    "name": "collectionName",
    "type": "string",
    "default": "",
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Embedding Dimensions",
        "name": "embeddingDimensions",
        "type": "number",
        "default": 1536,
        "description": "Whether to allow using characters from the Unicode surrogate blocks"
      },
      {
        "displayName": "Metadata Filter",
        "name": "metadata",
        "type": "fixedCollection",
        "description": "Metadata to filter the document by",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "placeholder": "Add filter field",
        "options": [
          {
            "name": "metadataValues",
            "displayName": "Fields to Set",
            "values": [
              {
                "displayName": "Name",
                "name": "name",
                "type": "string",
                "default": "",
                "required": true
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": ""
              }
            ]
          }
        ]
      }
    ]
  }
]', '[]', '[
  {
    "name": "zepApi",
    "required": true
  }
]', '[
  "ai_vectorStore"
]', '[
  "Vector Store"
]', 1759383158);
