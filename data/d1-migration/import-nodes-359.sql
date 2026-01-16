-- Node Data Import for Cloudflare D1 (Part 359/525)
-- Generated: 2025-10-03T05:06:11.171Z
-- Nodes 359-359 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.storyblok', 'n8n-nodes-base', 'Storyblok', 'Consume Storyblok API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Source",
    "name": "source",
    "type": "options",
    "default": "contentApi",
    "description": "Pick where your data comes from, Content or Management API",
    "options": [
      {
        "name": "Content API",
        "value": "contentApi"
      },
      {
        "name": "Management API",
        "value": "managementApi"
      }
    ]
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "story",
    "options": [
      {
        "name": "Story",
        "value": "story"
      }
    ],
    "displayOptions": {
      "show": {
        "source": [
          "contentApi"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "story",
    "options": [
      {
        "name": "Story",
        "value": "story"
      }
    ],
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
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
        "description": "Get a story",
        "action": "Get a story"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many stories",
        "action": "Get many stories"
      }
    ],
    "displayOptions": {
      "show": {
        "source": [
          "contentApi"
        ],
        "resource": [
          "story"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Identifier",
    "name": "identifier",
    "type": "string",
    "default": "",
    "description": "The ID or slug of the story to get",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "contentApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "get"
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
        "source": [
          "contentApi"
        ],
        "resource": [
          "story"
        ],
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "source": [
          "contentApi"
        ],
        "resource": [
          "story"
        ],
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
      "maxValue": 100
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Starts With",
        "name": "starts_with",
        "type": "string",
        "default": "",
        "description": "Filter by slug"
      }
    ],
    "displayOptions": {
      "show": {
        "source": [
          "contentApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a story",
        "action": "Delete a story"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a story",
        "action": "Get a story"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many stories",
        "action": "Get many stories"
      },
      {
        "name": "Publish",
        "value": "publish",
        "description": "Publish a story",
        "action": "Publish a story"
      },
      {
        "name": "Unpublish",
        "value": "unpublish",
        "description": "Unpublish a story",
        "action": "Unpublish a story"
      }
    ],
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Space Name or ID",
    "name": "space",
    "type": "options",
    "default": "",
    "description": "The name of the space. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSpaces"
    }
  },
  {
    "displayName": "Story ID",
    "name": "storyId",
    "type": "string",
    "default": "",
    "description": "Numeric ID of the story",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Space Name or ID",
    "name": "space",
    "type": "options",
    "default": "",
    "description": "The name of the space. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSpaces"
    }
  },
  {
    "displayName": "Story ID",
    "name": "storyId",
    "type": "string",
    "default": "",
    "description": "Numeric ID of the story",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Space Name or ID",
    "name": "space",
    "type": "options",
    "default": "",
    "description": "The name of the space. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSpaces"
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
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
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
      "maxValue": 100
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Starts With",
        "name": "starts_with",
        "type": "string",
        "default": "",
        "description": "Filter by slug"
      }
    ],
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Space Name or ID",
    "name": "space",
    "type": "options",
    "default": "",
    "description": "The name of the space. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "publish"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSpaces"
    }
  },
  {
    "displayName": "Story ID",
    "name": "storyId",
    "type": "string",
    "default": "",
    "description": "Numeric ID of the story",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "publish"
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
        "displayName": "Release ID",
        "name": "releaseId",
        "type": "string",
        "default": "",
        "description": "Numeric ID of release"
      },
      {
        "displayName": "Language",
        "name": "language",
        "type": "string",
        "default": "",
        "description": "Language code to publish the story individually (must be enabled in the space settings)"
      }
    ],
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "publish"
        ]
      }
    }
  },
  {
    "displayName": "Space Name or ID",
    "name": "space",
    "type": "options",
    "default": "",
    "description": "The name of the space. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "unpublish"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSpaces"
    }
  },
  {
    "displayName": "Story ID",
    "name": "storyId",
    "type": "string",
    "default": "",
    "description": "Numeric ID of the story",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ],
        "resource": [
          "story"
        ],
        "operation": [
          "unpublish"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a story"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many stories"
  }
]', '[
  {
    "name": "storyblokContentApi",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "contentApi"
        ]
      }
    }
  },
  {
    "name": "storyblokManagementApi",
    "required": true,
    "displayOptions": {
      "show": {
        "source": [
          "managementApi"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383155);
