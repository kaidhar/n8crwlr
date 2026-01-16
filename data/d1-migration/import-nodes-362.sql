-- Node Data Import for Cloudflare D1 (Part 362/525)
-- Generated: 2025-10-03T05:06:11.185Z
-- Nodes 362-362 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.stravaTrigger', 'n8n-nodes-base', 'Strava Trigger', 'Starts the workflow when Strava events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Object",
    "name": "object",
    "type": "options",
    "default": "*",
    "options": [
      {
        "name": "[All]",
        "value": "*"
      },
      {
        "name": "Activity",
        "value": "activity"
      },
      {
        "name": "Athlete",
        "value": "athlete"
      }
    ]
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "*",
    "options": [
      {
        "name": "[All]",
        "value": "*"
      },
      {
        "name": "Created",
        "value": "create"
      },
      {
        "name": "Deleted",
        "value": "delete"
      },
      {
        "name": "Updated",
        "value": "update"
      }
    ]
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the webhook-data only contain the Object ID. If this option gets activated, it will resolve the data automatically."
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Delete If Exist",
        "name": "deleteIfExist",
        "type": "boolean",
        "default": false,
        "description": "Strava allows just one subscription at all times. If you want to delete the current subscription to make room for a new subscription with the current parameters, set this parameter to true. Keep in mind this is a destructive operation."
      }
    ]
  }
]', '[]', '[
  {
    "name": "stravaOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
