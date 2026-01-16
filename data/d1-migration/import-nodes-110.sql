-- Node Data Import for Cloudflare D1 (Part 110/525)
-- Generated: 2025-10-03T05:06:09.500Z
-- Nodes 110-110 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.figmaTrigger', 'n8n-nodes-base', 'Figma Trigger (Beta)', 'Starts the workflow when Figma events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Team ID",
    "name": "teamId",
    "type": "string",
    "default": "",
    "description": "Trigger will monitor this Figma Team for changes. Team ID can be found in the URL of a Figma Team page when viewed in a web browser: figma.com/files/team/{TEAM-ID}/.",
    "required": true
  },
  {
    "displayName": "Trigger On",
    "name": "triggerOn",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "File Commented",
        "value": "fileComment",
        "description": "Triggers when someone comments on a file"
      },
      {
        "name": "File Deleted",
        "value": "fileDelete",
        "description": "Triggers whenever a file has been deleted. Does not trigger on all files within a folder, if the folder is deleted."
      },
      {
        "name": "File Updated",
        "value": "fileUpdate",
        "description": "Triggers whenever a file saves or is deleted. This occurs whenever a file is closed or within 30 seconds after changes have been made."
      },
      {
        "name": "File Version Updated",
        "value": "fileVersionUpdate",
        "description": "Triggers whenever a named version is created in the version history of a file"
      },
      {
        "name": "Library Publish",
        "value": "libraryPublish",
        "description": "Triggers whenever a library file is published"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "figmaApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
