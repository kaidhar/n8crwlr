-- Node Data Import for Cloudflare D1 (Part 521/525)
-- Generated: 2025-10-03T05:06:12.668Z
-- Nodes 521-521 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.vectorStoreWeaviate', '@n8n/n8n-nodes-langchain', 'Weaviate Vector Store', 'Work with your data in a Weaviate Cluster', 'transform', 'programmatic', 1, 1, 'ai_vector_store', 0, 0, 1, '1.3', NULL, '[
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
    "displayName": "Weaviate Collection",
    "name": "weaviateCollection",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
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
        "displayName": "Tenant Name",
        "name": "tenant",
        "type": "string",
        "validateType": "string",
        "description": "Tenant Name. Collection must have been created with tenant support enabled."
      },
      {
        "displayName": "Text Key",
        "name": "textKey",
        "type": "string",
        "default": "text",
        "validateType": "string",
        "description": "The key in the document that contains the embedded text"
      },
      {
        "displayName": "Skip Init Checks",
        "name": "skip_init_checks",
        "type": "boolean",
        "default": false,
        "validateType": "boolean",
        "description": "Whether to skip init checks while instantiating the client"
      },
      {
        "displayName": "Init Timeout",
        "name": "timeout_init",
        "type": "number",
        "default": 2,
        "validateType": "number",
        "description": "Number of timeout seconds for initial checks"
      },
      {
        "displayName": "Insert Timeout",
        "name": "timeout_insert",
        "type": "number",
        "default": 90,
        "validateType": "number",
        "description": "Number of timeout seconds for inserts"
      },
      {
        "displayName": "Query Timeout",
        "name": "timeout_query",
        "type": "number",
        "default": 30,
        "validateType": "number",
        "description": "Number of timeout seconds for queries"
      },
      {
        "displayName": "GRPC Proxy",
        "name": "proxy_grpc",
        "type": "string",
        "validateType": "string",
        "description": "Proxy to use for GRPC"
      },
      {
        "displayName": "Clear Data",
        "name": "clearStore",
        "type": "boolean",
        "default": false,
        "description": "Whether to clear the Collection/Tenant before inserting new data"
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
        "displayName": "Search Filters",
        "name": "searchFilterJson",
        "type": "json",
        "typeOptions": {
          "rows": 5
        },
        "default": "{\n  \"OR\": [\n    {\n        \"path\": [\"pdf_info_Author\"],\n        \"operator\": \"Equal\",\n        \"valueString\": \"Elis\"\n    },\n    {\n        \"path\": [\"pdf_info_Author\"],\n        \"operator\": \"Equal\",\n        \"valueString\": \"Pinnacle\"\n    }    \n  ]\n}",
        "validateType": "object",
        "description": "Filter pageContent or metadata using this <a href=\"https://weaviate.io/\" target=\"_blank\">filtering syntax</a>"
      },
      {
        "displayName": "Metadata Keys",
        "name": "metadataKeys",
        "type": "string",
        "default": "source,page",
        "validateType": "string",
        "description": "Select the metadata to retrieve along the content"
      },
      {
        "displayName": "Tenant Name",
        "name": "tenant",
        "type": "string",
        "validateType": "string",
        "description": "Tenant Name. Collection must have been created with tenant support enabled."
      },
      {
        "displayName": "Text Key",
        "name": "textKey",
        "type": "string",
        "default": "text",
        "validateType": "string",
        "description": "The key in the document that contains the embedded text"
      },
      {
        "displayName": "Skip Init Checks",
        "name": "skip_init_checks",
        "type": "boolean",
        "default": false,
        "validateType": "boolean",
        "description": "Whether to skip init checks while instantiating the client"
      },
      {
        "displayName": "Init Timeout",
        "name": "timeout_init",
        "type": "number",
        "default": 2,
        "validateType": "number",
        "description": "Number of timeout seconds for initial checks"
      },
      {
        "displayName": "Insert Timeout",
        "name": "timeout_insert",
        "type": "number",
        "default": 90,
        "validateType": "number",
        "description": "Number of timeout seconds for inserts"
      },
      {
        "displayName": "Query Timeout",
        "name": "timeout_query",
        "type": "number",
        "default": 30,
        "validateType": "number",
        "description": "Number of timeout seconds for queries"
      },
      {
        "displayName": "GRPC Proxy",
        "name": "proxy_grpc",
        "type": "string",
        "validateType": "string",
        "description": "Proxy to use for GRPC"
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
        "displayName": "Search Filters",
        "name": "searchFilterJson",
        "type": "json",
        "typeOptions": {
          "rows": 5
        },
        "default": "{\n  \"OR\": [\n    {\n        \"path\": [\"pdf_info_Author\"],\n        \"operator\": \"Equal\",\n        \"valueString\": \"Elis\"\n    },\n    {\n        \"path\": [\"pdf_info_Author\"],\n        \"operator\": \"Equal\",\n        \"valueString\": \"Pinnacle\"\n    }    \n  ]\n}",
        "validateType": "object",
        "description": "Filter pageContent or metadata using this <a href=\"https://weaviate.io/\" target=\"_blank\">filtering syntax</a>"
      },
      {
        "displayName": "Metadata Keys",
        "name": "metadataKeys",
        "type": "string",
        "default": "source,page",
        "validateType": "string",
        "description": "Select the metadata to retrieve along the content"
      },
      {
        "displayName": "Tenant Name",
        "name": "tenant",
        "type": "string",
        "validateType": "string",
        "description": "Tenant Name. Collection must have been created with tenant support enabled."
      },
      {
        "displayName": "Text Key",
        "name": "textKey",
        "type": "string",
        "default": "text",
        "validateType": "string",
        "description": "The key in the document that contains the embedded text"
      },
      {
        "displayName": "Skip Init Checks",
        "name": "skip_init_checks",
        "type": "boolean",
        "default": false,
        "validateType": "boolean",
        "description": "Whether to skip init checks while instantiating the client"
      },
      {
        "displayName": "Init Timeout",
        "name": "timeout_init",
        "type": "number",
        "default": 2,
        "validateType": "number",
        "description": "Number of timeout seconds for initial checks"
      },
      {
        "displayName": "Insert Timeout",
        "name": "timeout_insert",
        "type": "number",
        "default": 90,
        "validateType": "number",
        "description": "Number of timeout seconds for inserts"
      },
      {
        "displayName": "Query Timeout",
        "name": "timeout_query",
        "type": "number",
        "default": 30,
        "validateType": "number",
        "description": "Number of timeout seconds for queries"
      },
      {
        "displayName": "GRPC Proxy",
        "name": "proxy_grpc",
        "type": "string",
        "validateType": "string",
        "description": "Proxy to use for GRPC"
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
    "name": "weaviateApi",
    "required": true
  }
]', '[
  "={{\n\t\t\t((parameters) => {\n\t\t\t\tconst mode = parameters?.mode ?? ''retrieve'';\n\n\t\t\t\tif (mode === ''retrieve-as-tool'') {\n\t\t\t\t\treturn [{ displayName: \"Tool\", type: \"ai_tool\"}]\n\t\t\t\t}\n\n\t\t\t\tif (mode === ''retrieve'') {\n\t\t\t\t\treturn [{ displayName: \"Vector Store\", type: \"ai_vectorStore\"}]\n\t\t\t\t}\n\t\t\t\treturn [{ displayName: \"\", type: \"main\"}]\n\t\t\t})($parameter)\n\t\t}}"
]', NULL, 1759383158);
