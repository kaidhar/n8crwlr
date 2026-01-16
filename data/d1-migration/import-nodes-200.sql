-- Node Data Import for Cloudflare D1 (Part 200/525)
-- Generated: 2025-10-03T05:06:10.111Z
-- Nodes 200-200 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.keapTrigger', 'n8n-nodes-base', 'Keap Trigger', 'Starts the workflow when Infusionsoft events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event Name or ID",
    "name": "eventId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getEvents"
    }
  },
  {
    "displayName": "RAW Data",
    "name": "rawData",
    "type": "boolean",
    "default": false,
    "description": "Whether to return the data exactly in the way it got received from the API"
  }
]', '[]', '[
  {
    "name": "keapOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
