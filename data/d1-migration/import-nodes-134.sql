-- Node Data Import for Cloudflare D1 (Part 134/525)
-- Generated: 2025-10-03T05:06:09.700Z
-- Nodes 134-134 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.gitlabTrigger', 'n8n-nodes-base', 'GitLab Trigger', 'Starts the workflow when GitLab events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "accessToken",
    "options": [
      {
        "name": "Access Token",
        "value": "accessToken"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Repository Owner",
    "name": "owner",
    "type": "string",
    "default": "",
    "description": "Owner of the repository",
    "required": true
  },
  {
    "displayName": "Repository Name",
    "name": "repository",
    "type": "string",
    "default": "",
    "description": "The name of the repository",
    "required": true
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "The events to listen to",
    "options": [
      {
        "name": "Comment",
        "value": "note",
        "description": "Triggered when a new comment is made on commits, merge requests, issues, and code snippets"
      },
      {
        "name": "Confidential Issues",
        "value": "confidential_issues",
        "description": "Triggered on confidential issues'' events"
      },
      {
        "name": "Confidential Comments",
        "value": "confidential_note",
        "description": "Triggered when a confidential comment is made"
      },
      {
        "name": "Deployments",
        "value": "deployment",
        "description": "Triggered when a deployment starts/succeeds/fails/is cancelled"
      },
      {
        "name": "Issue",
        "value": "issues",
        "description": "Triggered when a new issue is created or an existing issue was updated/closed/reopened"
      },
      {
        "name": "Job",
        "value": "job",
        "description": "Triggered on status change of a job"
      },
      {
        "name": "Merge Request",
        "value": "merge_requests",
        "description": "Triggered when a new merge request is created, an existing merge request was updated/merged/closed or a commit is added in the source branch"
      },
      {
        "name": "Pipeline",
        "value": "pipeline",
        "description": "Triggered on status change of Pipeline"
      },
      {
        "name": "Push",
        "value": "push",
        "description": "Triggered when you push to the repository except when pushing tags"
      },
      {
        "name": "Release",
        "value": "releases",
        "description": "Release events are triggered when a release is created or updated"
      },
      {
        "name": "Tag",
        "value": "tag_push",
        "description": "Triggered when you create (or delete) tags to the repository"
      },
      {
        "name": "Wiki Page",
        "value": "wiki_page",
        "description": "Triggered when a wiki page is created, updated or deleted"
      },
      {
        "name": "*",
        "value": "*",
        "description": "Any time any event is triggered (Wildcard Event)"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "gitlabApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "accessToken"
        ]
      }
    }
  },
  {
    "name": "gitlabOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383151);
