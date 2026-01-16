-- Node Data Import for Cloudflare D1 (Part 443/525)
-- Generated: 2025-10-03T05:06:12.189Z
-- Nodes 443-443 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.textClassifier', '@n8n/n8n-nodes-langchain', 'Text Classifier', 'Classify your text into distinct categories', 'transform', 'programmatic', 1, 1, NULL, 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Text to Classify",
    "name": "inputText",
    "type": "string",
    "default": "",
    "description": "Use an expression to reference data in previous nodes or enter static text",
    "required": true,
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Categories",
    "name": "categories",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "categories",
        "displayName": "Categories",
        "values": [
          {
            "displayName": "Category",
            "name": "category",
            "type": "string",
            "default": "",
            "description": "Category to add",
            "required": true
          },
          {
            "displayName": "Description",
            "name": "description",
            "type": "string",
            "default": "",
            "description": "Describe your category if it''s not obvious"
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Allow Multiple Classes To Be True",
        "name": "multiClass",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "When No Clear Match",
        "name": "fallback",
        "type": "options",
        "default": "discard",
        "description": "What to do with items that don’t match the categories exactly",
        "options": [
          {
            "name": "Discard Item",
            "value": "discard",
            "description": "Ignore the item and drop it from the output"
          },
          {
            "name": "Output on Extra, ''Other'' Branch",
            "value": "other",
            "description": "Create a separate output branch called ''Other''"
          }
        ]
      },
      {
        "displayName": "System Prompt Template",
        "name": "systemPromptTemplate",
        "type": "string",
        "default": "Please classify the text provided by the user into one of the following categories: {categories}, and use the provided formatting instructions below. Don''t explain, and only output the json.",
        "description": "String to use directly as the system prompt template",
        "typeOptions": {
          "rows": 6
        }
      },
      {
        "displayName": "Enable Auto-Fixing",
        "name": "enableAutoFixing",
        "type": "boolean",
        "default": true,
        "description": "Whether to enable auto-fixing (may trigger an additional LLM call if output is broken)"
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
                  "gte": 1.1
                }
              }
            ]
          }
        }
      }
    ]
  }
]', '[]', '[]', '[
  "={{((parameters) => {\n  const categories = parameters.categories?.categories ?? [];\n  const fallback = parameters.options?.fallback;\n  const ret = categories.map((cat) => {\n    return { type: \"main\", displayName: cat.category };\n  });\n  if (fallback === \"other\") ret.push({ type: \"main\", displayName: \"Other\" });\n  return ret;\n})($parameter)}}"
]', NULL, 1759383156);
