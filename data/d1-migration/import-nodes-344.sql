-- Node Data Import for Cloudflare D1 (Part 344/525)
-- Generated: 2025-10-03T05:06:11.077Z
-- Nodes 344-344 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.simulateTrigger', 'n8n-nodes-base', 'Simulate Trigger', 'Simulate a trigger node', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Icon to Display on Canvas",
    "name": "icon",
    "type": "options",
    "default": "n8n-nodes-base.manualTrigger",
    "description": "Select a type of node to show corresponding icon",
    "typeOptions": {
      "loadOptionsMethod": "getNodeTypes"
    }
  },
  {
    "displayName": "Subtitle",
    "name": "subtitle",
    "type": "string",
    "default": ""
  },
  {
    "displayName": "Output (JSON)",
    "name": "jsonOutput",
    "type": "json",
    "default": "[\n  {\n  \"my_field_1\": \"value\",\n  \"my_field_2\": 1\n  }\n]",
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Execution Duration (MS)",
    "name": "executionDuration",
    "type": "number",
    "default": 150,
    "description": "Execution duration in milliseconds",
    "typeOptions": {
      "minValue": 0
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383155);
