-- Node Data Import for Cloudflare D1 (Part 419/525)
-- Generated: 2025-10-03T05:06:11.761Z
-- Nodes 419-419 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.yourls', 'n8n-nodes-base', 'Yourls', 'Consume Yourls API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "url",
    "options": [
      {
        "name": "URL",
        "value": "url"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "shorten",
    "options": [
      {
        "name": "Expand",
        "value": "expand",
        "description": "Expand a URL",
        "action": "Expand a URL"
      },
      {
        "name": "Shorten",
        "value": "shorten",
        "description": "Shorten a URL",
        "action": "Shorten a URL"
      },
      {
        "name": "Stats",
        "value": "stats",
        "description": "Get stats about one short URL",
        "action": "Get stats for a URL"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "url"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "description": "The URL to shorten",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "url"
        ],
        "operation": [
          "shorten"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Keyword",
        "name": "keyword",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Title for custom short URLs"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "url"
        ],
        "operation": [
          "shorten"
        ]
      }
    }
  },
  {
    "displayName": "Short URL",
    "name": "shortUrl",
    "type": "string",
    "default": "",
    "description": "The short URL to expand",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "url"
        ],
        "operation": [
          "expand"
        ]
      }
    }
  },
  {
    "displayName": "Short URL",
    "name": "shortUrl",
    "type": "string",
    "default": "",
    "description": "The short URL for which to get stats",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "url"
        ],
        "operation": [
          "stats"
        ]
      }
    }
  }
]', '[
  {
    "operation": "expand",
    "name": "Expand",
    "description": "Expand a URL"
  },
  {
    "operation": "shorten",
    "name": "Shorten",
    "description": "Shorten a URL"
  },
  {
    "operation": "stats",
    "name": "Stats",
    "description": "Get stats about one short URL"
  }
]', '[
  {
    "name": "yourlsApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
