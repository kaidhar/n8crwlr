-- Node Data Import for Cloudflare D1 (Part 92/525)
-- Generated: 2025-10-03T05:06:09.409Z
-- Nodes 92-92 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.e2eTest', 'n8n-nodes-base', 'E2E Test', 'Dummy node used for e2e testing', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "remoteOptions",
    "options": [
      {
        "name": "Remote Options",
        "value": "remoteOptions"
      },
      {
        "name": "Resource Locator",
        "value": "resourceLocator"
      },
      {
        "name": "Resource Mapping Component",
        "value": "resourceMapper"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Field ID",
    "name": "fieldId",
    "type": "string",
    "default": ""
  },
  {
    "displayName": "Remote Options Name or ID",
    "name": "remoteOptions",
    "type": "options",
    "default": [],
    "description": "Remote options to load. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "remoteOptions"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "fieldId"
      ],
      "loadOptionsMethod": "getOptions"
    }
  },
  {
    "displayName": "Resource Locator",
    "name": "rlc",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "resourceLocator"
        ]
      }
    }
  },
  {
    "displayName": "Resource Mapping Component",
    "name": "resourceMapper",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "resourceMapper"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "fieldId"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "upsert",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Other Non Important Field",
    "name": "otherField",
    "type": "string",
    "default": ""
  }
]', '[
  {
    "operation": "remoteOptions",
    "name": "Remote Options"
  },
  {
    "operation": "resourceLocator",
    "name": "Resource Locator"
  },
  {
    "operation": "resourceMapper",
    "name": "Resource Mapping Component"
  }
]', '[]', '[
  "main"
]', NULL, 1759383150);
