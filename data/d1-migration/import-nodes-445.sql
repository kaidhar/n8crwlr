-- Node Data Import for Cloudflare D1 (Part 445/525)
-- Generated: 2025-10-03T05:06:12.205Z
-- Nodes 445-445 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.documentGithubLoader', '@n8n/n8n-nodes-langchain', 'GitHub Document Loader', 'Use GitHub data as input to this chain', 'transform', 'programmatic', 1, 1, 'ai_document_loader', 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "This node must be connected to a vector store. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-connectiontype=''ai_vectorStore''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Repository Link",
    "name": "repository",
    "type": "string",
    "default": ""
  },
  {
    "displayName": "Branch",
    "name": "branch",
    "type": "string",
    "default": "main"
  },
  {
    "displayName": "Text Splitting",
    "name": "textSplittingMode",
    "type": "options",
    "default": "simple",
    "options": [
      {
        "name": "Simple",
        "value": "simple",
        "description": "Splits every 1000 characters with a 200 character overlap"
      },
      {
        "name": "Custom",
        "value": "custom",
        "description": "Connect a custom text-splitting sub-node"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          1.1
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Options",
    "name": "additionalOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Recursive",
        "name": "recursive",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Ignore Paths",
        "name": "ignorePaths",
        "type": "string",
        "description": "Comma-separated list of paths to ignore, e.g. \"docs, src/tests",
        "default": ""
      }
    ]
  }
]', '[]', '[
  {
    "name": "githubApi",
    "required": true
  }
]', '[
  "ai_document"
]', '[
  "Document"
]', 1759383156);
