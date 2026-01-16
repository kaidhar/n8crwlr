-- Node Data Import for Cloudflare D1 (Part 355/525)
-- Generated: 2025-10-03T05:06:11.148Z
-- Nodes 355-355 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.ssh', 'n8n-nodes-base', 'SSH', 'Execute commands via SSH', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "password",
    "options": [
      {
        "name": "Password",
        "value": "password"
      },
      {
        "name": "Private Key",
        "value": "privateKey"
      }
    ]
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "command",
    "options": [
      {
        "name": "Command",
        "value": "command"
      },
      {
        "name": "File",
        "value": "file"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "execute",
    "options": [
      {
        "name": "Execute",
        "value": "execute",
        "description": "Execute a command",
        "action": "Execute a command"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "command"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Command",
    "name": "command",
    "type": "string",
    "default": "",
    "description": "The command to be executed on a remote device",
    "displayOptions": {
      "show": {
        "resource": [
          "command"
        ],
        "operation": [
          "execute"
        ]
      }
    }
  },
  {
    "displayName": "Working Directory",
    "name": "cwd",
    "type": "string",
    "default": "/",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "command"
        ],
        "operation": [
          "execute"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "upload",
    "options": [
      {
        "name": "Download",
        "value": "download",
        "description": "Download a file",
        "action": "Download a file"
      },
      {
        "name": "Upload",
        "value": "upload",
        "description": "Upload a file",
        "action": "Upload a file"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "upload"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Target Directory",
    "name": "path",
    "type": "string",
    "default": "",
    "description": "The directory to upload the file to. The name of the file does not need to be specified, it''s taken from the binary data file name. To override this behavior, set the parameter \"File Name\" under options.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "Path",
    "name": "path",
    "type": "string",
    "default": "",
    "description": "The file path of the file to download. Has to contain the full path including file name.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "download"
        ]
      }
    }
  },
  {
    "displayName": "File Property",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Object property name which holds binary data",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "download"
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
        "displayName": "File Name",
        "name": "fileName",
        "type": "string",
        "default": "",
        "description": "Overrides the binary data file name"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "upload",
          "download"
        ]
      }
    }
  }
]', '[
  {
    "operation": "execute",
    "name": "Execute",
    "description": "Execute a command"
  }
]', '[
  {
    "name": "sshPassword",
    "required": true,
    "testedBy": "sshConnectionTest",
    "displayOptions": {
      "show": {
        "authentication": [
          "password"
        ]
      }
    }
  },
  {
    "name": "sshPrivateKey",
    "required": true,
    "testedBy": "sshConnectionTest",
    "displayOptions": {
      "show": {
        "authentication": [
          "privateKey"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383155);
