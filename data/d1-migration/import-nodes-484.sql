-- Node Data Import for Cloudflare D1 (Part 484/525)
-- Generated: 2025-10-03T05:06:12.457Z
-- Nodes 484-484 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.outputParserAutofixing', '@n8n/n8n-nodes-langchain', 'Auto-fixing Output Parser', 'Deprecated, use structured output parser', 'transform', 'programmatic', 1, 1, 'ai_output_parser', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node wraps another output parser. If the first one fails it calls an LLM to fix the format",
    "name": "info",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "This node must be connected to an AI chain. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Retry Prompt",
        "name": "prompt",
        "type": "string",
        "default": "Instructions:\n--------------\n{instructions}\n--------------\nCompletion:\n--------------\n{completion}\n--------------\n\nAbove, the Completion did not satisfy the constraints given in the Instructions.\nError:\n--------------\n{error}\n--------------\n\nPlease try again. Please only respond with an answer that satisfies the constraints laid out in the Instructions:",
        "typeOptions": {
          "rows": 10
        },
        "hint": "Should include \"{error}\", \"{instructions}\", and \"{completion}\" placeholders",
        "description": "Prompt template used for fixing the output. Uses placeholders: \"{instructions}\" for parsing rules, \"{completion}\" for the failed attempt, and \"{error}\" for the validation error message."
      }
    ]
  }
]', '[]', '[]', '[
  "ai_outputParser"
]', '[
  "Output Parser"
]', 1759383157);
