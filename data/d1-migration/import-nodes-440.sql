-- Node Data Import for Cloudflare D1 (Part 440/525)
-- Generated: 2025-10-03T05:06:12.153Z
-- Nodes 440-440 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.chainRetrievalQa', '@n8n/n8n-nodes-langchain', 'Question and Answer Chain', 'Answer questions about retrieved documents', 'transform', 'programmatic', 1, 1, 'ai_chain', 0, 0, 1, '1.6', NULL, '[
  {
    "displayName": "Save time with an <a href=\"/templates/1960\" target=\"_blank\">example</a> of how this node works",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "={{ $json.input }}",
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "={{ $json.chat_input }}",
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          1.1
        ]
      }
    }
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "={{ $json.chatInput }}",
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          1.2
        ]
      }
    }
  },
  {
    "displayName": "Source for Prompt (User Message)",
    "name": "promptType",
    "type": "options",
    "default": "auto",
    "options": [
      {
        "name": "Connected Chat Trigger Node",
        "value": "auto",
        "description": "Looks for an input field called ''chatInput'' that is coming from a directly connected Chat Trigger"
      },
      {
        "name": "Define below",
        "value": "define",
        "description": "Use an expression to reference data in previous nodes or enter static text"
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          {
            "_cnd": {
              "lte": 1.2
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Prompt (User Message)",
    "name": "text",
    "type": "string",
    "default": "={{ $json.chatInput }}",
    "required": true,
    "displayOptions": {
      "show": {
        "promptType": [
          "auto"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 1.4
            }
          }
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Prompt (User Message)",
    "name": "text",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "promptType": [
          "define"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "System Prompt Template",
        "name": "systemPromptTemplate",
        "type": "string",
        "default": "You are an assistant for question-answering tasks. Use the following pieces of retrieved context to answer the question.\nIf you don''t know the answer, just say that you don''t know, don''t try to make up an answer.\n----------------\nContext: {context}",
        "typeOptions": {
          "rows": 6
        },
        "description": "Template string used for the system prompt. This should include the variable `{context}` for the provided context. For text completion models, you should also include the variable `{question}` for the user’s query.",
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "lt": 1.5
                }
              }
            ]
          }
        }
      },
      {
        "displayName": "System Prompt Template",
        "name": "systemPromptTemplate",
        "type": "string",
        "default": "You are an assistant for question-answering tasks. Use the following pieces of retrieved context to answer the question.\nIf you don''t know the answer, just say that you don''t know, don''t try to make up an answer.\n----------------\nContext: {context}",
        "typeOptions": {
          "rows": 6
        },
        "description": "Template string used for the system prompt. This should include the variable `{context}` for the provided context. For text completion models, you should also include the variable `{input}` for the user’s query.",
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "gte": 1.5
                }
              }
            ]
          }
        }
      },
      {
        "displayName": "Batch Processing",
        "name": "batching",
        "type": "collection",
        "placeholder": "Add Batch Processing Option",
        "description": "Batch processing options for rate limiting",
        "default": {},
        "options": [
          {
            "displayName": "Batch Size",
            "name": "batchSize",
            "default": 5,
            "type": "number",
            "description": "How many items to process in parallel. This is useful for rate limiting, but might impact the log output ordering."
          },
          {
            "displayName": "Delay Between Batches",
            "name": "delayBetweenBatches",
            "default": 0,
            "type": "number",
            "description": "Delay in milliseconds between batches. This is useful for rate limiting."
          }
        ],
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "gte": 1.6
                }
              }
            ]
          }
        }
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383156);
