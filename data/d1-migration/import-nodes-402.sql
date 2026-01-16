-- Node Data Import for Cloudflare D1 (Part 402/525)
-- Generated: 2025-10-03T05:06:11.516Z
-- Nodes 402-402 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.webflow', 'n8n-nodes-base', 'Webflow', 'Consume the Webflow API', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "item",
    "options": [
      {
        "name": "Item",
        "value": "item"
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
        "name": "Create",
        "value": "create",
        "action": "Create an item"
      },
      {
        "name": "Delete",
        "value": "deleteItem",
        "action": "Delete an item"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get an item"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many items"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update an item"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "ID of the site containing the collection whose items to add to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Collection Name or ID",
    "name": "collectionId",
    "type": "options",
    "default": "",
    "description": "ID of the collection to add an item to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCollections",
      "loadOptionsDependsOn": [
        "siteId"
      ]
    }
  },
  {
    "displayName": "Live",
    "name": "live",
    "type": "boolean",
    "default": false,
    "description": "Whether the item should be published on the live site",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Fields",
    "name": "fieldsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Field",
        "name": "fieldValues",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "fieldId",
            "type": "options",
            "typeOptions": {
              "loadOptionsMethod": "getFields",
              "loadOptionsDependsOn": [
                "collectionId"
              ]
            },
            "default": "",
            "description": "Field to set for the item to create. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
          },
          {
            "displayName": "Field Value",
            "name": "fieldValue",
            "type": "string",
            "default": "",
            "description": "Value to set for the item to create"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "item"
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
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "ID of the site containing the collection whose items to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "deleteItem"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Collection Name or ID",
    "name": "collectionId",
    "type": "options",
    "default": "",
    "description": "ID of the collection whose items to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "deleteItem"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCollections",
      "loadOptionsDependsOn": [
        "siteId"
      ]
    }
  },
  {
    "displayName": "Item ID",
    "name": "itemId",
    "type": "string",
    "default": "",
    "description": "ID of the item to operate on",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "deleteItem"
        ]
      }
    }
  },
  {
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "ID of the site containing the collection whose items to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Collection Name or ID",
    "name": "collectionId",
    "type": "options",
    "default": "",
    "description": "ID of the collection whose items to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCollections",
      "loadOptionsDependsOn": [
        "siteId"
      ]
    }
  },
  {
    "displayName": "Item ID",
    "name": "itemId",
    "type": "string",
    "default": "",
    "description": "ID of the item to operate on",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "ID of the site containing the collection whose items to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Collection Name or ID",
    "name": "collectionId",
    "type": "options",
    "default": "",
    "description": "ID of the collection whose items to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCollections",
      "loadOptionsDependsOn": [
        "siteId"
      ]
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
        "resource": [
          "item"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "returnAll": [
          false
        ],
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Site Name or ID",
    "name": "siteId",
    "type": "options",
    "default": "",
    "description": "ID of the site containing the collection whose items to add to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSites"
    }
  },
  {
    "displayName": "Collection Name or ID",
    "name": "collectionId",
    "type": "options",
    "default": "",
    "description": "ID of the collection to add an item to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCollections",
      "loadOptionsDependsOn": [
        "siteId"
      ]
    }
  },
  {
    "displayName": "Item ID",
    "name": "itemId",
    "type": "string",
    "default": "",
    "description": "ID of the item to update",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Live",
    "name": "live",
    "type": "boolean",
    "default": false,
    "description": "Whether the item should be published on the live site",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Fields",
    "name": "fieldsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Field",
        "name": "fieldValues",
        "values": [
          {
            "displayName": "Field Name or ID",
            "name": "fieldId",
            "type": "options",
            "typeOptions": {
              "loadOptionsMethod": "getFields",
              "loadOptionsDependsOn": [
                "collectionId"
              ]
            },
            "default": "",
            "description": "Field to set for the item to create. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
          },
          {
            "displayName": "Field Value",
            "name": "fieldValue",
            "type": "string",
            "default": "",
            "description": "Value to set for the item to create"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create"
  },
  {
    "operation": "deleteItem",
    "name": "Delete"
  },
  {
    "operation": "get",
    "name": "Get"
  },
  {
    "operation": "getAll",
    "name": "Get Many"
  },
  {
    "operation": "update",
    "name": "Update"
  }
]', '[
  {
    "name": "webflowOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
