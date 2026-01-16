-- Node Data Import for Cloudflare D1 (Part 513/525)
-- Generated: 2025-10-03T05:06:12.623Z
-- Nodes 513-513 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStorePGVector', '@n8n/n8n-nodes-langchain', 'Postgres PGVector Store', 'Work with your data in Postgresql with the PGVector extension', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 1, '1.3', NULL, '[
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
    "displayName": "Table Name",
    "name": "tableName",
    "type": "string",
    "default": "n8n_vectors",
    "description": "The table name to store the vectors in. If table does not exist, it will be created."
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
        "displayName": "Collection",
        "name": "collection",
        "type": "fixedCollection",
        "description": "Collection of vectors",
        "default": {
          "values": {
            "useCollection": false,
            "collectionName": "n8n",
            "collectionTable": "n8n_vector_collections"
          }
        },
        "typeOptions": {},
        "placeholder": "Add Collection Settings",
        "options": [
          {
            "name": "values",
            "displayName": "Collection Settings",
            "values": [
              {
                "displayName": "Use Collection",
                "name": "useCollection",
                "type": "boolean",
                "default": false
              },
              {
                "displayName": "Collection Name",
                "name": "collectionName",
                "type": "string",
                "default": "n8n",
                "required": true,
                "displayOptions": {
                  "show": {
                    "useCollection": [
                      true
                    ]
                  }
                }
              },
              {
                "displayName": "Collection Table Name",
                "name": "collectionTableName",
                "type": "string",
                "default": "n8n_vector_collections",
                "required": true,
                "displayOptions": {
                  "show": {
                    "useCollection": [
                      true
                    ]
                  }
                }
              }
            ]
          }
        ]
      },
      {
        "displayName": "Column Names",
        "name": "columnNames",
        "type": "fixedCollection",
        "description": "The names of the columns in the PGVector table",
        "default": {
          "values": {
            "idColumnName": "id",
            "vectorColumnName": "embedding",
            "contentColumnName": "text",
            "metadataColumnName": "metadata"
          }
        },
        "typeOptions": {},
        "placeholder": "Set Column Names",
        "options": [
          {
            "name": "values",
            "displayName": "Column Name Settings",
            "values": [
              {
                "displayName": "ID Column Name",
                "name": "idColumnName",
                "type": "string",
                "default": "id",
                "required": true
              },
              {
                "displayName": "Vector Column Name",
                "name": "vectorColumnName",
                "type": "string",
                "default": "embedding",
                "required": true
              },
              {
                "displayName": "Content Column Name",
                "name": "contentColumnName",
                "type": "string",
                "default": "text",
                "required": true
              },
              {
                "displayName": "Metadata Column Name",
                "name": "metadataColumnName",
                "type": "string",
                "default": "metadata",
                "required": true
              }
            ]
          }
        ]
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
        "displayName": "Distance Strategy",
        "name": "distanceStrategy",
        "type": "options",
        "default": "cosine",
        "description": "The method to calculate the distance between two vectors",
        "options": [
          {
            "name": "Cosine",
            "value": "cosine"
          },
          {
            "name": "Inner Product",
            "value": "innerProduct"
          },
          {
            "name": "Euclidean",
            "value": "euclidean"
          }
        ]
      },
      {
        "displayName": "Collection",
        "name": "collection",
        "type": "fixedCollection",
        "description": "Collection of vectors",
        "default": {
          "values": {
            "useCollection": false,
            "collectionName": "n8n",
            "collectionTable": "n8n_vector_collections"
          }
        },
        "typeOptions": {},
        "placeholder": "Add Collection Settings",
        "options": [
          {
            "name": "values",
            "displayName": "Collection Settings",
            "values": [
              {
                "displayName": "Use Collection",
                "name": "useCollection",
                "type": "boolean",
                "default": false
              },
              {
                "displayName": "Collection Name",
                "name": "collectionName",
                "type": "string",
                "default": "n8n",
                "required": true,
                "displayOptions": {
                  "show": {
                    "useCollection": [
                      true
                    ]
                  }
                }
              },
              {
                "displayName": "Collection Table Name",
                "name": "collectionTableName",
                "type": "string",
                "default": "n8n_vector_collections",
                "required": true,
                "displayOptions": {
                  "show": {
                    "useCollection": [
                      true
                    ]
                  }
                }
              }
            ]
          }
        ]
      },
      {
        "displayName": "Column Names",
        "name": "columnNames",
        "type": "fixedCollection",
        "description": "The names of the columns in the PGVector table",
        "default": {
          "values": {
            "idColumnName": "id",
            "vectorColumnName": "embedding",
            "contentColumnName": "text",
            "metadataColumnName": "metadata"
          }
        },
        "typeOptions": {},
        "placeholder": "Set Column Names",
        "options": [
          {
            "name": "values",
            "displayName": "Column Name Settings",
            "values": [
              {
                "displayName": "ID Column Name",
                "name": "idColumnName",
                "type": "string",
                "default": "id",
                "required": true
              },
              {
                "displayName": "Vector Column Name",
                "name": "vectorColumnName",
                "type": "string",
                "default": "embedding",
                "required": true
              },
              {
                "displayName": "Content Column Name",
                "name": "contentColumnName",
                "type": "string",
                "default": "text",
                "required": true
              },
              {
                "displayName": "Metadata Column Name",
                "name": "metadataColumnName",
                "type": "string",
                "default": "metadata",
                "required": true
              }
            ]
          }
        ]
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
        "displayName": "Distance Strategy",
        "name": "distanceStrategy",
        "type": "options",
        "default": "cosine",
        "description": "The method to calculate the distance between two vectors",
        "options": [
          {
            "name": "Cosine",
            "value": "cosine"
          },
          {
            "name": "Inner Product",
            "value": "innerProduct"
          },
          {
            "name": "Euclidean",
            "value": "euclidean"
          }
        ]
      },
      {
        "displayName": "Collection",
        "name": "collection",
        "type": "fixedCollection",
        "description": "Collection of vectors",
        "default": {
          "values": {
            "useCollection": false,
            "collectionName": "n8n",
            "collectionTable": "n8n_vector_collections"
          }
        },
        "typeOptions": {},
        "placeholder": "Add Collection Settings",
        "options": [
          {
            "name": "values",
            "displayName": "Collection Settings",
            "values": [
              {
                "displayName": "Use Collection",
                "name": "useCollection",
                "type": "boolean",
                "default": false
              },
              {
                "displayName": "Collection Name",
                "name": "collectionName",
                "type": "string",
                "default": "n8n",
                "required": true,
                "displayOptions": {
                  "show": {
                    "useCollection": [
                      true
                    ]
                  }
                }
              },
              {
                "displayName": "Collection Table Name",
                "name": "collectionTableName",
                "type": "string",
                "default": "n8n_vector_collections",
                "required": true,
                "displayOptions": {
                  "show": {
                    "useCollection": [
                      true
                    ]
                  }
                }
              }
            ]
          }
        ]
      },
      {
        "displayName": "Column Names",
        "name": "columnNames",
        "type": "fixedCollection",
        "description": "The names of the columns in the PGVector table",
        "default": {
          "values": {
            "idColumnName": "id",
            "vectorColumnName": "embedding",
            "contentColumnName": "text",
            "metadataColumnName": "metadata"
          }
        },
        "typeOptions": {},
        "placeholder": "Set Column Names",
        "options": [
          {
            "name": "values",
            "displayName": "Column Name Settings",
            "values": [
              {
                "displayName": "ID Column Name",
                "name": "idColumnName",
                "type": "string",
                "default": "id",
                "required": true
              },
              {
                "displayName": "Vector Column Name",
                "name": "vectorColumnName",
                "type": "string",
                "default": "embedding",
                "required": true
              },
              {
                "displayName": "Content Column Name",
                "name": "contentColumnName",
                "type": "string",
                "default": "text",
                "required": true
              },
              {
                "displayName": "Metadata Column Name",
                "name": "metadataColumnName",
                "type": "string",
                "default": "metadata",
                "required": true
              }
            ]
          }
        ]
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
    "name": "postgres",
    "required": true,
    "testedBy": "postgresConnectionTest"
  }
]', '[
  "={{\n\t\t\t((parameters) => {\n\t\t\t\tconst mode = parameters?.mode ?? ''retrieve'';\n\n\t\t\t\tif (mode === ''retrieve-as-tool'') {\n\t\t\t\t\treturn [{ displayName: \"Tool\", type: \"ai_tool\"}]\n\t\t\t\t}\n\n\t\t\t\tif (mode === ''retrieve'') {\n\t\t\t\t\treturn [{ displayName: \"Vector Store\", type: \"ai_vectorStore\"}]\n\t\t\t\t}\n\t\t\t\treturn [{ displayName: \"\", type: \"main\"}]\n\t\t\t})($parameter)\n\t\t}}"
]', NULL, 1759383158);
