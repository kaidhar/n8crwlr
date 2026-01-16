-- Node Data Import for Cloudflare D1 (Part 516/525)
-- Generated: 2025-10-03T05:06:12.642Z
-- Nodes 516-516 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStorePineconeLoad', '@n8n/n8n-nodes-langchain', 'Pinecone: Load', 'Load data from Pinecone Vector Store index', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 0, '1', NULL, '[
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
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
    "name": "pineconeApi",
    "required": true
  }
]', '[
  "ai_vectorStore"
]', '[
  "Vector Store"
]', 1759383158);
