-- Node Data Import for Cloudflare D1 (Part 438/525)
-- Generated: 2025-10-03T05:06:12.117Z
-- Nodes 438-438 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.chainSummarization', '@n8n/n8n-nodes-langchain', 'Summarization Chain', 'Transforms text into a concise summary', 'transform', 'programmatic', 1, 1, 'ai_chain', 0, 0, 1, '2.1', NULL, '[
  {
    "displayName": "Save time with an <a href=\"/templates/1951\" target=\"_blank\">example</a> of how this node works",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Data to Summarize",
    "name": "operationMode",
    "type": "options",
    "default": "nodeInputJson",
    "description": "How to pass data into the summarization chain",
    "options": [
      {
        "name": "Use Node Input (JSON)",
        "value": "nodeInputJson",
        "description": "Summarize the JSON data coming into this node from the previous one"
      },
      {
        "name": "Use Node Input (Binary)",
        "value": "nodeInputBinary",
        "description": "Summarize the binary data coming into this node from the previous one"
      },
      {
        "name": "Use Document Loader",
        "value": "documentLoader",
        "description": "Use a loader sub-node with more configuration options"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Chunking Strategy",
    "name": "chunkingMode",
    "type": "options",
    "default": "simple",
    "description": "Chunk splitting strategy",
    "options": [
      {
        "name": "Simple (Define Below)",
        "value": "simple"
      },
      {
        "name": "Advanced",
        "value": "advanced",
        "description": "Use a splitter sub-node with more configuration options"
      }
    ],
    "displayOptions": {
      "show": {
        "/operationMode": [
          "nodeInputJson",
          "nodeInputBinary"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Characters Per Chunk",
    "name": "chunkSize",
    "type": "number",
    "default": 1000,
    "description": "Controls the max size (in terms of number of characters) of the final document chunk",
    "displayOptions": {
      "show": {
        "/chunkingMode": [
          "simple"
        ]
      }
    }
  },
  {
    "displayName": "Chunk Overlap (Characters)",
    "name": "chunkOverlap",
    "type": "number",
    "default": 200,
    "description": "Specifies how much characters overlap there should be between chunks",
    "displayOptions": {
      "show": {
        "/chunkingMode": [
          "simple"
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
        "displayName": "Input Data Field Name",
        "name": "binaryDataKey",
        "type": "string",
        "default": "data",
        "description": "The name of the field in the agent or chain’s input that contains the binary file to be processed",
        "displayOptions": {
          "show": {
            "/operationMode": [
              "nodeInputBinary"
            ]
          }
        }
      },
      {
        "displayName": "Summarization Method and Prompts",
        "name": "summarizationMethodAndPrompts",
        "type": "fixedCollection",
        "default": {
          "values": {
            "summarizationMethod": "map_reduce",
            "prompt": "Write a concise summary of the following:\n\n\n\"{text}\"\n\n\nCONCISE SUMMARY:",
            "combineMapPrompt": "Write a concise summary of the following:\n\n\n\"{text}\"\n\n\nCONCISE SUMMARY:"
          }
        },
        "placeholder": "Add Option",
        "typeOptions": {},
        "options": [
          {
            "name": "values",
            "displayName": "Values",
            "values": [
              {
                "displayName": "Summarization Method",
                "name": "summarizationMethod",
                "type": "options",
                "description": "The type of summarization to run",
                "default": "map_reduce",
                "options": [
                  {
                    "name": "Map Reduce (Recommended)",
                    "value": "map_reduce",
                    "description": "Summarize each document (or chunk) individually, then summarize those summaries"
                  },
                  {
                    "name": "Refine",
                    "value": "refine",
                    "description": "Summarize the first document (or chunk). Then update that summary based on the next document (or chunk), and repeat."
                  },
                  {
                    "name": "Stuff",
                    "value": "stuff",
                    "description": "Pass all documents (or chunks) at once. Ideal for small datasets."
                  }
                ]
              },
              {
                "displayName": "Individual Summary Prompt",
                "name": "combineMapPrompt",
                "type": "string",
                "hint": "The prompt to summarize an individual document (or chunk)",
                "displayOptions": {
                  "hide": {
                    "/options.summarizationMethodAndPrompts.values.summarizationMethod": [
                      "stuff",
                      "refine"
                    ]
                  }
                },
                "default": "Write a concise summary of the following:\n\n\n\"{text}\"\n\n\nCONCISE SUMMARY:",
                "typeOptions": {
                  "rows": 9
                }
              },
              {
                "displayName": "Final Prompt to Combine",
                "name": "prompt",
                "type": "string",
                "default": "Write a concise summary of the following:\n\n\n\"{text}\"\n\n\nCONCISE SUMMARY:",
                "hint": "The prompt to combine individual summaries",
                "displayOptions": {
                  "hide": {
                    "/options.summarizationMethodAndPrompts.values.summarizationMethod": [
                      "stuff",
                      "refine"
                    ]
                  }
                },
                "typeOptions": {
                  "rows": 9
                }
              },
              {
                "displayName": "Prompt",
                "name": "prompt",
                "type": "string",
                "default": "Write a concise summary of the following:\n\n\n\"{text}\"\n\n\nCONCISE SUMMARY:",
                "displayOptions": {
                  "hide": {
                    "/options.summarizationMethodAndPrompts.values.summarizationMethod": [
                      "refine",
                      "map_reduce"
                    ]
                  }
                },
                "typeOptions": {
                  "rows": 9
                }
              },
              {
                "displayName": "Subsequent (Refine) Prompt",
                "name": "refinePrompt",
                "type": "string",
                "displayOptions": {
                  "hide": {
                    "/options.summarizationMethodAndPrompts.values.summarizationMethod": [
                      "stuff",
                      "map_reduce"
                    ]
                  }
                },
                "default": "Your job is to produce a final summary\nWe have provided an existing summary up to a certain point: \"{existing_answer}\"\nWe have the opportunity to refine the existing summary\n(only if needed) with some more context below.\n------------\n\"{text}\"\n------------\n\nGiven the new context, refine the original summary\nIf the context isn''t useful, return the original summary.\n\nREFINED SUMMARY:",
                "hint": "The prompt to refine the summary based on the next document (or chunk)",
                "typeOptions": {
                  "rows": 9
                }
              },
              {
                "displayName": "Initial Prompt",
                "name": "refineQuestionPrompt",
                "type": "string",
                "displayOptions": {
                  "hide": {
                    "/options.summarizationMethodAndPrompts.values.summarizationMethod": [
                      "stuff",
                      "map_reduce"
                    ]
                  }
                },
                "default": "Write a concise summary of the following:\n\n\n\"{text}\"\n\n\nCONCISE SUMMARY:",
                "hint": "The prompt for the first document (or chunk)",
                "typeOptions": {
                  "rows": 9
                }
              }
            ]
          }
        ]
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
                  "gte": 2.1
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
