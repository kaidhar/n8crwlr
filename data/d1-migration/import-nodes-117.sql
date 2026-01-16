-- Node Data Import for Cloudflare D1 (Part 117/525)
-- Generated: 2025-10-03T05:06:09.560Z
-- Nodes 117-117 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.flowTrigger', 'n8n-nodes-base', 'Flow Trigger', 'Handle Flow events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "",
    "description": "Resource that triggers the webhook",
    "options": [
      {
        "name": "Project",
        "value": "list"
      },
      {
        "name": "Task",
        "value": "task"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Project ID",
    "name": "listIds",
    "type": "string",
    "default": "",
    "description": "Lists IDs, perhaps known better as \"Projects\" separated by a comma (,)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "list"
        ]
      },
      "hide": {
        "resource": [
          "task"
        ]
      }
    }
  },
  {
    "displayName": "Task ID",
    "name": "taskIds",
    "type": "string",
    "default": "",
    "description": "Task IDs separated by a comma (,)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ]
      },
      "hide": {
        "resource": [
          "list"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "flowApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
