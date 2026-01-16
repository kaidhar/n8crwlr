-- Node Data Import for Cloudflare D1 (Part 70/525)
-- Generated: 2025-10-03T05:06:09.286Z
-- Nodes 70-70 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.copperTrigger', 'n8n-nodes-base', 'Copper Trigger', 'Handle Copper events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "",
    "description": "The resource which will fire the event",
    "options": [
      {
        "name": "Company",
        "value": "company"
      },
      {
        "name": "Lead",
        "value": "lead"
      },
      {
        "name": "Opportunity",
        "value": "opportunity"
      },
      {
        "name": "Person",
        "value": "person"
      },
      {
        "name": "Project",
        "value": "project"
      },
      {
        "name": "Task",
        "value": "task"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "description": "The event to listen to",
    "options": [
      {
        "name": "Delete",
        "value": "delete",
        "description": "An existing record is removed"
      },
      {
        "name": "New",
        "value": "new",
        "description": "A new record is created"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Any field in the existing entity record is changed"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "copperApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
