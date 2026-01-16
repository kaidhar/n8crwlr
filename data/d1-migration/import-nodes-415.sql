-- Node Data Import for Cloudflare D1 (Part 415/525)
-- Generated: 2025-10-03T05:06:11.720Z
-- Nodes 415-415 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.writeBinaryFile', 'n8n-nodes-base', 'Write Binary File', 'Writes a binary file to disk', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "File Name",
    "name": "fileName",
    "type": "string",
    "default": "",
    "description": "Path to which the file should be written",
    "required": true
  },
  {
    "displayName": "Property Name",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary property which contains the data for the file to be written",
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Append",
        "name": "append",
        "type": "boolean",
        "default": false,
        "description": "Whether to append to an existing file"
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383156);
