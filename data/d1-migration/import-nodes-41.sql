-- Node Data Import for Cloudflare D1 (Part 41/525)
-- Generated: 2025-10-03T05:06:09.127Z
-- Nodes 41-41 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.bitly', 'n8n-nodes-base', 'Bitly', 'Consume Bitly API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "link",
    "options": [
      {
        "name": "Link",
        "value": "link"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a link",
        "action": "Create a link"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a link",
        "action": "Get a link"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a link",
        "action": "Update a link"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Long URL",
    "name": "longUrl",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ],
        "operation": [
          "create"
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
        "displayName": "Domain",
        "name": "domain",
        "type": "string",
        "default": "bit.ly"
      },
      {
        "displayName": "Group Name or ID",
        "name": "group",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getGroups"
        }
      },
      {
        "displayName": "Tag Names or IDs",
        "name": "tags",
        "type": "multiOptions",
        "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getTags",
          "loadOptionsDependsOn": [
            "group"
          ]
        }
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Deeplinks",
    "name": "deeplink",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "deeplinkUi",
        "displayName": "Deep Link",
        "values": [
          {
            "displayName": "App ID",
            "name": "appId",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "App URI Path",
            "name": "appUriPath",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Install Type",
            "name": "installType",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Install URL",
            "name": "installUrl",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Bitlink",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Archived",
        "name": "archived",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Group Name or ID",
        "name": "group",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": "",
        "typeOptions": {
          "loadOptionsMethod": "getGroups"
        }
      },
      {
        "displayName": "Long URL",
        "name": "longUrl",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Tag Names or IDs",
        "name": "tags",
        "type": "multiOptions",
        "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getTags",
          "loadOptionsDependsOn": [
            "group"
          ]
        }
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Deeplinks",
    "name": "deeplink",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "deeplinkUi",
        "displayName": "Deep Link",
        "values": [
          {
            "displayName": "App ID",
            "name": "appId",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "App URI Path",
            "name": "appUriPath",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Install Type",
            "name": "installType",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Install URL",
            "name": "installUrl",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Bitlink",
    "name": "id",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "link"
        ],
        "operation": [
          "get"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a link"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a link"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a link"
  }
]', '[
  {
    "name": "bitlyApi",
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
    "name": "bitlyOAuth2Api",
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
]', NULL, 1759383149);
