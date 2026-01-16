-- Node Data Import for Cloudflare D1 (Part 505/525)
-- Generated: 2025-10-03T05:06:12.580Z
-- Nodes 505-505 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.manualChatTrigger', '@n8n/n8n-nodes-langchain', 'Manual Chat Trigger', 'Runs the flow on new manual chat message', 'trigger', 'programmatic', 1, 1, NULL, 1, 0, 1, '1.1', NULL, '[
  {
    "displayName": "This node is where a manual chat workflow execution starts. To make one, go back to the canvas and click ‘Chat’",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Chat and execute workflow",
    "name": "openChat",
    "type": "button",
    "default": "",
    "typeOptions": {
      "buttonConfig": {
        "action": "openChat"
      }
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383157);
