-- Node Data Import for Cloudflare D1 (Part 65/525)
-- Generated: 2025-10-03T05:06:09.261Z
-- Nodes 65-65 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.compression', 'n8n-nodes-base', 'Compression', 'Compress and decompress files', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "decompress",
    "options": [
      {
        "name": "Compress",
        "value": "compress",
        "action": "Compress file(s)",
        "description": "Compress files into a zip or gzip archive"
      },
      {
        "name": "Decompress",
        "value": "decompress",
        "action": "Decompress file(s)",
        "description": "Decompress zip or gzip archives"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Input Binary Field(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "To process more than one file, use a comma-separated list of the binary fields names",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "compress"
        ]
      }
    }
  },
  {
    "displayName": "Input Binary Field(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "To process more than one file, use a comma-separated list of the binary fields names",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "decompress"
        ]
      }
    }
  },
  {
    "displayName": "Output Format",
    "name": "outputFormat",
    "type": "options",
    "default": "",
    "description": "Format of the output",
    "options": [
      {
        "name": "Gzip",
        "value": "gzip"
      },
      {
        "name": "Zip",
        "value": "zip"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "compress"
        ],
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Output Format",
    "name": "outputFormat",
    "type": "options",
    "default": "zip",
    "description": "Format of the output",
    "options": [
      {
        "name": "Gzip",
        "value": "gzip"
      },
      {
        "name": "Zip",
        "value": "zip"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "compress"
        ]
      },
      "hide": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "File Name",
    "name": "fileName",
    "type": "string",
    "default": "",
    "description": "Name of the output file",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "compress"
        ],
        "outputFormat": [
          "zip"
        ]
      }
    }
  },
  {
    "displayName": "Put Output File in Field",
    "name": "binaryPropertyOutput",
    "type": "string",
    "default": "data",
    "displayOptions": {
      "show": {
        "outputFormat": [
          "zip"
        ],
        "operation": [
          "compress"
        ]
      }
    }
  },
  {
    "displayName": "File Name",
    "name": "fileName",
    "type": "string",
    "default": "",
    "description": "Name of the output file",
    "displayOptions": {
      "show": {
        "operation": [
          "compress"
        ],
        "outputFormat": [
          "gzip"
        ]
      },
      "hide": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Put Output File in Field",
    "name": "binaryPropertyOutput",
    "type": "string",
    "default": "data",
    "displayOptions": {
      "show": {
        "outputFormat": [
          "gzip"
        ],
        "operation": [
          "compress"
        ]
      },
      "hide": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Output File Prefix",
    "name": "outputPrefix",
    "type": "string",
    "default": "data",
    "description": "Prefix to add to the gzip file",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "compress"
        ],
        "outputFormat": [
          "gzip"
        ],
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Output Prefix",
    "name": "outputPrefix",
    "type": "string",
    "default": "file_",
    "description": "Prefix to add to the decompressed files",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "decompress"
        ]
      }
    }
  }
]', '[
  {
    "operation": "compress",
    "name": "Compress",
    "description": "Compress files into a zip or gzip archive"
  },
  {
    "operation": "decompress",
    "name": "Decompress",
    "description": "Decompress zip or gzip archives"
  }
]', '[]', '[
  "main"
]', NULL, 1759383150);
