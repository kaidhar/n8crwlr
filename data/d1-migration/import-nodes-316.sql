-- Node Data Import for Cloudflare D1 (Part 316/525)
-- Generated: 2025-10-03T05:06:10.860Z
-- Nodes 316-316 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.readPDF', 'n8n-nodes-base', 'Read PDF', 'Reads a PDF and extracts its content', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary property from which to read the PDF file",
    "required": true
  },
  {
    "displayName": "Encrypted",
    "name": "encrypted",
    "type": "boolean",
    "default": false,
    "required": true
  },
  {
    "displayName": "Password",
    "name": "password",
    "type": "string",
    "default": "",
    "description": "Password to decrypt the PDF file with",
    "displayOptions": {
      "show": {
        "encrypted": [
          true
        ]
      }
    },
    "typeOptions": {
      "password": true
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
