-- Node Data Import for Cloudflare D1 (Part 40/525)
-- Generated: 2025-10-03T05:06:09.121Z
-- Nodes 40-40 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.bitbucketTrigger', 'n8n-nodes-base', 'Bitbucket Trigger', 'Handle Bitbucket events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "workspace",
    "options": [
      {
        "name": "Repository",
        "value": "repository"
      },
      {
        "name": "Workspace",
        "value": "workspace"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Workspace Name or ID",
    "name": "workspace",
    "type": "options",
    "default": "",
    "description": "The repository of which to listen to the events. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workspace",
          "repository"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getWorkspaces"
    }
  },
  {
    "displayName": "Event Names or IDs",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "The events to listen to. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "workspace"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getWorkspaceEvents"
    }
  },
  {
    "displayName": "Repository Name or ID",
    "name": "repository",
    "type": "options",
    "default": "",
    "description": "The repository of which to listen to the events. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "repository"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getRepositories",
      "loadOptionsDependsOn": [
        "workspace"
      ]
    }
  },
  {
    "displayName": "Event Names or IDs",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "The events to listen to. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "repository"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getRepositoriesEvents"
    }
  }
]', '[]', '[
  {
    "name": "bitbucketApi",
    "required": true,
    "testedBy": "bitbucketApiTest"
  }
]', '[
  "main"
]', NULL, 1759383149);
