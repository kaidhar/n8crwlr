-- Node Data Import for Cloudflare D1 (Part 430/525)
-- Generated: 2025-10-03T05:06:11.970Z
-- Nodes 430-430 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.sort', 'n8n-nodes-base', 'Sort', 'Change items order', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "simple",
    "description": "The type of sorting to perform",
    "options": [
      {
        "name": "Simple",
        "value": "simple"
      },
      {
        "name": "Random",
        "value": "random"
      },
      {
        "name": "Code",
        "value": "code"
      }
    ]
  },
  {
    "displayName": "Fields To Sort By",
    "name": "sortFieldsUi",
    "type": "fixedCollection",
    "default": {},
    "description": "The fields of the input items to sort by",
    "options": [
      {
        "displayName": "",
        "name": "sortField",
        "values": [
          {
            "displayName": "Field Name",
            "name": "fieldName",
            "type": "string",
            "required": true,
            "default": "",
            "description": "The field to sort by",
            "placeholder": "e.g. id",
            "hint": " Enter the field name as text",
            "requiresDataPath": "single"
          },
          {
            "displayName": "Order",
            "name": "order",
            "type": "options",
            "options": [
              {
                "name": "Ascending",
                "value": "ascending"
              },
              {
                "name": "Descending",
                "value": "descending"
              }
            ],
            "default": "ascending",
            "description": "The order to sort by"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "type": [
          "simple"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Code",
    "name": "code",
    "type": "string",
    "default": "// The two items to compare are in the variables a and b\n\t// Access the fields in a.json and b.json\n\t// Return -1 if a should go before b\n\t// Return 1 if b should go before a\n\t// Return 0 if there''s no difference\n\n\tfieldName = ''myField'';\n\n\tif (a.json[fieldName] < b.json[fieldName]) {\n\treturn -1;\n\t}\n\tif (a.json[fieldName] > b.json[fieldName]) {\n\treturn 1;\n\t}\n\treturn 0;",
    "description": "Javascript code to determine the order of any two items",
    "displayOptions": {
      "show": {
        "type": [
          "code"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": true,
      "editor": "jsEditor",
      "rows": 10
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
      }
    ],
    "displayOptions": {
      "show": {
        "type": [
          "simple"
        ]
      }
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383156);
