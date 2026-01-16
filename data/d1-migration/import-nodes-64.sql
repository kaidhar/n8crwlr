-- Node Data Import for Cloudflare D1 (Part 64/525)
-- Generated: 2025-10-03T05:06:09.257Z
-- Nodes 64-64 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.compareDatasets', 'n8n-nodes-base', 'Compare Datasets', 'Compare two inputs for changes', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 1, '2.3', NULL, '[
  {
    "displayName": "Items from different branches are paired together when the fields below match. If paired, the rest of the fields are compared to determine whether the items are the same or different",
    "name": "infoBox",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Fields to Match",
    "name": "mergeByFields",
    "type": "fixedCollection",
    "default": {
      "values": [
        {
          "field1": "",
          "field2": ""
        }
      ]
    },
    "options": [
      {
        "displayName": "Values",
        "name": "values",
        "values": [
          {
            "displayName": "Input A Field",
            "name": "field1",
            "type": "string",
            "default": "",
            "placeholder": "e.g. id",
            "hint": " Enter the field name as text",
            "requiresDataPath": "single"
          },
          {
            "displayName": "Input B Field",
            "name": "field2",
            "type": "string",
            "default": "",
            "placeholder": "e.g. id",
            "hint": " Enter the field name as text",
            "requiresDataPath": "single"
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "When There Are Differences",
    "name": "resolve",
    "type": "options",
    "default": "preferInput2",
    "options": [
      {
        "name": "Use Input A Version",
        "value": "preferInput1"
      },
      {
        "name": "Use Input B Version",
        "value": "preferInput2"
      },
      {
        "name": "Use a Mix of Versions",
        "value": "mix",
        "description": "Output uses different inputs for different fields"
      },
      {
        "name": "Include Both Versions",
        "value": "includeBoth",
        "description": "Output contains all data (but structure more complex)"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1,
          2
        ]
      }
    }
  },
  {
    "displayName": "When There Are Differences",
    "name": "resolve",
    "type": "options",
    "default": "includeBoth",
    "options": [
      {
        "name": "Use Input A Version",
        "value": "preferInput1"
      },
      {
        "name": "Use Input B Version",
        "value": "preferInput2"
      },
      {
        "name": "Use a Mix of Versions",
        "value": "mix",
        "description": "Output uses different inputs for different fields"
      },
      {
        "name": "Include Both Versions",
        "value": "includeBoth",
        "description": "Output contains all data (but structure more complex)"
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          1,
          2
        ]
      }
    }
  },
  {
    "displayName": "Fuzzy Compare",
    "name": "fuzzyCompare",
    "type": "boolean",
    "default": false,
    "description": "Whether to tolerate small type differences when comparing fields. E.g. the number 3 and the string ''3'' are treated as the same.",
    "displayOptions": {
      "hide": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Prefer",
    "name": "preferWhenMix",
    "type": "options",
    "default": "input1",
    "options": [
      {
        "name": "Input A Version",
        "value": "input1"
      },
      {
        "name": "Input B Version",
        "value": "input2"
      }
    ],
    "displayOptions": {
      "show": {
        "resolve": [
          "mix"
        ]
      }
    }
  },
  {
    "displayName": "For Everything Except",
    "name": "exceptWhenMix",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resolve": [
          "mix"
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
        "displayName": "Fields to Skip Comparing",
        "name": "skipFields",
        "type": "string",
        "default": "",
        "placeholder": "e.g. updated_at, updated_by",
        "hint": "Enter the field names as text, separated by commas",
        "description": "Fields that shouldn''t be included when checking whether two items are the same",
        "requiresDataPath": "multiple"
      },
      {
        "displayName": "Fuzzy Compare",
        "name": "fuzzyCompare",
        "type": "boolean",
        "default": false,
        "description": "Whether to tolerate small type differences when comparing fields. E.g. the number 3 and the string ''3'' are treated as the same.",
        "displayOptions": {
          "show": {
            "@version": [
              1
            ]
          }
        }
      },
      {
        "displayName": "Disable Dot Notation",
        "name": "disableDotNotation",
        "type": "boolean",
        "default": false,
        "description": "Whether to disallow referencing child fields using `parent.child` in the field name"
      },
      {
        "displayName": "Multiple Matches",
        "name": "multipleMatches",
        "type": "options",
        "default": "first",
        "options": [
          {
            "name": "Include First Match Only",
            "value": "first",
            "description": "Only ever output a single item per match"
          },
          {
            "name": "Include All Matches",
            "value": "all",
            "description": "Output multiple items if there are multiple matches"
          }
        ]
      }
    ]
  }
]', '[]', '[]', '[
  "main",
  "main",
  "main",
  "main"
]', '[
  "In A only",
  "Same",
  "Different",
  "In B only"
]', 1759383150);
