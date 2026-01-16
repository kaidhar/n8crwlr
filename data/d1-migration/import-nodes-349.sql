-- Node Data Import for Cloudflare D1 (Part 349/525)
-- Generated: 2025-10-03T05:06:11.107Z
-- Nodes 349-349 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.splitInBatches', 'n8n-nodes-base', 'Split In Batches', 'Split data into batches and iterate over each batch', 'organization', 'programmatic', 1, 0, NULL, 0, 0, 1, '3', NULL, '[
  {
    "displayName": "You may not need this node — n8n nodes automatically run once for each input item. <a href=\"https://docs.n8n.io/getting-started/key-concepts/looping.html#using-loops-in-n8n\" target=\"_blank\">More info</a>",
    "name": "splitInBatchesNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Batch Size",
    "name": "batchSize",
    "type": "number",
    "default": 1,
    "description": "The number of items to return with each call",
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Reset",
        "name": "reset",
        "type": "boolean",
        "default": false,
        "description": "Whether the node starts again from the beginning of the input items. This will treat incoming data as a new set rather than continuing with the previous items."
      }
    ]
  }
]', '[]', '[]', '[
  "main",
  "main"
]', '[
  "done",
  "loop"
]', 1759383155);
