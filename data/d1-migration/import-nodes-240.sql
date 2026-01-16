-- Node Data Import for Cloudflare D1 (Part 240/525)
-- Generated: 2025-10-03T05:06:10.339Z
-- Nodes 240-240 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.microsoftOneDrive', 'n8n-nodes-base', 'Microsoft OneDrive', 'Consume Microsoft OneDrive API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "file",
    "options": [
      {
        "name": "File",
        "value": "file"
      },
      {
        "name": "Folder",
        "value": "folder"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "upload",
    "options": [
      {
        "name": "Copy",
        "value": "copy",
        "description": "Copy a file",
        "action": "Copy a file"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a file",
        "action": "Delete a file"
      },
      {
        "name": "Download",
        "value": "download",
        "description": "Download a file",
        "action": "Download a file"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a file",
        "action": "Get a file"
      },
      {
        "name": "Rename",
        "value": "rename",
        "description": "Rename a file",
        "action": "Rename a file"
      },
      {
        "name": "Search",
        "value": "search",
        "description": "Search a file",
        "action": "Search a file"
      },
      {
        "name": "Share",
        "value": "share",
        "description": "Share a file",
        "action": "Share a file"
      },
      {
        "name": "Upload",
        "value": "upload",
        "description": "Upload a file up to 4MB in size",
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
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "copy"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The new name for the copy. If this isn''t provided, the same name will be used as the original."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "copy"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Parent Reference",
    "name": "parentReference",
    "type": "collection",
    "default": {},
    "description": "Reference to the parent item the copy will be created in <a href=\"https://docs.microsoft.com/en-us/onedrive/developer/rest-api/resources/itemreference?view=odsp-graph-online\"> Details </a>",
    "options": [
      {
        "displayName": "Drive ID",
        "name": "driveId",
        "type": "string",
        "default": "",
        "description": "Identifier of the drive instance that contains the item"
      },
      {
        "displayName": "Drive Type",
        "name": "driveType",
        "type": "string",
        "default": "",
        "description": "Identifies the type of drive"
      },
      {
        "displayName": "ID",
        "name": "id",
        "type": "string",
        "default": "",
        "description": "Identifier of the item in the drive"
      },
      {
        "displayName": "List ID",
        "name": "listId",
        "type": "string",
        "default": "",
        "description": "Identifier of the list"
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The name of the item being referenced"
      },
      {
        "displayName": "Path",
        "name": "path",
        "type": "string",
        "default": "",
        "description": "Path that can be used to navigate to the item"
      },
      {
        "displayName": "Share ID",
        "name": "shareId",
        "type": "string",
        "default": "",
        "description": "Identifier for a shared resource that can be accessed via the Shares API"
      },
      {
        "displayName": "Site ID",
        "name": "siteId",
        "type": "string",
        "default": "",
        "description": "Identifier of the site"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "copy"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "description": "Field ID",
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "download"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Put Output File in Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "download"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "description": "Field ID",
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Item ID",
    "name": "itemId",
    "type": "string",
    "default": "",
    "description": "ID of the file",
    "displayOptions": {
      "show": {
        "operation": [
          "rename"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "New Name",
    "name": "newName",
    "type": "string",
    "default": "",
    "description": "New name for file",
    "displayOptions": {
      "show": {
        "operation": [
          "rename"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "",
    "description": "The query text used to search for items. Values may be matched across several fields including filename, metadata, and file content.",
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "share"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "",
    "description": "The type of sharing link to create",
    "options": [
      {
        "name": "View",
        "value": "view"
      },
      {
        "name": "Edit",
        "value": "edit"
      },
      {
        "name": "Embed",
        "value": "embed"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "share"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Scope",
    "name": "scope",
    "type": "options",
    "default": "",
    "description": "The type of sharing link to create",
    "options": [
      {
        "name": "Anonymous",
        "value": "anonymous"
      },
      {
        "name": "Organization",
        "value": "organization"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "share"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "File Name",
    "name": "fileName",
    "type": "string",
    "default": "",
    "description": "The name the file should be saved as",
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
    "displayName": "Parent ID",
    "name": "parentId",
    "type": "string",
    "default": "",
    "description": "ID of the parent folder that will contain the file",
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
    "displayName": "Binary File",
    "name": "binaryData",
    "type": "boolean",
    "default": false,
    "description": "Whether the data to upload should be taken from binary field",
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
    "displayName": "File Content",
    "name": "fileContent",
    "type": "string",
    "default": "",
    "description": "The text content of the file",
    "required": true,
    "displayOptions": {
      "show": {
        "binaryData": [
          false
        ],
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
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "binaryData": [
          true
        ],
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getChildren",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a folder",
        "action": "Create a folder"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a folder",
        "action": "Delete a folder"
      },
      {
        "name": "Get Children",
        "value": "getChildren",
        "description": "Get items inside a folder",
        "action": "Get items in a folder"
      },
      {
        "name": "Rename",
        "value": "rename",
        "description": "Rename a folder",
        "action": "Rename a folder"
      },
      {
        "name": "Search",
        "value": "search",
        "description": "Search a folder",
        "action": "Search a folder"
      },
      {
        "name": "Share",
        "value": "share",
        "description": "Share a folder",
        "action": "Share a folder"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "folder"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The name or path of the folder",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "folder"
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
        "displayName": "Parent Folder ID",
        "name": "parentFolderId",
        "type": "string",
        "default": "",
        "description": "ID of the folder you want to crate the new folder in"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  },
  {
    "displayName": "Folder ID",
    "name": "folderId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "delete",
          "getChildren"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  },
  {
    "displayName": "Item ID",
    "name": "itemId",
    "type": "string",
    "default": "",
    "description": "ID of the folder",
    "displayOptions": {
      "show": {
        "operation": [
          "rename"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  },
  {
    "displayName": "New Name",
    "name": "newName",
    "type": "string",
    "default": "",
    "description": "New name for folder",
    "displayOptions": {
      "show": {
        "operation": [
          "rename"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  },
  {
    "displayName": "Query",
    "name": "query",
    "type": "string",
    "default": "",
    "description": "The query text used to search for items. Values may be matched across several fields including filename, metadata, and file content.",
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  },
  {
    "displayName": "Folder ID",
    "name": "folderId",
    "type": "string",
    "default": "",
    "description": "File ID",
    "displayOptions": {
      "show": {
        "operation": [
          "share"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "",
    "description": "The type of sharing link to create",
    "options": [
      {
        "name": "View",
        "value": "view"
      },
      {
        "name": "Edit",
        "value": "edit"
      },
      {
        "name": "Embed",
        "value": "embed"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "share"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  },
  {
    "displayName": "Scope",
    "name": "scope",
    "type": "options",
    "default": "",
    "description": "The type of sharing link to create",
    "options": [
      {
        "name": "Anonymous",
        "value": "anonymous"
      },
      {
        "name": "Organization",
        "value": "organization"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "share"
        ],
        "resource": [
          "folder"
        ]
      }
    }
  }
]', '[
  {
    "operation": "copy",
    "name": "Copy",
    "description": "Copy a file"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a file"
  },
  {
    "operation": "download",
    "name": "Download",
    "description": "Download a file"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a file"
  },
  {
    "operation": "rename",
    "name": "Rename",
    "description": "Rename a file"
  },
  {
    "operation": "search",
    "name": "Search",
    "description": "Search a file"
  },
  {
    "operation": "share",
    "name": "Share",
    "description": "Share a file"
  },
  {
    "operation": "upload",
    "name": "Upload",
    "description": "Upload a file up to 4MB in size"
  }
]', '[
  {
    "name": "microsoftOneDriveOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
