-- Node Data Import for Cloudflare D1 (Part 184/525)
-- Generated: 2025-10-03T05:06:10.012Z
-- Nodes 184-184 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.if', 'n8n-nodes-base', 'If', 'Route items to different branches (true/false)', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 1, '2.2', NULL, '[
  {
    "displayName": "Conditions",
    "name": "conditions",
    "type": "filter",
    "default": {},
    "typeOptions": {
      "filter": {
        "caseSensitive": "={{!$parameter.options.ignoreCase}}",
        "typeValidation": "={{ ($nodeVersion < 2.1 ? $parameter.options.looseTypeValidation :  $parameter.looseTypeValidation) ? \"loose\" : \"strict\" }}",
        "version": "={{ $nodeVersion >= 2.2 ? 2 : 1 }}"
      }
    }
  },
  {
    "displayName": "Convert types where required",
    "name": "looseTypeValidation",
    "type": "boolean",
    "default": false,
    "description": "If the type of an expression doesn''t match the type of the comparison, n8n will try to cast the expression to the required type. E.g. for booleans <code>\"false\"</code> or <code>0</code> will be cast to <code>false</code>",
    "displayOptions": {
      "show": {
        "@version": [
          {
            "_cnd": {
              "gte": 2.1
            }
          }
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
        "displayName": "Ignore Case",
        "description": "Whether to ignore letter case when evaluating conditions",
        "name": "ignoreCase",
        "type": "boolean",
        "default": true
      },
      {
        "displayName": "Convert types where required",
        "description": "If the type of an expression doesn''t match the type of the comparison, n8n will try to cast the expression to the required type. E.g. for booleans <code>\"false\"</code> or <code>0</code> will be cast to <code>false</code>",
        "name": "looseTypeValidation",
        "type": "boolean",
        "default": true,
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "lt": 2.1
                }
              }
            ]
          }
        }
      }
    ]
  }
]', '[]', '[]', '[
  "main",
  "main"
]', '[
  "true",
  "false"
]', 1759383152);
