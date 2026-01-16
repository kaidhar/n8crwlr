-- Node Data Import for Cloudflare D1 (Part 285/525)
-- Generated: 2025-10-03T05:06:10.642Z
-- Nodes 285-285 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.oura', 'n8n-nodes-base', 'Oura', 'Consume Oura API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "summary",
    "options": [
      {
        "name": "Profile",
        "value": "profile"
      },
      {
        "name": "Summary",
        "value": "summary"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get the user''s personal information",
        "action": "Get a profile"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "profile"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getSleep",
    "options": [
      {
        "name": "Get Activity Summary",
        "value": "getActivity",
        "description": "Get the user''s activity summary",
        "action": "Get activity summary"
      },
      {
        "name": "Get Readiness Summary",
        "value": "getReadiness",
        "description": "Get the user''s readiness summary",
        "action": "Get readiness summary"
      },
      {
        "name": "Get Sleep Periods",
        "value": "getSleep",
        "description": "Get the user''s sleep summary",
        "action": "Get sleep summary"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "summary"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "resource": [
          "summary"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 5,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "summary"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 10
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "End Date",
        "name": "end",
        "type": "dateTime",
        "default": "",
        "description": "End date for the summary retrieval. If omitted, it defaults to the current day."
      },
      {
        "displayName": "Start Date",
        "name": "start",
        "type": "dateTime",
        "default": "",
        "description": "Start date for the summary retrieval. If omitted, it defaults to a week ago."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "summary"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get the user''s personal information"
  }
]', '[
  {
    "name": "ouraApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
