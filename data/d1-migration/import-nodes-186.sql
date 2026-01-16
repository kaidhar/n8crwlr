-- Node Data Import for Cloudflare D1 (Part 186/525)
-- Generated: 2025-10-03T05:06:10.026Z
-- Nodes 186-186 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.interval', 'n8n-nodes-base', 'Interval', 'Triggers the workflow in a given interval', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "This workflow will run on the schedule you define here once you <a data-key=\"activate\">activate</a> it.<br><br>For testing, you can also trigger it manually: by going back to the canvas and clicking ''execute workflow''",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Interval",
    "name": "interval",
    "type": "number",
    "default": 1,
    "description": "Interval value",
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Unit",
    "name": "unit",
    "type": "options",
    "default": "seconds",
    "description": "Unit of the interval value",
    "options": [
      {
        "name": "Seconds",
        "value": "seconds"
      },
      {
        "name": "Minutes",
        "value": "minutes"
      },
      {
        "name": "Hours",
        "value": "hours"
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383152);
