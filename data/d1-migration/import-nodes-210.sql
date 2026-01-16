-- Node Data Import for Cloudflare D1 (Part 210/525)
-- Generated: 2025-10-03T05:06:10.167Z
-- Nodes 210-210 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.lingvaNex', 'n8n-nodes-base', 'LingvaNex', 'Consume LingvaNex API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "translate",
    "options": [
      {
        "name": "Translate",
        "value": "translate",
        "description": "Translate data",
        "action": "Translate data"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The input text to translate",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "translate"
        ]
      }
    }
  },
  {
    "displayName": "Translate To",
    "name": "translateTo",
    "type": "options",
    "default": "",
    "description": "The language to use for translation of the input text, set to one of the language codes listed in <a href=\"https://cloud.google.com/translate/docs/languages\">Language Support</a>. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "translate"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLanguages"
    }
  },
  {
    "displayName": "Additional Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "From",
        "name": "from",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getLanguages"
        },
        "default": "",
        "description": "The language code in the format “language code_code of the country”. If this parameter is not present, the auto-detect language mode is enabled. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Platform",
        "name": "platform",
        "type": "string",
        "default": "api"
      },
      {
        "displayName": "Translate Mode",
        "name": "translateMode",
        "type": "string",
        "default": "",
        "description": "Describe the input text format. Possible value is \"html\" for translating and preserving html structure. If value is not specified or is other than \"html\" than plain text is translating."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "translate"
        ]
      }
    }
  }
]', '[
  {
    "operation": "translate",
    "name": "Translate",
    "description": "Translate data"
  }
]', '[
  {
    "name": "lingvaNexApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
