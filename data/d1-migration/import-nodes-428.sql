-- Node Data Import for Cloudflare D1 (Part 428/525)
-- Generated: 2025-10-03T05:06:11.936Z
-- Nodes 428-428 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.removeDuplicates', 'n8n-nodes-base', 'Remove Duplicates', 'Delete items with matching field values', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "removeDuplicateInputItems",
    "options": [
      {
        "name": "Remove Items Repeated Within Current Input",
        "value": "removeDuplicateInputItems",
        "description": "Remove duplicates from incoming items",
        "action": "Remove items repeated within current input"
      },
      {
        "name": "Remove Items Processed in Previous Executions",
        "value": "removeItemsSeenInPreviousExecutions",
        "description": "Deduplicate items already seen in previous executions",
        "action": "Remove items processed in previous executions"
      },
      {
        "name": "Clear Deduplication History",
        "value": "clearDeduplicationHistory",
        "description": "Wipe the store of previous items",
        "action": "Clear deduplication history"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Compare",
    "name": "compare",
    "type": "options",
    "default": "allFields",
    "description": "The fields of the input items to compare to see if they are the same",
    "options": [
      {
        "name": "All Fields",
        "value": "allFields"
      },
      {
        "name": "All Fields Except",
        "value": "allFieldsExcept"
      },
      {
        "name": "Selected Fields",
        "value": "selectedFields"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "removeDuplicateInputItems"
        ]
      }
    }
  },
  {
    "displayName": "Fields To Exclude",
    "name": "fieldsToExclude",
    "type": "string",
    "default": "",
    "description": "Fields in the input to exclude from the comparison",
    "displayOptions": {
      "show": {
        "compare": [
          "allFieldsExcept"
        ]
      }
    }
  },
  {
    "displayName": "Fields To Compare",
    "name": "fieldsToCompare",
    "type": "string",
    "default": "",
    "description": "Fields in the input to add to the comparison",
    "displayOptions": {
      "show": {
        "compare": [
          "selectedFields"
        ]
      }
    }
  },
  {
    "displayName": "Keep Items Where",
    "name": "logic",
    "type": "options",
    "default": "removeItemsWithAlreadySeenKeyValues",
    "description": "How to select input items to remove by comparing them with key values previously processed",
    "options": [
      {
        "name": "Value Is New",
        "value": "removeItemsWithAlreadySeenKeyValues",
        "description": "Remove all input items with values matching those already processed"
      },
      {
        "name": "Value Is Higher than Any Previous Value",
        "value": "removeItemsUpToStoredIncrementalKey",
        "description": "Works with incremental values, removes all input items with values up to the stored value"
      },
      {
        "name": "Value Is a Date Later than Any Previous Date",
        "value": "removeItemsUpToStoredDate",
        "description": "Works with date values, removes all input items with values up to the stored date"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "removeItemsSeenInPreviousExecutions"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Value to Dedupe On",
    "name": "dedupeValue",
    "type": "string",
    "default": "",
    "description": "Use an input field (or a combination of fields) that has a unique ID value",
    "required": true,
    "displayOptions": {
      "show": {
        "logic": [
          "removeItemsWithAlreadySeenKeyValues"
        ],
        "/operation": [
          "removeItemsSeenInPreviousExecutions"
        ]
      }
    }
  },
  {
    "displayName": "Value to Dedupe On",
    "name": "incrementalDedupeValue",
    "type": "number",
    "default": "",
    "description": "Use an input field (or a combination of fields) that has an incremental value",
    "displayOptions": {
      "show": {
        "logic": [
          "removeItemsUpToStoredIncrementalKey"
        ],
        "/operation": [
          "removeItemsSeenInPreviousExecutions"
        ]
      }
    }
  },
  {
    "displayName": "Value to Dedupe On",
    "name": "dateDedupeValue",
    "type": "dateTime",
    "default": "",
    "description": "Use an input field that has a date value in ISO format",
    "displayOptions": {
      "show": {
        "logic": [
          "removeItemsUpToStoredDate"
        ],
        "/operation": [
          "removeItemsSeenInPreviousExecutions"
        ]
      }
    }
  },
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "cleanDatabase",
    "description": "How you want to modify the key values stored on the database. None of these modes removes input items.",
    "options": [
      {
        "name": "Clean Database",
        "value": "cleanDatabase",
        "description": "Clear all values stored for a key in the database"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "clearDeduplicationHistory"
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
        "displayOptions": {
          "show": {
            "/operation": [
              "removeDuplicateInputItems"
            ]
          },
          "hide": {
            "/compare": [
              "allFields"
            ]
          }
        },
        "description": "Whether to disallow referencing child fields using `parent.child` in the field name"
      },
      {
        "displayName": "Remove Other Fields",
        "name": "removeOtherFields",
        "type": "boolean",
        "default": false,
        "displayOptions": {
          "show": {
            "/operation": [
              "removeDuplicateInputItems"
            ]
          },
          "hide": {
            "/compare": [
              "allFields"
            ]
          }
        },
        "description": "Whether to remove any fields that are not being compared. If disabled, will keep the values from the first of the duplicates."
      },
      {
        "displayName": "Scope",
        "name": "scope",
        "type": "options",
        "default": "node",
        "displayOptions": {
          "show": {
            "/operation": [
              "clearDeduplicationHistory",
              "removeItemsSeenInPreviousExecutions"
            ]
          }
        },
        "description": "If set to ‘workflow,’ key values will be shared across all nodes in the workflow. If set to ‘node,’ key values will be specific to this node.",
        "options": [
          {
            "name": "Workflow",
            "value": "workflow",
            "description": "Deduplication info will be shared by all the nodes in the workflow"
          },
          {
            "name": "Node",
            "value": "node",
            "description": "Deduplication info will be stored only for this node"
          }
        ]
      },
      {
        "displayName": "History Size",
        "name": "historySize",
        "type": "number",
        "default": 10000,
        "hint": "The max number of past items to store for deduplication",
        "displayOptions": {
          "show": {
            "/logic": [
              "removeItemsWithAlreadySeenKeyValues"
            ],
            "/operation": [
              "removeItemsSeenInPreviousExecutions"
            ]
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "removeDuplicateInputItems",
          "removeItemsSeenInPreviousExecutions",
          "clearDeduplicationHistory"
        ]
      }
    }
  }
]', '[
  {
    "operation": "removeDuplicateInputItems",
    "name": "Remove Items Repeated Within Current Input",
    "description": "Remove duplicates from incoming items"
  },
  {
    "operation": "removeItemsSeenInPreviousExecutions",
    "name": "Remove Items Processed in Previous Executions",
    "description": "Deduplicate items already seen in previous executions"
  },
  {
    "operation": "clearDeduplicationHistory",
    "name": "Clear Deduplication History",
    "description": "Wipe the store of previous items"
  }
]', '[]', '[
  "main"
]', '[
  "Kept",
  "Discarded"
]', 1759383156);
