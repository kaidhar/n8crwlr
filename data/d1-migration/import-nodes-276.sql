-- Node Data Import for Cloudflare D1 (Part 276/525)
-- Generated: 2025-10-03T05:06:10.569Z
-- Nodes 276-276 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.notionTrigger', 'n8n-nodes-base', 'Notion Trigger', 'Starts the workflow when Notion events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "pageAddedToDatabase",
    "options": [
      {
        "name": "Page Added to Database",
        "value": "pageAddedToDatabase"
      },
      {
        "name": "Page Updated in Database",
        "value": "pagedUpdatedInDatabase"
      }
    ],
    "required": true
  },
  {
    "displayName": "In Notion, make sure to <a href=\"https://www.notion.so/help/add-and-manage-connections-with-the-api\" target=\"_blank\">add your connection</a> to the pages you want to access.",
    "name": "notionNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Database",
    "name": "databaseId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Notion Database to operate on",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "pageAddedToDatabase",
          "pagedUpdatedInDatabase"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "event": [
          "pageAddedToDatabase",
          "pagedUpdatedInDatabase"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "notionApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
