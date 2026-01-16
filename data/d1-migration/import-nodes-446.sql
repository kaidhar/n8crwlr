-- Node Data Import for Cloudflare D1 (Part 446/525)
-- Generated: 2025-10-03T05:06:12.214Z
-- Nodes 446-446 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.documentJsonInputLoader', '@n8n/n8n-nodes-langchain', 'JSON Input Loader', 'Use JSON data from a previous step in the workflow', 'transform', 'programmatic', 1, 1, 'ai_document_loader', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node must be connected to a vector store. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-connectiontype=''ai_vectorStore''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Pointers",
    "name": "pointers",
    "type": "string",
    "default": "",
    "description": "Pointers to extract from JSON, e.g. \"/text\" or \"/text, /meta/title\""
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Metadata",
        "name": "metadata",
        "type": "fixedCollection",
        "description": "Metadata to add to each document. Could be used for filtering during retrieval",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "placeholder": "Add property",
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
]', '[]', '[]', '[
  "ai_document"
]', '[
  "Document"
]', 1759383156);
