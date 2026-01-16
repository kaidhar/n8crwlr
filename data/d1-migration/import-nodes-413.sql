-- Node Data Import for Cloudflare D1 (Part 413/525)
-- Generated: 2025-10-03T05:06:11.689Z
-- Nodes 413-413 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.workableTrigger', 'n8n-nodes-base', 'Workable Trigger', 'Starts the workflow when Workable events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Trigger On",
    "name": "triggerOn",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Candidate Created",
        "value": "candidateCreated"
      },
      {
        "name": "Candidate Moved",
        "value": "candidateMoved"
      }
    ],
    "required": true
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Job Name or ID",
        "name": "job",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getJobs"
        },
        "default": "",
        "description": "Get notifications only for one job. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Stage Name or ID",
        "name": "stage",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getStages"
        },
        "default": "",
        "description": "Get notifications for specific stages. e.g. ''hired''. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ]
  }
]', '[]', '[
  {
    "name": "workableApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
