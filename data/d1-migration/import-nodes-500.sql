-- Node Data Import for Cloudflare D1 (Part 500/525)
-- Generated: 2025-10-03T05:06:12.550Z
-- Nodes 500-500 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolThink', '@n8n/n8n-nodes-langchain', 'Think Tool', 'Invite the AI agent to do some thinking', 'transform', 'programmatic', 1, 1, 'ai_tool', 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Think Tool Description",
    "name": "description",
    "type": "string",
    "default": "Use the tool to think about something. It will not obtain new information or change the database, but just append the thought to the log. Use it when complex reasoning or some cache memory is needed.",
    "description": "The thinking tool''s description",
    "required": true,
    "typeOptions": {
      "rows": 3
    }
  }
]', '[]', '[]', '[
  "ai_tool"
]', '[
  "Tool"
]', 1759383157);
