-- Node Data Import for Cloudflare D1 (Part 498/525)
-- Generated: 2025-10-03T05:06:12.536Z
-- Nodes 498-498 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolSearXng', '@n8n/n8n-nodes-langchain', 'SearXNG', 'Search in SearXNG', 'transform', 'programmatic', 1, 1, 'ai_tool', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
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
        "displayName": "Number of Results",
        "name": "numResults",
        "type": "number",
        "default": 10
      },
      {
        "displayName": "Search Page Number",
        "name": "pageNumber",
        "type": "number",
        "default": 1
      },
      {
        "displayName": "Language",
        "name": "language",
        "type": "string",
        "default": "en",
        "description": "Defines the language to use. It''s a two-letter language code. (e.g., `en` for English, `es` for Spanish, or `fr` for French). Head to <a href=\"https://docs.searxng.org/user/search-syntax.html#select-language\">SearXNG search syntax page</a> for more info."
      },
      {
        "displayName": "Safe Search",
        "name": "safesearch",
        "type": "options",
        "options": [
          {
            "name": "None",
            "value": 0
          },
          {
            "name": "Moderate",
            "value": 1
          },
          {
            "name": "Strict",
            "value": 2
          }
        ],
        "default": 0,
        "description": "Filter search results of engines which support safe search"
      }
    ]
  }
]', '[]', '[
  {
    "name": "searXngApi",
    "required": true
  }
]', '[
  "ai_tool"
]', '[
  "Tool"
]', 1759383157);
