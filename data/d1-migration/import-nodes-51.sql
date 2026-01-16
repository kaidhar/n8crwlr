-- Node Data Import for Cloudflare D1 (Part 51/525)
-- Generated: 2025-10-03T05:06:09.187Z
-- Nodes 51-51 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.circleCi', 'n8n-nodes-base', 'CircleCI', 'Consume CircleCI API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "pipeline",
    "options": [
      {
        "name": "Pipeline",
        "value": "pipeline"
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
        "description": "Get a pipeline",
        "action": "Get a pipeline"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many pipelines",
        "action": "Get many pipelines"
      },
      {
        "name": "Trigger",
        "value": "trigger",
        "description": "Trigger a pipeline",
        "action": "Trigger a pipeline"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "pipeline"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Provider",
    "name": "vcs",
    "type": "options",
    "default": "",
    "description": "Source control system",
    "options": [
      {
        "name": "Bitbucket",
        "value": "bitbucket"
      },
      {
        "name": "GitHub",
        "value": "github"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "get",
          "getAll",
          "trigger"
        ],
        "resource": [
          "pipeline"
        ]
      }
    }
  },
  {
    "displayName": "Project Slug",
    "name": "projectSlug",
    "type": "string",
    "default": "",
    "description": "Project slug in the form org-name/repo-name",
    "displayOptions": {
      "show": {
        "operation": [
          "get",
          "getAll",
          "trigger"
        ],
        "resource": [
          "pipeline"
        ]
      }
    }
  },
  {
    "displayName": "Pipeline Number",
    "name": "pipelineNumber",
    "type": "number",
    "default": 1,
    "description": "The number of the pipeline",
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "pipeline"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "pipeline"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "pipeline"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 500
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Branch",
        "name": "branch",
        "type": "string",
        "default": "",
        "description": "The name of a vcs branch"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "pipeline"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Branch",
        "name": "branch",
        "type": "string",
        "default": "",
        "description": "The branch where the pipeline ran. The HEAD commit on this branch was used for the pipeline. Note that branch and tag are mutually exclusive."
      },
      {
        "displayName": "Tag",
        "name": "tag",
        "type": "string",
        "default": "",
        "description": "The tag used by the pipeline. The commit that this tag points to was used for the pipeline. Note that branch and tag are mutually exclusive"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "pipeline"
        ],
        "operation": [
          "trigger"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a pipeline"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many pipelines"
  },
  {
    "operation": "trigger",
    "name": "Trigger",
    "description": "Trigger a pipeline"
  }
]', '[
  {
    "name": "circleCiApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
