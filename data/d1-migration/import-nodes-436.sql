-- Node Data Import for Cloudflare D1 (Part 436/525)
-- Generated: 2025-10-03T05:06:12.075Z
-- Nodes 436-436 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.agentTool', '@n8n/n8n-nodes-langchain', 'AI Agent Tool', 'Generates an action plan and executes it. Can use external tools.', 'transform', 'programmatic', 1, 1, 'ai_agent', 0, 0, 1, '2.2', NULL, '[
  {
    "displayName": "Description",
    "name": "toolDescription",
    "type": "string",
    "default": "AI Agent that can call other tools",
    "description": "Explain to the LLM what this tool does, a good, specific description would allow LLMs to produce expected results much more often",
    "required": true,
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
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Require Specific Output Format",
    "name": "hasOutputParser",
    "type": "boolean",
    "default": false,
    "noDataExpression": true
  },
  {
    "displayName": "Connect an <a data-action=''openSelectiveNodeCreator'' data-action-parameter-connectiontype=''ai_outputParser''>output parser</a> on the canvas to specify the output format you require",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "hasOutputParser": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Enable Fallback Model",
    "name": "needsFallback",
    "type": "boolean",
    "default": false,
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
    },
    "noDataExpression": true
  },
  {
    "displayName": "Connect an additional language model on the canvas to use it as a fallback if the main model fails",
    "name": "fallbackNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "needsFallback": [
          true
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
        "displayName": "System Message",
        "name": "systemMessage",
        "type": "string",
        "default": "You are a helpful assistant",
        "description": "The message that will be sent to the agent before the conversation starts",
        "typeOptions": {
          "rows": 6
        }
      },
      {
        "displayName": "Max Iterations",
        "name": "maxIterations",
        "type": "number",
        "default": 10,
        "description": "The maximum number of iterations the agent will run before stopping"
      },
      {
        "displayName": "Return Intermediate Steps",
        "name": "returnIntermediateSteps",
        "type": "boolean",
        "default": false,
        "description": "Whether or not the output should include intermediate steps the agent took"
      },
      {
        "displayName": "Automatically Passthrough Binary Images",
        "name": "passthroughBinaryImages",
        "type": "boolean",
        "default": true,
        "description": "Whether or not binary images should be automatically passed through to the agent as image type messages"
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
            "default": 1,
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
        ]
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          {
            "_cnd": {
              "lt": 2.2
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
        "displayName": "System Message",
        "name": "systemMessage",
        "type": "string",
        "default": "You are a helpful assistant",
        "description": "The message that will be sent to the agent before the conversation starts",
        "typeOptions": {
          "rows": 6
        }
      },
      {
        "displayName": "Max Iterations",
        "name": "maxIterations",
        "type": "number",
        "default": 10,
        "description": "The maximum number of iterations the agent will run before stopping"
      },
      {
        "displayName": "Return Intermediate Steps",
        "name": "returnIntermediateSteps",
        "type": "boolean",
        "default": false,
        "description": "Whether or not the output should include intermediate steps the agent took"
      },
      {
        "displayName": "Automatically Passthrough Binary Images",
        "name": "passthroughBinaryImages",
        "type": "boolean",
        "default": true,
        "description": "Whether or not binary images should be automatically passed through to the agent as image type messages"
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
            "default": 1,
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
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "lt": 2.2
            }
          }
        ]
      }
    }
  }
]', '[]', '[]', '[
  "ai_tool"
]', NULL, 1759383156);
