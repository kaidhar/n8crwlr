-- Node Data Import for Cloudflare D1 (Part 512/525)
-- Generated: 2025-10-03T05:06:12.618Z
-- Nodes 512-512 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStoreMongoDBAtlas', '@n8n/n8n-nodes-langchain', 'MongoDB Atlas Vector Store', 'Work with your data in MongoDB Atlas Vector Store', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 1, '1.3', NULL, '[
  {
    "displayName": "Tip: Get a feel for vector stores in n8n with our",
    "name": "ragStarterCallout",
    "type": "callout",
    "default": "",
    "typeOptions": {
      "calloutAction": {
        "label": "RAG starter template",
        "type": "openSampleWorkflowTemplate",
        "templateId": "rag-starter-template"
      }
    }
  },
  {
    "displayName": "Operation Mode",
    "name": "mode",
    "type": "options",
    "default": "retrieve",
    "options": [
      {
        "name": "Get Many",
        "value": "load",
        "description": "Get many ranked documents from vector store for query",
        "action": "Get ranked documents from vector store"
      },
      {
        "name": "Insert Documents",
        "value": "insert",
        "description": "Insert documents into vector store",
        "action": "Add documents to vector store"
      },
      {
        "name": "Retrieve Documents (As Vector Store for Chain/Tool)",
        "value": "retrieve",
        "description": "Retrieve documents from vector store to be used as vector store with AI nodes",
        "action": "Retrieve documents for Chain/Tool as Vector Store",
        "outputConnectionType": "ai_vectorStore"
      },
      {
        "name": "Retrieve Documents (As Tool for AI Agent)",
        "value": "retrieve-as-tool",
        "description": "Retrieve documents from vector store to be used as tool with AI nodes",
        "action": "Retrieve documents for AI Agent as Tool",
        "outputConnectionType": "ai_tool"
      },
      {
        "name": "Update Documents",
        "value": "update",
        "description": "Update documents in vector store by ID",
        "action": "Update vector store documents"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "This node must be connected to a vector store retriever. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-connectiontype=''ai_retriever''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "mode": [
          "retrieve"
        ]
      }
    },
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Name",
    "name": "toolName",
    "type": "string",
    "default": "",
    "description": "Name of the vector store",
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "lte": 1.2
            }
          }
        ],
        "mode": [
          "retrieve-as-tool"
        ]
      }
    }
  },
  {
    "displayName": "Description",
    "name": "toolDescription",
    "type": "string",
    "default": "",
    "description": "Explain to the LLM what this tool does, a good, specific description would allow LLMs to produce expected results much more often",
    "required": true,
    "displayOptions": {
      "show": {
        "mode": [
          "retrieve-as-tool"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "MongoDB Collection",
    "name": "mongoCollection",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true
  },
  {
    "displayName": "Embedding",
    "name": "embedding",
    "type": "string",
    "default": "embedding",
    "description": "The field with the embedding array",
    "required": true
  },
  {
    "displayName": "Metadata Field",
    "name": "metadata_field",
    "type": "string",
    "default": "text",
    "description": "The text field of the raw data",
    "required": true
  },
  {
    "displayName": "Vector Index Name",
    "name": "vectorIndexName",
    "type": "string",
    "default": "",
    "description": "The name of the vector index",
    "required": true
  },
  {
    "displayName": "Embedding Batch Size",
    "name": "embeddingBatchSize",
    "type": "number",
    "default": 200,
    "description": "Number of documents to embed in a single batch",
    "displayOptions": {
      "show": {
        "mode": [
          "insert"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Clear Namespace",
        "name": "clearNamespace",
        "type": "boolean",
        "default": false,
        "description": "Whether to clear documents in the namespace before inserting new data"
      },
      {
        "displayName": "Namespace",
        "name": "namespace",
        "type": "string",
        "description": "Logical partition for documents. Uses metadata.namespace field for filtering.",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "insert"
        ]
      }
    }
  },
  {
    "displayName": "Prompt",
    "name": "prompt",
    "type": "string",
    "default": "",
    "description": "Search prompt to retrieve matching documents from the vector store using similarity-based ranking",
    "required": true,
    "displayOptions": {
      "show": {
        "mode": [
          "load"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "topK",
    "type": "number",
    "default": 4,
    "description": "Number of top results to fetch from vector store",
    "displayOptions": {
      "show": {
        "mode": [
          "load",
          "retrieve-as-tool"
        ]
      }
    }
  },
  {
    "displayName": "Include Metadata",
    "name": "includeDocumentMetadata",
    "type": "boolean",
    "default": true,
    "description": "Whether or not to include document metadata",
    "displayOptions": {
      "show": {
        "mode": [
          "load",
          "retrieve-as-tool"
        ]
      }
    }
  },
  {
    "displayName": "Rerank Results",
    "name": "useReranker",
    "type": "boolean",
    "default": false,
    "description": "Whether or not to rerank results",
    "displayOptions": {
      "show": {
        "mode": [
          "load",
          "retrieve",
          "retrieve-as-tool"
        ]
      }
    }
  },
  {
    "displayName": "ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "ID of an embedding entry",
    "required": true,
    "displayOptions": {
      "show": {
        "mode": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Namespace",
        "name": "namespace",
        "type": "string",
        "description": "Logical partition for documents. Uses metadata.namespace field for filtering.",
        "default": ""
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
      },
      {
        "displayName": "Pre Filter",
        "name": "preFilter",
        "type": "json",
        "typeOptions": {
          "alwaysOpenEditWindow": true
        },
        "default": "",
        "placeholder": "{ \"key\": \"value\" }",
        "hint": "This is a filter applied in the $vectorSearch stage <a href=\"https://www.mongodb.com/docs/atlas/atlas-vector-search/vector-search-stage/#atlas-vector-search-pre-filter\">here</a>",
        "required": true,
        "description": "MongoDB Atlas Vector Search pre-filter"
      },
      {
        "displayName": "Post Filter Pipeline",
        "name": "postFilterPipeline",
        "type": "json",
        "typeOptions": {
          "alwaysOpenEditWindow": true
        },
        "default": "",
        "placeholder": "[{ \"$match\": { \"$gt\": \"1950-01-01\" }, ... }]",
        "hint": "Learn more about aggregation pipeline <a href=\"https://docs.mongodb.com/manual/core/aggregation-pipeline/\">here</a>",
        "required": true,
        "description": "MongoDB aggregation pipeline in JSON format"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "load",
          "retrieve-as-tool"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Namespace",
        "name": "namespace",
        "type": "string",
        "description": "Logical partition for documents. Uses metadata.namespace field for filtering.",
        "default": ""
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
      },
      {
        "displayName": "Pre Filter",
        "name": "preFilter",
        "type": "json",
        "typeOptions": {
          "alwaysOpenEditWindow": true
        },
        "default": "",
        "placeholder": "{ \"key\": \"value\" }",
        "hint": "This is a filter applied in the $vectorSearch stage <a href=\"https://www.mongodb.com/docs/atlas/atlas-vector-search/vector-search-stage/#atlas-vector-search-pre-filter\">here</a>",
        "required": true,
        "description": "MongoDB Atlas Vector Search pre-filter"
      },
      {
        "displayName": "Post Filter Pipeline",
        "name": "postFilterPipeline",
        "type": "json",
        "typeOptions": {
          "alwaysOpenEditWindow": true
        },
        "default": "",
        "placeholder": "[{ \"$match\": { \"$gt\": \"1950-01-01\" }, ... }]",
        "hint": "Learn more about aggregation pipeline <a href=\"https://docs.mongodb.com/manual/core/aggregation-pipeline/\">here</a>",
        "required": true,
        "description": "MongoDB aggregation pipeline in JSON format"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "retrieve"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "mongoDb",
    "required": true
  }
]', '[
  "={{\n\t\t\t((parameters) => {\n\t\t\t\tconst mode = parameters?.mode ?? ''retrieve'';\n\n\t\t\t\tif (mode === ''retrieve-as-tool'') {\n\t\t\t\t\treturn [{ displayName: \"Tool\", type: \"ai_tool\"}]\n\t\t\t\t}\n\n\t\t\t\tif (mode === ''retrieve'') {\n\t\t\t\t\treturn [{ displayName: \"Vector Store\", type: \"ai_vectorStore\"}]\n\t\t\t\t}\n\t\t\t\treturn [{ displayName: \"\", type: \"main\"}]\n\t\t\t})($parameter)\n\t\t}}"
]', NULL, 1759383158);
