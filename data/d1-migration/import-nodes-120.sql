-- Node Data Import for Cloudflare D1 (Part 120/525)
-- Generated: 2025-10-03T05:06:09.587Z
-- Nodes 120-120 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.formIoTrigger', 'n8n-nodes-base', 'Form.io Trigger', 'Handle form.io events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Project Name or ID",
    "name": "projectId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getProjects"
    }
  },
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsDependsOn": [
        "projectId"
      ],
      "loadOptionsMethod": "getForms"
    }
  },
  {
    "displayName": "Trigger Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Submission Created",
        "value": "create"
      },
      {
        "name": "Submission Updated",
        "value": "update"
      }
    ],
    "required": true
  },
  {
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data"
  }
]', '[]', '[
  {
    "name": "formIoApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
