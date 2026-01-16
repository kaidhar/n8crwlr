-- Node Data Import for Cloudflare D1 (Part 324/525)
-- Generated: 2025-10-03T05:06:10.910Z
-- Nodes 324-324 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.rssFeedReadTrigger', 'n8n-nodes-base', 'RSS Feed Trigger', 'Starts a workflow when an RSS feed is updated', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Feed URL",
    "name": "feedUrl",
    "type": "string",
    "default": "https://blog.n8n.io/rss/",
    "description": "URL of the RSS feed to poll",
    "required": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
