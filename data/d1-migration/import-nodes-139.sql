-- Node Data Import for Cloudflare D1 (Part 139/525)
-- Generated: 2025-10-03T05:06:09.737Z
-- Nodes 139-139 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleBooks', 'n8n-nodes-base', 'Google Books', 'Read data from Google Books', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "serviceAccount",
    "options": [
      {
        "name": "Service Account",
        "value": "serviceAccount"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Authentication",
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
    ],
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    }
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "bookshelf",
    "options": [
      {
        "name": "Bookshelf",
        "value": "bookshelf"
      },
      {
        "name": "Bookshelf Volume",
        "value": "bookshelfVolume"
      },
      {
        "name": "Volume",
        "value": "volume"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve a specific bookshelf resource for the specified user",
        "action": "Get a bookshelf"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many public bookshelf resource for the specified user",
        "action": "Get many bookshelves"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "bookshelf"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Add a volume to a bookshelf",
        "action": "Add a bookshelf volume"
      },
      {
        "name": "Clear",
        "value": "clear",
        "description": "Clears all volumes from a bookshelf",
        "action": "Clear a bookshelf volume"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many volumes in a specific bookshelf for the specified user",
        "action": "Get many bookshelf volumes"
      },
      {
        "name": "Move",
        "value": "move",
        "description": "Moves a volume within a bookshelf",
        "action": "Move a bookshelf volume"
      },
      {
        "name": "Remove",
        "value": "remove",
        "description": "Removes a volume from a bookshelf",
        "action": "Remove a bookshelf volume"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "bookshelfVolume"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get a volume resource based on ID",
        "action": "Get a volume"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many volumes filtered by query",
        "action": "Get many volumes"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "volume"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "My Library",
    "name": "myLibrary",
    "type": "boolean",
    "default": false,
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get",
          "getAll"
        ],
        "resource": [
          "bookshelf",
          "bookshelfVolume"
        ]
      }
    }
  },
  {
    "displayName": "Search Query",
    "name": "searchQuery",
    "type": "string",
    "default": "",
    "description": "Full-text search query string",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "volume"
        ]
      }
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "description": "ID of user",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get",
          "getAll"
        ],
        "resource": [
          "bookshelf",
          "bookshelfVolume"
        ]
      },
      "hide": {
        "myLibrary": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Bookshelf ID",
    "name": "shelfId",
    "type": "string",
    "default": "",
    "description": "ID of the bookshelf",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get",
          "add",
          "clear",
          "move",
          "remove"
        ],
        "resource": [
          "bookshelf",
          "bookshelfVolume"
        ]
      }
    }
  },
  {
    "displayName": "Bookshelf ID",
    "name": "shelfId",
    "type": "string",
    "default": "",
    "description": "ID of the bookshelf",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "bookshelfVolume"
        ]
      }
    }
  },
  {
    "displayName": "Volume ID",
    "name": "volumeId",
    "type": "string",
    "default": "",
    "description": "ID of the volume",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "add",
          "move",
          "remove",
          "get"
        ],
        "resource": [
          "bookshelfVolume",
          "volume"
        ]
      }
    }
  },
  {
    "displayName": "Volume Position",
    "name": "volumePosition",
    "type": "string",
    "default": "",
    "description": "Position on shelf to move the item (0 puts the item before the current first item, 1 puts it between the first and the second and so on)",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "move"
        ],
        "resource": [
          "bookshelfVolume"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 40,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 40
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Retrieve a specific bookshelf resource for the specified user"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many public bookshelf resource for the specified user"
  }
]', '[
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
    "name": "googleBooksOAuth2Api",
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
