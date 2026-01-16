-- Node Data Import for Cloudflare D1 (Part 82/525)
-- Generated: 2025-10-03T05:06:09.350Z
-- Nodes 82-82 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.deepL', 'n8n-nodes-base', 'DeepL', 'Translate data using DeepL', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "language",
    "options": [
      {
        "name": "Language",
        "value": "language"
      }
    ],
    "noDataExpression": true
  },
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
        "action": "Translate a language"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "language"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "Input text to translate",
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
    "displayName": "Target Language Name or ID",
    "name": "translateTo",
    "type": "options",
    "default": "",
    "description": "Language to translate to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Source Language Name or ID",
        "name": "sourceLang",
        "type": "options",
        "default": "",
        "description": "Language to translate from. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "typeOptions": {
          "loadOptionsMethod": "getLanguages"
        }
      },
      {
        "displayName": "Split Sentences",
        "name": "splitSentences",
        "type": "options",
        "default": "1",
        "description": "How the translation engine should split sentences",
        "options": [
          {
            "name": "Interpunction Only",
            "value": "nonewlines",
            "description": "Split text on interpunction only, ignoring newlines"
          },
          {
            "name": "No Splitting",
            "value": "0",
            "description": "Treat all text as a single sentence"
          },
          {
            "name": "On Punctuation and Newlines",
            "value": "1",
            "description": "Split text on interpunction and newlines"
          }
        ]
      },
      {
        "displayName": "Preserve Formatting",
        "name": "preserveFormatting",
        "type": "options",
        "default": "0",
        "description": "Whether the translation engine should respect the original formatting, even if it would usually correct some aspects",
        "options": [
          {
            "name": "Apply Corrections",
            "value": "0",
            "description": "Fix punctuation at the beginning and end of sentences and fixes lower/upper caseing at the beginning"
          },
          {
            "name": "Do Not Correct",
            "value": "1",
            "description": "Keep text as similar as possible to the original"
          }
        ]
      },
      {
        "displayName": "Formality",
        "name": "formality",
        "type": "options",
        "default": "default",
        "description": "How formal or informal the target text should be. May not be supported with all languages.",
        "options": [
          {
            "name": "Formal",
            "value": "more"
          },
          {
            "name": "Informal",
            "value": "less"
          },
          {
            "name": "Neutral",
            "value": "default"
          }
        ]
      }
    ]
  }
]', '[
  {
    "operation": "translate",
    "name": "Translate",
    "description": "Translate data"
  }
]', '[
  {
    "name": "deepLApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
