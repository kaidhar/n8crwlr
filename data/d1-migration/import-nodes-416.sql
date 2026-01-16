-- Node Data Import for Cloudflare D1 (Part 416/525)
-- Generated: 2025-10-03T05:06:11.727Z
-- Nodes 416-416 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.wufooTrigger', 'n8n-nodes-base', 'Wufoo Trigger', 'Handle Wufoo events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Forms Name or ID",
    "name": "form",
    "type": "options",
    "default": "",
    "description": "The form upon which will trigger this node when a new entry is made. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getForms"
    }
  },
  {
    "displayName": "Only Answers",
    "name": "onlyAnswers",
    "type": "boolean",
    "default": true,
    "description": "Whether to return only the answers of the form and not any of the other data"
  }
]', '[]', '[
  {
    "name": "wufooApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
