-- Node Data Import for Cloudflare D1 (Part 148/525)
-- Generated: 2025-10-03T05:06:09.792Z
-- Nodes 148-148 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleDriveTrigger', 'n8n-nodes-base', 'Google Drive Trigger', 'Starts the workflow when Google Drive events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Credential Type",
    "name": "authentication",
    "type": "options",
    "default": "oAuth2",
    "options": [
      {
        "name": "OAuth2 (recommended)",
        "value": "oAuth2"
      },
      {
        "name": "Service Account",
        "value": "serviceAccount"
      }
    ]
  },
  {
    "displayName": "Trigger On",
    "name": "triggerOn",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Changes to a Specific File",
        "value": "specificFile"
      },
      {
        "name": "Changes Involving a Specific Folder",
        "value": "specificFolder"
      }
    ],
    "required": true
  },
  {
    "displayName": "File",
    "name": "fileToWatch",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "triggerOn": [
          "specificFile"
        ]
      }
    }
  },
  {
    "displayName": "Watch For",
    "name": "event",
    "type": "options",
    "default": "fileUpdated",
    "description": "When to trigger this node",
    "options": [
      {
        "name": "File Updated",
        "value": "fileUpdated"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "triggerOn": [
          "specificFile"
        ]
      }
    }
  },
  {
    "displayName": "Folder",
    "name": "folderToWatch",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "triggerOn": [
          "specificFolder"
        ]
      }
    }
  },
  {
    "displayName": "Watch For",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "File Created",
        "value": "fileCreated",
        "description": "When a file is created in the watched folder"
      },
      {
        "name": "File Updated",
        "value": "fileUpdated",
        "description": "When a file is updated in the watched folder"
      },
      {
        "name": "Folder Created",
        "value": "folderCreated",
        "description": "When a folder is created in the watched folder"
      },
      {
        "name": "Folder Updated",
        "value": "folderUpdated",
        "description": "When a folder is updated in the watched folder"
      },
      {
        "name": "Watch Folder Updated",
        "value": "watchFolderUpdated",
        "description": "When the watched folder itself is modified"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "triggerOn": [
          "specificFolder"
        ]
      }
    }
  },
  {
    "displayName": "Changes within subfolders won''t trigger this node",
    "name": "asas",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "triggerOn": [
          "specificFolder"
        ]
      },
      "hide": {
        "event": [
          "watchFolderUpdated"
        ]
      }
    }
  },
  {
    "displayName": "Drive To Watch",
    "name": "driveToWatch",
    "type": "options",
    "default": "root",
    "description": "The drive to monitor. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "triggerOn": [
          "anyFileFolder"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getDrives"
    }
  },
  {
    "displayName": "Watch For",
    "name": "event",
    "type": "options",
    "default": "fileCreated",
    "description": "When to trigger this node",
    "options": [
      {
        "name": "File Created",
        "value": "fileCreated",
        "description": "When a file is created in the watched drive"
      },
      {
        "name": "File Updated",
        "value": "fileUpdated",
        "description": "When a file is updated in the watched drive"
      },
      {
        "name": "Folder Created",
        "value": "folderCreated",
        "description": "When a folder is created in the watched drive"
      },
      {
        "name": "Folder Updated",
        "value": "folderUpdated",
        "description": "When a folder is updated in the watched drive"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "triggerOn": [
          "anyFileFolder"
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
        "displayName": "File Type",
        "name": "fileType",
        "type": "options",
        "options": [
          {
            "name": "[All]",
            "value": "all"
          },
          {
            "name": "Audio",
            "value": "application/vnd.google-apps.audio"
          },
          {
            "name": "Google Docs",
            "value": "application/vnd.google-apps.document"
          },
          {
            "name": "Google Drawings",
            "value": "application/vnd.google-apps.drawing"
          },
          {
            "name": "Google Slides",
            "value": "application/vnd.google-apps.presentation"
          },
          {
            "name": "Google Spreadsheets",
            "value": "application/vnd.google-apps.spreadsheet"
          },
          {
            "name": "Photos and Images",
            "value": "application/vnd.google-apps.photo"
          },
          {
            "name": "Videos",
            "value": "application/vnd.google-apps.video"
          }
        ],
        "default": "all",
        "description": "Triggers only when the file is this type"
      }
    ],
    "displayOptions": {
      "show": {
        "event": [
          "fileCreated",
          "fileUpdated"
        ]
      },
      "hide": {
        "triggerOn": [
          "specificFile"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "googleApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "serviceAccount"
        ]
      }
    }
  },
  {
    "name": "googleDriveOAuth2Api",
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
