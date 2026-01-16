-- Node Data Import for Cloudflare D1 (Part 42/525)
-- Generated: 2025-10-03T05:06:09.132Z
-- Nodes 42-42 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.bitwarden', 'n8n-nodes-base', 'Bitwarden', 'Consume the Bitwarden API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "collection",
    "options": [
      {
        "name": "Collection",
        "value": "collection"
      },
      {
        "name": "Event",
        "value": "event"
      },
      {
        "name": "Group",
        "value": "group"
      },
      {
        "name": "Member",
        "value": "member"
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
        "name": "Delete",
        "value": "delete",
        "action": "Delete a collection"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a collection"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many collections"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a collection"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "collection"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Collection ID",
    "name": "collectionId",
    "type": "string",
    "default": "",
    "description": "The identifier of the collection",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "collection"
        ],
        "operation": [
          "delete",
          "get",
          "update"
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
        "resource": [
          "collection"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "collection"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Group Names or IDs",
        "name": "groups",
        "type": "multiOptions",
        "description": "The group to assign this collection to. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getGroups"
        }
      },
      {
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "description": "The external identifier to set to this collection",
        "default": ""
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "collection"
        ],
        "operation": [
          "update"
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
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many events"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ]
      }
    },
    "noDataExpression": true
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
          "event"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Acting User ID",
        "name": "actingUserId",
        "type": "string",
        "default": "",
        "description": "The unique identifier of the acting user",
        "placeholder": "4a59c8c7-e05a-4d17-8e85-acc301343926"
      },
      {
        "displayName": "End Date",
        "name": "end",
        "type": "dateTime",
        "default": "",
        "description": "The end date for the search"
      },
      {
        "displayName": "Item ID",
        "name": "itemID",
        "type": "string",
        "default": "",
        "description": "The unique identifier of the item that the event describes",
        "placeholder": "5e59c8c7-e05a-4d17-8e85-acc301343926"
      },
      {
        "displayName": "Start Date",
        "name": "start",
        "type": "dateTime",
        "default": "",
        "description": "The start date for the search"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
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
        "name": "Create",
        "value": "create",
        "action": "Create a group"
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a group"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a group"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many groups"
      },
      {
        "name": "Get Members",
        "value": "getMembers",
        "action": "Get group members"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a group"
      },
      {
        "name": "Update Members",
        "value": "updateMembers",
        "action": "Update group members"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Group ID",
    "name": "groupId",
    "type": "string",
    "default": "",
    "description": "The identifier of the group",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "delete",
          "get",
          "getMembers",
          "update",
          "updateMembers"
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
        "resource": [
          "group"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "group"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The name of the group to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Access All",
    "name": "accessAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to allow this group to access all collections within the organization, instead of only its associated collections. If set to true, this option overrides any collection assignments.",
    "displayOptions": {
      "show": {
        "resource": [
          "group"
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
        "displayName": "Collection Names or IDs",
        "name": "collections",
        "type": "multiOptions",
        "description": "The collections to assign to this group. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getCollections"
        }
      },
      {
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "description": "The external identifier to set to this group",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "create"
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
        "displayName": "Access All",
        "name": "accessAll",
        "type": "boolean",
        "default": false,
        "description": "Whether to allow this group to access all collections within the organization, instead of only its associated collections. If set to true, this option overrides any collection assignments."
      },
      {
        "displayName": "Collection Names or IDs",
        "name": "collections",
        "type": "multiOptions",
        "description": "The collections to assign to this group. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getCollections"
        }
      },
      {
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "description": "The external identifier to set to this group",
        "default": ""
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The name of the group to update"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Member IDs",
    "name": "memberIds",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of IDs of members to set in a group",
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "updateMembers"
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
        "name": "Create",
        "value": "create",
        "action": "Create a member"
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a member"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a member"
      },
      {
        "name": "Get Groups",
        "value": "getGroups",
        "action": "Get groups for a member"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many members"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a member"
      },
      {
        "name": "Update Groups",
        "value": "updateGroups",
        "action": "Update groups for a member"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "member"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Member ID",
    "name": "memberId",
    "type": "string",
    "default": "",
    "description": "The identifier of the member",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "member"
        ],
        "operation": [
          "delete",
          "get",
          "getGroups",
          "update",
          "updateGroups"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": 2,
    "options": [
      {
        "name": "Owner",
        "value": 0
      },
      {
        "name": "Admin",
        "value": 1
      },
      {
        "name": "User",
        "value": 2
      },
      {
        "name": "Manager",
        "value": 3
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "member"
        ],
        "operation": [
          "create"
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
        "resource": [
          "member"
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
    "default": 10,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "member"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "The email of the member to update",
    "displayOptions": {
      "show": {
        "resource": [
          "member"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Access All",
    "name": "accessAll",
    "type": "boolean",
    "default": false,
    "displayOptions": {
      "show": {
        "resource": [
          "member"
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
        "displayName": "Collection Names or IDs",
        "name": "collections",
        "type": "multiOptions",
        "description": "The collections to assign to this member. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getCollections"
        }
      },
      {
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "description": "The external identifier to set to this member",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "member"
        ],
        "operation": [
          "create"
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
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "default": {},
        "options": [
          {
            "name": "Owner",
            "value": 0
          },
          {
            "name": "Admin",
            "value": 1
          },
          {
            "name": "User",
            "value": 2
          },
          {
            "name": "Manager",
            "value": 3
          }
        ]
      },
      {
        "displayName": "Collection Names or IDs",
        "name": "collections",
        "type": "multiOptions",
        "description": "The collections to assign to this member. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getCollections"
        }
      },
      {
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "description": "The external identifier to set to this member",
        "default": ""
      },
      {
        "displayName": "Access All",
        "name": "accessAll",
        "type": "boolean",
        "default": false
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "member"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Group IDs",
    "name": "groupIds",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of IDs of groups to set for a member",
    "displayOptions": {
      "show": {
        "resource": [
          "member"
        ],
        "operation": [
          "updateGroups"
        ]
      }
    }
  }
]', '[
  {
    "operation": "delete",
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
    "name": "bitwardenApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
