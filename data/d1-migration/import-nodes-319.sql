-- Node Data Import for Cloudflare D1 (Part 319/525)
-- Generated: 2025-10-03T05:06:10.878Z
-- Nodes 319-319 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.redisTrigger', 'n8n-nodes-base', 'Redis Trigger', 'Subscribe to redis channel', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Channels",
    "name": "channels",
    "type": "string",
    "default": "",
    "description": "Channels to subscribe to, multiple channels be defined with comma. Wildcard character(*) is supported.",
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "JSON Parse Body",
        "name": "jsonParseBody",
        "type": "boolean",
        "default": false,
        "description": "Whether to try to parse the message to an object"
      },
      {
        "displayName": "Only Message",
        "name": "onlyMessage",
        "type": "boolean",
        "default": false,
        "description": "Whether to return only the message property"
      }
    ]
  }
]', '[]', '[
  {
    "name": "redis",
    "required": true,
    "testedBy": "redisConnectionTest"
  }
]', '[
  "main"
]', NULL, 1759383154);
