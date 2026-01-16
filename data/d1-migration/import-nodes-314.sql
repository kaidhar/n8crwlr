-- Node Data Import for Cloudflare D1 (Part 314/525)
-- Generated: 2025-10-03T05:06:10.846Z
-- Nodes 314-314 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.readBinaryFile', 'n8n-nodes-base', 'Read Binary File', 'Reads a binary file from disk', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "File Path",
    "name": "filePath",
    "type": "string",
    "default": "",
    "description": "Path of the file to read",
    "required": true
  },
  {
    "displayName": "Property Name",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary property to which to write the data of the read file",
    "required": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
