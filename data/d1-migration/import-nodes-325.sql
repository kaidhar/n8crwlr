-- Node Data Import for Cloudflare D1 (Part 325/525)
-- Generated: 2025-10-03T05:06:10.917Z
-- Nodes 325-325 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.rundeck', 'n8n-nodes-base', 'Rundeck', 'Manage Rundeck API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "job",
    "options": [
      {
        "name": "Job",
        "value": "job"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "execute",
    "options": [
      {
        "name": "Execute",
        "value": "execute",
        "description": "Execute a job",
        "action": "Execute a job"
      },
      {
        "name": "Get Metadata",
        "value": "getMetadata",
        "description": "Get metadata of a job",
        "action": "Get metadata of a job"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Job ID",
    "name": "jobid",
    "type": "string",
    "default": "",
    "description": "The job ID to execute",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "execute"
        ],
        "resource": [
          "job"
        ]
      }
    }
  },
  {
    "displayName": "Arguments",
    "name": "arguments",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "arguments",
        "displayName": "Arguments",
        "values": [
          {
            "displayName": "Name",
            "name": "name",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "execute"
        ],
        "resource": [
          "job"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Filter",
    "name": "filter",
    "type": "string",
    "default": "",
    "description": "Filter Rundeck nodes by name",
    "displayOptions": {
      "show": {
        "operation": [
          "execute"
        ],
        "resource": [
          "job"
        ]
      }
    }
  },
  {
    "displayName": "Job ID",
    "name": "jobid",
    "type": "string",
    "default": "",
    "description": "The job ID to get metadata off",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getMetadata"
        ],
        "resource": [
          "job"
        ]
      }
    }
  }
]', '[
  {
    "operation": "execute",
    "name": "Execute",
    "description": "Execute a job"
  },
  {
    "operation": "getMetadata",
    "name": "Get Metadata",
    "description": "Get metadata of a job"
  }
]', '[
  {
    "name": "rundeckApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
