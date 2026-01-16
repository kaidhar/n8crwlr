-- Node Data Import for Cloudflare D1 (Part 3/525)
-- Generated: 2025-10-03T05:06:08.927Z
-- Nodes 3-3 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.activeCampaignTrigger', 'n8n-nodes-base', 'ActiveCampaign Trigger', 'Handle ActiveCampaign events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event Names or IDs",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "options": [],
    "typeOptions": {
      "loadOptionsMethod": "getEvents"
    }
  },
  {
    "displayName": "Source",
    "name": "sources",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Public",
        "value": "public",
        "description": "Run the hooks when a contact triggers the action"
      },
      {
        "name": "Admin",
        "value": "admin",
        "description": "Run the hooks when an admin user triggers the action"
      },
      {
        "name": "Api",
        "value": "api",
        "description": "Run the hooks when an API call triggers the action"
      },
      {
        "name": "System",
        "value": "system",
        "description": "Run the hooks when automated systems triggers the action"
      }
    ]
  }
]', '[]', '[
  {
    "name": "activeCampaignApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
