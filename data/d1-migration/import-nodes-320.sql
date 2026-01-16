-- Node Data Import for Cloudflare D1 (Part 320/525)
-- Generated: 2025-10-03T05:06:10.882Z
-- Nodes 320-320 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.renameKeys', 'n8n-nodes-base', 'Rename Keys', 'Update item field names', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Keys",
    "name": "keys",
    "type": "fixedCollection",
    "default": {},
    "description": "Adds a key which should be renamed",
    "options": [
      {
        "displayName": "Key",
        "name": "key",
        "values": [
          {
            "displayName": "Current Key Name",
            "name": "currentKey",
            "type": "string",
            "default": "",
            "placeholder": "currentKey",
            "requiresDataPath": "single",
            "description": "The current name of the key. It is also possible to define deep keys by using dot-notation like for example: \"level1.level2.currentKey\"."
          },
          {
            "displayName": "New Key Name",
            "name": "newKey",
            "type": "string",
            "default": "",
            "placeholder": "newKey",
            "description": "The name the key should be renamed to. It is also possible to define deep keys by using dot-notation like for example: \"level1.level2.newKey\"."
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true,
      "sortable": true
    }
  },
  {
    "displayName": "Additional Options",
    "name": "additionalOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Regex",
        "name": "regexReplacement",
        "placeholder": "Add new regular expression",
        "description": "Adds a regular expression",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true,
          "sortable": true
        },
        "default": {},
        "options": [
          {
            "displayName": "Replacement",
            "name": "replacements",
            "values": [
              {
                "displayName": "Be aware that by using regular expression previously renamed keys can be affected",
                "name": "regExNotice",
                "type": "notice",
                "default": ""
              },
              {
                "displayName": "Regular Expression",
                "name": "searchRegex",
                "type": "string",
                "default": "",
                "placeholder": "e.g. [N-n]ame",
                "description": "Regex to match the key name",
                "hint": "Learn more and test RegEx <a href=\"https://regex101.com/\">here</a>"
              },
              {
                "displayName": "Replace With",
                "name": "replaceRegex",
                "type": "string",
                "default": "",
                "placeholder": "replacedName",
                "description": "The name the key/s should be renamed to. It''s possible to use regex captures e.g. $1, $2, ..."
              },
              {
                "displayName": "Options",
                "name": "options",
                "type": "collection",
                "default": {},
                "placeholder": "Add Regex Option",
                "options": [
                  {
                    "displayName": "Case Insensitive",
                    "name": "caseInsensitive",
                    "type": "boolean",
                    "description": "Whether to use case insensitive match",
                    "default": false
                  },
                  {
                    "displayName": "Max Depth",
                    "name": "depth",
                    "type": "number",
                    "default": -1,
                    "description": "Maximum depth to replace keys",
                    "hint": "Specify number for depth level (-1 for unlimited, 0 for top level only)"
                  }
                ]
              }
            ]
          }
        ]
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
