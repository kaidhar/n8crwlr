-- Node Data Import for Cloudflare D1 (Part 270/525)
-- Generated: 2025-10-03T05:06:10.520Z
-- Nodes 270-270 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.stickyNote', 'n8n-nodes-base', 'Sticky Note', 'Make your workflow easier to understand', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Content",
    "name": "content",
    "type": "string",
    "default": "## I''m a note \n**Double click** to edit me. [Guide](https://docs.n8n.io/workflows/sticky-notes/)"
  },
  {
    "displayName": "Height",
    "name": "height",
    "type": "number",
    "default": 160,
    "required": true
  },
  {
    "displayName": "Width",
    "name": "width",
    "type": "number",
    "default": 240,
    "required": true
  },
  {
    "displayName": "Color",
    "name": "color",
    "type": "number",
    "default": 1,
    "required": true
  }
]', '[]', '[]', '[]', NULL, 1759383153);
