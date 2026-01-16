-- Node Data Import for Cloudflare D1 (Part 241/525)
-- Generated: 2025-10-03T05:06:10.349Z
-- Nodes 241-241 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.microsoftOneDriveTrigger', 'n8n-nodes-base', 'Microsoft OneDrive Trigger', 'Trigger for Microsoft OneDrive API.', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Trigger On",
    "name": "event",
    "type": "options",
    "default": "fileCreated",
    "options": [
      {
        "name": "File Created",
        "value": "fileCreated",
        "description": "When a new file is created"
      },
      {
        "name": "File Updated",
        "value": "fileUpdated",
        "description": "When an existing file is modified"
      },
      {
        "name": "Folder Created",
        "value": "folderCreated",
        "description": "When a new folder is created"
      },
      {
        "name": "Folder Updated",
        "value": "folderUpdated",
        "description": "When an existing folder is modified"
      }
    ]
  },
  {
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data"
  },
  {
    "displayName": "Watch Folder",
    "name": "watchFolder",
    "type": "boolean",
    "default": false,
    "description": "Whether to watch for the created file in a given folder, rather than the entire OneDrive",
    "displayOptions": {
      "show": {
        "event": [
          "fileCreated"
        ]
      }
    }
  },
  {
    "displayName": "Watch",
    "name": "watch",
    "type": "options",
    "default": "anyFile",
    "description": "How to select which file to watch",
    "options": [
      {
        "name": "Any File",
        "value": "anyFile",
        "description": "Watch for updated files in the entire OneDrive"
      },
      {
        "name": "Inside a Folder",
        "value": "selectedFolder",
        "description": "Watch for updated files inside a selected folder"
      },
      {
        "name": "A Selected File",
        "value": "selectedFile",
        "description": "Watch a specific file for updates"
      }
    ],
    "displayOptions": {
      "show": {
        "event": [
          "fileUpdated"
        ]
      }
    }
  },
  {
    "displayName": "Watch Folder",
    "name": "watchFolder",
    "type": "boolean",
    "default": false,
    "description": "Whether to watch for the created folder in a given folder, rather than the entire OneDrive",
    "displayOptions": {
      "show": {
        "event": [
          "folderCreated"
        ]
      }
    }
  },
  {
    "displayName": "Watch",
    "name": "watch",
    "type": "options",
    "default": "anyFolder",
    "description": "How to select which folder to watch",
    "options": [
      {
        "name": "Any Folder",
        "value": "anyFolder",
        "description": "Watch for updated folders in the entire OneDrive"
      },
      {
        "name": "Inside a Folder",
        "value": "selectedFolder",
        "description": "Watch for updated folders inside a selected folder"
      },
      {
        "name": "A Selected Folder",
        "value": "oneSelectedFolder",
        "description": "Watch a specific folder for updates"
      }
    ],
    "displayOptions": {
      "show": {
        "event": [
          "folderUpdated"
        ]
      }
    }
  },
  {
    "displayName": "File",
    "name": "fileId",
    "type": "resourceLocator",
    "default": {
      "mode": "id",
      "value": ""
    },
    "description": "The file to operate on. The ''By URL'' option only accepts URLs that start with ''https://onedrive.live.com''.",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "fileUpdated"
        ],
        "watch": [
          "selectedFile"
        ]
      }
    }
  },
  {
    "displayName": "Folder",
    "name": "folderId",
    "type": "resourceLocator",
    "default": {
      "mode": "id",
      "value": "",
      "cachedResultName": ""
    },
    "description": "The folder to operate on. The ''By URL'' option only accepts URLs that start with ''https://onedrive.live.com''.",
    "required": true,
    "displayOptions": {
      "show": {
        "watch": [
          "selectedFolder",
          "oneSelectedFolder"
        ]
      }
    }
  },
  {
    "displayName": "Folder",
    "name": "folderId",
    "type": "resourceLocator",
    "default": {
      "mode": "id",
      "value": "",
      "cachedResultName": ""
    },
    "description": "The folder to operate on. The ''By URL'' option only accepts URLs that start with ''https://onedrive.live.com''.",
    "required": true,
    "displayOptions": {
      "show": {
        "watchFolder": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Watch Nested Folders",
        "name": "folderChild",
        "type": "boolean",
        "default": false,
        "description": "Whether to look for modified files/folders in all nested folders, rather than only direct descendants"
      }
    ],
    "displayOptions": {
      "show": {
        "watch": [
          "selectedFolder"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Watch Nested Folders",
        "name": "folderChild",
        "type": "boolean",
        "default": false,
        "description": "Whether to look for modified files/folders in all nested folders, rather than only direct descendants"
      }
    ],
    "displayOptions": {
      "show": {
        "watchFolder": [
          true
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "microsoftOneDriveOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
