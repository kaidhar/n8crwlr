-- Node Data Import for Cloudflare D1 (Part 495/525)
-- Generated: 2025-10-03T05:06:12.518Z
-- Nodes 495-495 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.toolCalculator', '@n8n/n8n-nodes-langchain', 'Calculator', 'Make it easier for AI agents to perform arithmetic', 'transform', 'programmatic', 1, 1, 'ai_tool', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node must be connected to an AI agent. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  }
]', '[]', '[]', '[
  "ai_tool"
]', '[
  "Tool"
]', 1759383157);
