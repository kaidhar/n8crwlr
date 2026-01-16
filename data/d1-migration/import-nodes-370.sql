-- Node Data Import for Cloudflare D1 (Part 370/525)
-- Generated: 2025-10-03T05:06:11.231Z
-- Nodes 370-370 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.taigaTrigger', 'n8n-nodes-base', 'Taiga Trigger', 'Handle Taiga events via webhook', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Project Name or ID",
    "name": "projectId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getUserProjects"
    }
  },
  {
    "displayName": "Resources",
    "name": "resources",
    "type": "multiOptions",
    "default": [
      "all"
    ],
    "description": "Resources to listen to",
    "options": [
      {
        "name": "All",
        "value": "all"
      },
      {
        "name": "Issue",
        "value": "issue"
      },
      {
        "name": "Milestone (Sprint)",
        "value": "milestone"
      },
      {
        "name": "Task",
        "value": "task"
      },
      {
        "name": "User Story",
        "value": "userstory"
      },
      {
        "name": "Wikipage",
        "value": "wikipage"
      }
    ],
    "required": true
  },
  {
    "displayName": "Operations",
    "name": "operations",
    "type": "multiOptions",
    "default": [
      "all"
    ],
    "description": "Operations to listen to",
    "options": [
      {
        "name": "All",
        "value": "all"
      },
      {
        "name": "Create",
        "value": "create"
      },
      {
        "name": "Delete",
        "value": "delete"
      },
      {
        "name": "Update",
        "value": "change"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "taigaApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
