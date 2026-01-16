-- Node Data Import for Cloudflare D1 (Part 315/525)
-- Generated: 2025-10-03T05:06:10.853Z
-- Nodes 315-315 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.readBinaryFiles', 'n8n-nodes-base', 'Read Binary Files', 'Reads binary files from disk', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "File Selector",
    "name": "fileSelector",
    "type": "string",
    "default": "",
    "description": "Pattern for files to read",
    "required": true
  },
  {
    "displayName": "Property Name",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary property to which to write the data of the read files",
    "required": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
