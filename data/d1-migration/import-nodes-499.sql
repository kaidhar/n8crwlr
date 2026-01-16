-- Node Data Import for Cloudflare D1 (Part 499/525)
-- Generated: 2025-10-03T05:06:12.542Z
-- Nodes 499-499 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolSerpApi', '@n8n/n8n-nodes-langchain', 'SerpApi (Google Search)', 'Search in Google using SerpAPI', 'transform', 'programmatic', 1, 1, 'ai_tool', 0, 0, 0, '1', NULL, '[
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
        "displayName": "Country",
        "name": "gl",
        "type": "string",
        "default": "us",
        "description": "Defines the country to use for search. Head to <a href=\"https://serpapi.com/google-countries\">Google countries page</a> for a full list of supported countries."
      },
      {
        "displayName": "Device",
        "name": "device",
        "type": "options",
        "options": [
          {
            "name": "Desktop",
            "value": "desktop"
          },
          {
            "name": "Mobile",
            "value": "mobile"
          },
          {
            "name": "Tablet",
            "value": "tablet"
          }
        ],
        "default": "desktop",
        "description": "Device to use to get the results"
      },
      {
        "displayName": "Explicit Array",
        "name": "no_cache",
        "type": "boolean",
        "default": false,
        "description": "Whether to force SerpApi to fetch the Google results even if a cached version is already present. Cache expires after 1h. Cached searches are free, and are not counted towards your searches per month."
      },
      {
        "displayName": "Google Domain",
        "name": "google_domain",
        "type": "string",
        "default": "google.com",
        "description": "Defines the domain to use for search. Head to <a href=\"https://serpapi.com/google-domains\">Google domains page</a> for a full list of supported domains."
      },
      {
        "displayName": "Language",
        "name": "hl",
        "type": "string",
        "default": "en",
        "description": "Defines the language to use. It''s a two-letter language code. (e.g., `en` for English, `es` for Spanish, or `fr` for French). Head to <a href=\"https://serpapi.com/google-languages\">Google languages page</a> for a full list of supported languages."
      }
    ]
  }
]', '[]', '[
  {
    "name": "serpApi",
    "required": true
  }
]', '[
  "ai_tool"
]', '[
  "Tool"
]', 1759383157);
