-- Node Data Import for Cloudflare D1 (Part 339/525)
-- Generated: 2025-10-03T05:06:11.004Z
-- Nodes 339-339 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.set', 'n8n-nodes-base', 'Set', 'Add or edit fields on an input item and optionally remove other fields', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '3.4', NULL, '[
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "manual",
    "options": [
      {
        "name": "Manual Mapping",
        "value": "manual",
        "description": "Edit item fields one by one",
        "action": "Edit item fields one by one"
      },
      {
        "name": "JSON",
        "value": "raw",
        "description": "Customize item output with JSON",
        "action": "Customize item output with JSON"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Duplicate Item",
    "name": "duplicateItem",
    "type": "boolean",
    "default": false,
    "description": "Whether this item should be duplicated a set number of times"
  },
  {
    "displayName": "Duplicate Item Count",
    "name": "duplicateCount",
    "type": "number",
    "default": 0,
    "description": "How many times the item should be duplicated, mainly used for testing and debugging",
    "displayOptions": {
      "show": {
        "duplicateItem": [
          true
        ]
      }
    },
    "typeOptions": {
      "minValue": 0
    }
  },
  {
    "displayName": "Item duplication is set in the node settings. This option will be ignored when the workflow runs automatically.",
    "name": "duplicateWarning",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "duplicateItem": [
          true
        ]
      }
    }
  },
  {
    "displayName": "JSON",
    "name": "jsonOutput",
    "type": "json",
    "default": "{\n  \"my_field_1\": \"value\",\n  \"my_field_2\": 1\n}\n",
    "displayOptions": {
      "show": {
        "mode": [
          "raw"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Fields to Set",
    "name": "fields",
    "type": "fixedCollection",
    "default": {},
    "description": "Edit existing fields or add new ones to modify the output data",
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": "",
            "placeholder": "e.g. fieldName",
            "description": "Name of the field to set the value of. Supports dot-notation. Example: data.person[0].name.",
            "requiresDataPath": "single"
          },
          {
            "displayName": "Type",
            "name": "type",
            "type": "options",
            "description": "The field value type",
            "options": [
              {
                "name": "String",
                "value": "stringValue"
              },
              {
                "name": "Number",
                "value": "numberValue"
              },
              {
                "name": "Boolean",
                "value": "booleanValue"
              },
              {
                "name": "Array",
                "value": "arrayValue"
              },
              {
                "name": "Object",
                "value": "objectValue"
              }
            ],
            "default": "stringValue"
          },
          {
            "displayName": "Value",
            "name": "stringValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "show": {
                "type": [
                  "stringValue"
                ]
              }
            },
            "validateType": "string",
            "ignoreValidationDuringExecution": true
          },
          {
            "displayName": "Value",
            "name": "numberValue",
            "type": "string",
            "default": "",
            "displayOptions": {
              "show": {
                "type": [
                  "numberValue"
                ]
              }
            },
            "validateType": "number",
            "ignoreValidationDuringExecution": true
          },
          {
            "displayName": "Value",
            "name": "booleanValue",
            "type": "options",
            "default": "true",
            "options": [
              {
                "name": "True",
                "value": "true"
              },
              {
                "name": "False",
                "value": "false"
              }
            ],
            "displayOptions": {
              "show": {
                "type": [
                  "booleanValue"
                ]
              }
            },
            "validateType": "boolean",
            "ignoreValidationDuringExecution": true
          },
          {
            "displayName": "Value",
            "name": "arrayValue",
            "type": "string",
            "default": "",
            "placeholder": "e.g. [ arrayItem1, arrayItem2, arrayItem3 ]",
            "displayOptions": {
              "show": {
                "type": [
                  "arrayValue"
                ]
              }
            },
            "validateType": "array",
            "ignoreValidationDuringExecution": true
          },
          {
            "displayName": "Value",
            "name": "objectValue",
            "type": "json",
            "default": "={}",
            "typeOptions": {
              "rows": 2
            },
            "displayOptions": {
              "show": {
                "type": [
                  "objectValue"
                ]
              }
            },
            "validateType": "object",
            "ignoreValidationDuringExecution": true
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          3,
          3.1,
          3.2
        ],
        "mode": [
          "manual"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "sortable": true
    }
  },
  {
    "displayName": "Fields to Set",
    "name": "assignments",
    "type": "assignmentCollection",
    "default": {},
    "displayOptions": {
      "hide": {
        "@version": [
          3,
          3.1,
          3.2
        ]
      },
      "show": {
        "mode": [
          "manual"
        ]
      }
    }
  },
  {
    "displayName": "Include in Output",
    "name": "include",
    "type": "options",
    "default": "all",
    "description": "How to select the fields you want to include in your output items",
    "options": [
      {
        "name": "All Input Fields",
        "value": "all",
        "description": "Also include all unchanged fields from the input"
      },
      {
        "name": "No Input Fields",
        "value": "none",
        "description": "Include only the fields specified above"
      },
      {
        "name": "Selected Input Fields",
        "value": "selected",
        "description": "Also include the fields listed in the parameter “Fields to Include”"
      },
      {
        "name": "All Input Fields Except",
        "value": "except",
        "description": "Exclude the fields listed in the parameter “Fields to Exclude”"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          3,
          3.1,
          3.2
        ]
      }
    }
  },
  {
    "displayName": "Include Other Input Fields",
    "name": "includeOtherFields",
    "type": "boolean",
    "default": false,
    "description": "Whether to pass to the output all the input fields (along with the fields set in ''Fields to Set'')",
    "displayOptions": {
      "hide": {
        "@version": [
          3,
          3.1,
          3.2
        ]
      }
    }
  },
  {
    "displayName": "Input Fields to Include",
    "name": "include",
    "type": "options",
    "default": "all",
    "description": "How to select the fields you want to include in your output items",
    "options": [
      {
        "name": "All",
        "value": "all",
        "description": "Also include all unchanged fields from the input"
      },
      {
        "name": "Selected",
        "value": "selected",
        "description": "Also include the fields listed in the parameter “Fields to Include”"
      },
      {
        "name": "All Except",
        "value": "except",
        "description": "Exclude the fields listed in the parameter “Fields to Exclude”"
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          3,
          3.1,
          3.2
        ],
        "/includeOtherFields": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Fields to Include",
    "name": "includeFields",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the field names you want to include in the output. You can drag the selected fields from the input panel.",
    "displayOptions": {
      "show": {
        "include": [
          "selected"
        ],
        "@version": [
          3,
          3.1,
          3.2
        ]
      }
    }
  },
  {
    "displayName": "Fields to Exclude",
    "name": "excludeFields",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the field names you want to exclude from the output. You can drag the selected fields from the input panel.",
    "displayOptions": {
      "show": {
        "include": [
          "except"
        ],
        "@version": [
          3,
          3.1,
          3.2
        ]
      }
    }
  },
  {
    "displayName": "Fields to Include",
    "name": "includeFields",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the field names you want to include in the output. You can drag the selected fields from the input panel.",
    "displayOptions": {
      "show": {
        "include": [
          "selected"
        ],
        "/includeOtherFields": [
          true
        ]
      },
      "hide": {
        "@version": [
          3,
          3.1,
          3.2
        ]
      }
    }
  },
  {
    "displayName": "Fields to Exclude",
    "name": "excludeFields",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of the field names you want to exclude from the output. You can drag the selected fields from the input panel.",
    "displayOptions": {
      "show": {
        "include": [
          "except"
        ],
        "/includeOtherFields": [
          true
        ]
      },
      "hide": {
        "@version": [
          3,
          3.1,
          3.2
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
        "displayName": "Include Binary File",
        "name": "includeBinary",
        "type": "boolean",
        "default": true,
        "displayOptions": {
          "hide": {
            "@version": [
              {
                "_cnd": {
                  "gte": 3.4
                }
              }
            ]
          }
        },
        "description": "Whether binary data should be included if present in the input item"
      },
      {
        "displayName": "Strip Binary Data",
        "name": "stripBinary",
        "type": "boolean",
        "default": true,
        "description": "Whether binary data should be stripped from the input item. Only applies when \"Include Other Input Fields\" is enabled.",
        "displayOptions": {
          "show": {
            "@version": [
              {
                "_cnd": {
                  "gte": 3.4
                }
              }
            ],
            "/includeOtherFields": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Ignore Type Conversion Errors",
        "name": "ignoreConversionErrors",
        "type": "boolean",
        "default": false,
        "description": "Whether to ignore field type errors and apply a less strict type conversion",
        "displayOptions": {
          "show": {
            "/mode": [
              "manual"
            ]
          }
        }
      },
      {
        "displayName": "Support Dot Notation",
        "name": "dotNotation",
        "type": "boolean",
        "default": true,
        "description": "By default, dot-notation is used in property names. This means that \"a.b\" will set the property \"b\" underneath \"a\" so { \"a\": { \"b\": value} }. If that is not intended this can be deactivated, it will then set { \"a.b\": value } instead."
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
