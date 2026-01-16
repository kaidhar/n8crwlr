-- Node Data Import for Cloudflare D1 (Part 323/525)
-- Generated: 2025-10-03T05:06:10.907Z
-- Nodes 323-323 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.rssFeedRead', 'n8n-nodes-base', 'RSS Read', 'Reads data from an RSS Feed', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '1.2', NULL, '[
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "description": "URL of the RSS feed",
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Custom Fields",
        "name": "customFields",
        "type": "string",
        "default": "",
        "description": "A comma-separated list of custom fields to include in the output. For example, \"author, contentSnippet\"."
      },
      {
        "displayName": "Ignore SSL Issues (Insecure)",
        "name": "ignoreSSL",
        "type": "boolean",
        "default": false,
        "description": "Whether to ignore SSL/TLS certificate issues or not"
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
