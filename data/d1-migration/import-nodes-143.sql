-- Node Data Import for Cloudflare D1 (Part 143/525)
-- Generated: 2025-10-03T05:06:09.762Z
-- Nodes 143-143 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleCloudNaturalLanguage', 'n8n-nodes-base', 'Google Cloud Natural Language', 'Consume Google Cloud Natural Language API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "document",
    "options": [
      {
        "name": "Document",
        "value": "document"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "analyzeSentiment",
    "options": [
      {
        "name": "Analyze Sentiment",
        "value": "analyzeSentiment",
        "action": "Analyze sentiment"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Source",
    "name": "source",
    "type": "options",
    "default": "content",
    "description": "The source of the document: a string containing the content or a Google Cloud Storage URI",
    "options": [
      {
        "name": "Content",
        "value": "content"
      },
      {
        "name": "Google Cloud Storage URI",
        "value": "gcsContentUri"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeSentiment"
        ]
      }
    }
  },
  {
    "displayName": "Content",
    "name": "content",
    "type": "string",
    "default": "",
    "description": "The content of the input in string format. Cloud audit logging exempt since it is based on user data.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeSentiment"
        ],
        "source": [
          "content"
        ]
      }
    }
  },
  {
    "displayName": "Google Cloud Storage URI",
    "name": "gcsContentUri",
    "type": "string",
    "default": "",
    "description": "The Google Cloud Storage URI where the file content is located. This URI must be of the form: <code>gs://bucket_name/object_name</code>. For more details, see <a href=\"https://cloud.google.com/storage/docs/reference-uris.\">reference</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeSentiment"
        ],
        "source": [
          "gcsContentUri"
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
        "displayName": "Document Type",
        "name": "documentType",
        "type": "options",
        "options": [
          {
            "name": "HTML",
            "value": "HTML"
          },
          {
            "name": "Plain Text",
            "value": "PLAIN_TEXT"
          }
        ],
        "default": "PLAIN_TEXT",
        "description": "The type of input document"
      },
      {
        "displayName": "Encoding Type",
        "name": "encodingType",
        "type": "options",
        "options": [
          {
            "name": "None",
            "value": "NONE"
          },
          {
            "name": "UTF-8",
            "value": "UTF8"
          },
          {
            "name": "UTF-16",
            "value": "UTF16"
          },
          {
            "name": "UTF-32",
            "value": "UTF32"
          }
        ],
        "default": "UTF16",
        "description": "The encoding type used by the API to calculate sentence offsets"
      },
      {
        "displayName": "Language",
        "name": "language",
        "type": "options",
        "options": [
          {
            "name": "Arabic",
            "value": "ar"
          },
          {
            "name": "Chinese (Simplified)",
            "value": "zh"
          },
          {
            "name": "Chinese (Traditional)",
            "value": "zh-Hant"
          },
          {
            "name": "Dutch",
            "value": "nl"
          },
          {
            "name": "English",
            "value": "en"
          },
          {
            "name": "French",
            "value": "fr"
          },
          {
            "name": "German",
            "value": "de"
          },
          {
            "name": "Indonesian",
            "value": "id"
          },
          {
            "name": "Italian",
            "value": "it"
          },
          {
            "name": "Japanese",
            "value": "ja"
          },
          {
            "name": "Korean",
            "value": "ko"
          },
          {
            "name": "Portuguese (Brazilian & Continental)",
            "value": "pt"
          },
          {
            "name": "Spanish",
            "value": "es"
          },
          {
            "name": "Thai",
            "value": "th"
          },
          {
            "name": "Turkish",
            "value": "tr"
          },
          {
            "name": "Vietnamese",
            "value": "vi"
          }
        ],
        "default": "en",
        "placeholder": "",
        "description": "The language of the document (if not specified, the language is automatically detected). Both ISO and BCP-47 language codes are accepted."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeSentiment"
        ]
      }
    }
  }
]', '[
  {
    "operation": "analyzeSentiment",
    "name": "Analyze Sentiment"
  }
]', '[
  {
    "name": "googleCloudNaturalLanguageOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
