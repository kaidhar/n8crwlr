-- Node Data Import for Cloudflare D1 (Part 161/525)
-- Generated: 2025-10-03T05:06:09.869Z
-- Nodes 161-161 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleTranslate', 'n8n-nodes-base', 'Google Translate', 'Translate data using Google Translate', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "serviceAccount",
    "options": [
      {
        "name": "Service Account",
        "value": "serviceAccount"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "oAuth2",
    "options": [
      {
        "name": "OAuth2 (recommended)",
        "value": "oAuth2"
      },
      {
        "name": "Service Account",
        "value": "serviceAccount"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    }
  },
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
  }
]', '[
  {
    "operation": "translate",
    "name": "Translate",
    "description": "Translate data"
  }
]', '[
  {
    "name": "googleApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "serviceAccount"
        ]
      }
    }
  },
  {
    "name": "googleTranslateOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383151);
