-- Node Data Import for Cloudflare D1 (Part 426/525)
-- Generated: 2025-10-03T05:06:11.888Z
-- Nodes 426-426 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.aggregate', 'n8n-nodes-base', 'Aggregate', 'Combine a field from many items into a list in a single item', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Aggregate",
    "name": "aggregate",
    "type": "options",
    "default": "aggregateIndividualFields",
    "options": [
      {
        "name": "Individual Fields",
        "value": "aggregateIndividualFields"
      },
      {
        "name": "All Item Data (Into a Single List)",
        "value": "aggregateAllItemData"
      }
    ]
  },
  {
    "displayName": "Fields To Aggregate",
    "name": "fieldsToAggregate",
    "type": "fixedCollection",
    "default": {
      "fieldToAggregate": [
        {
          "fieldToAggregate": "",
          "renameField": false
        }
      ]
    },
    "options": [
      {
        "displayName": "",
        "name": "fieldToAggregate",
        "values": [
          {
            "displayName": "Input Field Name",
            "name": "fieldToAggregate",
            "type": "string",
            "default": "",
            "description": "The name of a field in the input items to aggregate together",
            "placeholder": "e.g. id",
            "hint": " Enter the field name as text",
            "requiresDataPath": "single"
          },
          {
            "displayName": "Rename Field",
            "name": "renameField",
            "type": "boolean",
            "default": false,
            "description": "Whether to give the field a different name in the output"
          },
          {
            "displayName": "Output Field Name",
            "name": "outputFieldName",
            "displayOptions": {
              "show": {
                "renameField": [
                  true
                ]
              }
            },
            "type": "string",
            "default": "",
            "description": "The name of the field to put the aggregated data in. Leave blank to use the input field name.",
            "requiresDataPath": "single"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "aggregate": [
          "aggregateIndividualFields"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Put Output in Field",
    "name": "destinationFieldName",
    "type": "string",
    "default": "data",
    "description": "The name of the output field to put the data in",
    "displayOptions": {
      "show": {
        "aggregate": [
          "aggregateAllItemData"
        ]
      }
    }
  },
  {
    "displayName": "Include",
    "name": "include",
    "type": "options",
    "default": "allFields",
    "options": [
      {
        "name": "All Fields",
        "value": "allFields"
      },
      {
        "name": "Specified Fields",
        "value": "specifiedFields"
      },
      {
        "name": "All Fields Except",
        "value": "allFieldsExcept"
      }
    ],
    "displayOptions": {
      "show": {
        "aggregate": [
          "aggregateAllItemData"
        ]
      }
    }
  },
  {
    "displayName": "Fields To Exclude",
    "name": "fieldsToExclude",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "aggregate": [
          "aggregateAllItemData"
        ],
        "include": [
          "allFieldsExcept"
        ]
      }
    }
  },
  {
    "displayName": "Fields To Include",
    "name": "fieldsToInclude",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "aggregate": [
          "aggregateAllItemData"
        ],
        "include": [
          "specifiedFields"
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
        "description": "Whether to disallow referencing child fields using `parent.child` in the field name",
        "displayOptions": {
          "hide": {
            "/aggregate": [
              "aggregateAllItemData"
            ]
          }
        }
      },
      {
        "displayName": "Merge Lists",
        "name": "mergeLists",
        "type": "boolean",
        "default": false,
        "description": "Whether to merge the output into a single flat list (rather than a list of lists), if the field to aggregate is a list",
        "displayOptions": {
          "hide": {
            "/aggregate": [
              "aggregateAllItemData"
            ]
          }
        }
      },
      {
        "displayName": "Include Binaries",
        "name": "includeBinaries",
        "type": "boolean",
        "default": false,
        "description": "Whether to include the binary data in the new item"
      },
      {
        "displayName": "Keep Only Unique Binaries",
        "name": "keepOnlyUnique",
        "type": "boolean",
        "default": false,
        "description": "Whether to keep only unique binaries by comparing mime types, file types, file sizes and file extensions",
        "displayOptions": {
          "show": {
            "includeBinaries": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Keep Missing And Null Values",
        "name": "keepMissing",
        "type": "boolean",
        "default": false,
        "description": "Whether to add a null entry to the aggregated list when there is a missing or null value",
        "displayOptions": {
          "hide": {
            "/aggregate": [
              "aggregateAllItemData"
            ]
          }
        }
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383156);
