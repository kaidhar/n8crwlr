-- Node Data Import for Cloudflare D1 (Part 112/525)
-- Generated: 2025-10-03T05:06:09.518Z
-- Nodes 112-112 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.readWriteFile', 'n8n-nodes-base', 'Read/Write Files from Disk', 'Read or write files from the computer that runs n8n', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Use this node to read and write files on the same computer running n8n. To handle files between different computers please use other nodes (e.g. FTP, HTTP Request, AWS).",
    "name": "info",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "read",
    "options": [
      {
        "name": "Read File(s) From Disk",
        "value": "read",
        "description": "Retrieve one or more files from the computer that runs n8n",
        "action": "Read File(s) From Disk"
      },
      {
        "name": "Write File to Disk",
        "value": "write",
        "description": "Create a binary file on the computer that runs n8n",
        "action": "Write File to Disk"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "File(s) Selector",
    "name": "fileSelector",
    "type": "string",
    "default": "",
    "description": "Specify a file''s path or path pattern to read multiple files. Always use forward-slashes for path separator even on Windows.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "read"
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
        "displayName": "File Extension",
        "name": "fileExtension",
        "type": "string",
        "default": "",
        "placeholder": "e.g. zip",
        "description": "Extension of the file in the output binary"
      },
      {
        "displayName": "File Name",
        "name": "fileName",
        "type": "string",
        "default": "",
        "placeholder": "e.g. data.zip",
        "description": "Name of the file in the output binary"
      },
      {
        "displayName": "Mime Type",
        "name": "mimeType",
        "type": "string",
        "default": "",
        "placeholder": "e.g. application/zip",
        "description": "Mime type of the file in the output binary"
      },
      {
        "displayName": "Put Output File in Field",
        "name": "dataPropertyName",
        "type": "string",
        "default": "data",
        "placeholder": "e.g. data",
        "description": "By default ''data'' is used",
        "hint": "The name of the output binary field to put the file in"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "read"
        ]
      }
    }
  },
  {
    "displayName": "File Path and Name",
    "name": "fileName",
    "type": "string",
    "default": "",
    "description": "Path and name of the file that should be written. Also include the file extension.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "write"
        ]
      }
    }
  },
  {
    "displayName": "Input Binary Field",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "write"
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
        "displayName": "Append",
        "name": "append",
        "type": "boolean",
        "default": false,
        "description": "Whether to append to an existing file. While it''s commonly used with text files, it''s not limited to them, however, it wouldn''t be applicable for file types that have a specific structure like most binary formats."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "write"
        ]
      }
    }
  }
]', '[
  {
    "operation": "read",
    "name": "Read File(s) From Disk",
    "description": "Retrieve one or more files from the computer that runs n8n"
  },
  {
    "operation": "write",
    "name": "Write File to Disk",
    "description": "Create a binary file on the computer that runs n8n"
  }
]', '[]', '[
  "main"
]', NULL, 1759383150);
