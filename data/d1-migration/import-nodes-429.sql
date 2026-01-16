-- Node Data Import for Cloudflare D1 (Part 429/525)
-- Generated: 2025-10-03T05:06:11.949Z
-- Nodes 429-429 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.splitOut', 'n8n-nodes-base', 'Split Out', 'Turn a list inside item(s) into separate items', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Fields To Split Out",
    "name": "fieldToSplitOut",
    "type": "string",
    "default": "",
    "description": "The name of the input fields to break out into separate items. Separate multiple field names by commas. For binary data, use $binary.",
    "required": true
  },
  {
    "displayName": "Include",
    "name": "include",
    "type": "options",
    "default": "noOtherFields",
    "description": "Whether to copy any other fields into the new items",
    "options": [
      {
        "name": "No Other Fields",
        "value": "noOtherFields"
      },
      {
        "name": "All Other Fields",
        "value": "allOtherFields"
      },
      {
        "name": "Selected Other Fields",
        "value": "selectedOtherFields"
      }
    ]
  },
  {
    "displayName": "Fields To Include",
    "name": "fieldsToInclude",
    "type": "string",
    "default": "",
    "description": "Fields in the input items to aggregate together",
    "displayOptions": {
      "show": {
        "include": [
          "selectedOtherFields"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Disable Dot Notation",
        "name": "disableDotNotation",
        "type": "boolean",
        "default": false,
        "description": "Whether to disallow referencing child fields using `parent.child` in the field name"
      },
      {
        "displayName": "Destination Field Name",
        "name": "destinationFieldName",
        "type": "string",
        "requiresDataPath": "multiple",
        "default": "",
        "description": "The field in the output under which to put the split field contents"
      },
      {
        "displayName": "Include Binary",
        "name": "includeBinary",
        "type": "boolean",
        "default": false,
        "description": "Whether to include the binary data in the new items"
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383156);
