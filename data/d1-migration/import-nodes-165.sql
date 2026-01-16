-- Node Data Import for Cloudflare D1 (Part 165/525)
-- Generated: 2025-10-03T05:06:09.896Z
-- Nodes 165-165 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.grafana', 'n8n-nodes-base', 'Grafana', 'Consume the Grafana API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "dashboard",
    "options": [
      {
        "name": "Dashboard",
        "value": "dashboard"
      },
      {
        "name": "Team",
        "value": "team"
      },
      {
        "name": "Team Member",
        "value": "teamMember"
      },
      {
        "name": "User",
        "value": "user"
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
        "description": "Create a dashboard",
        "action": "Create a dashboard"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a dashboard",
        "action": "Delete a dashboard"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a dashboard",
        "action": "Get a dashboard"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many dashboards",
        "action": "Get many dashboards"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a dashboard",
        "action": "Update a dashboard"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Title of the dashboard to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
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
        "displayName": "Folder Name or ID",
        "name": "folderId",
        "type": "options",
        "default": "",
        "description": "Folder to create the dashboard in - if the folder is unspecified, the dashboard will be saved to the General folder. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "typeOptions": {
          "loadOptionsMethod": "getFolders"
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Dashboard UID or URL",
    "name": "dashboardUidOrUrl",
    "type": "string",
    "default": "",
    "description": "Unique alphabetic identifier or URL of the dashboard to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Dashboard UID or URL",
    "name": "dashboardUidOrUrl",
    "type": "string",
    "default": "",
    "description": "Unique alphabetic identifier or URL of the dashboard to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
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
        "resource": [
          "dashboard"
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
        "resource": [
          "dashboard"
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
        "displayName": "Search Query",
        "name": "query",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Dashboard UID or URL",
    "name": "dashboardUidOrUrl",
    "type": "string",
    "default": "",
    "description": "Unique alphabetic identifier or URL of the dashboard to update",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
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
        "displayName": "Folder Name or ID",
        "name": "folderId",
        "type": "options",
        "default": "",
        "description": "Folder to move the dashboard into - if the folder is unspecified, the dashboard will be saved to the General folder. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "typeOptions": {
          "loadOptionsMethod": "getFolders"
        }
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "New title of the dashboard"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "dashboard"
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
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a team",
        "action": "Create a team"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a team",
        "action": "Delete a team"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a team",
        "action": "Get a team"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many teams",
        "action": "Get many teams"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a team",
        "action": "Update a team"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "team"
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
    "description": "Name of the team to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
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
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "engineering@n8n.io",
        "default": "",
        "description": "Email of the team to create"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Team ID",
    "name": "teamId",
    "type": "string",
    "default": "",
    "description": "ID of the team to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Team ID",
    "name": "teamId",
    "type": "string",
    "default": "",
    "description": "ID of the team to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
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
        "resource": [
          "team"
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
        "resource": [
          "team"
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
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "Name of the team to filter by"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Team ID",
    "name": "teamId",
    "type": "string",
    "default": "",
    "description": "ID of the team to update",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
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
        "displayName": "Email",
        "name": "email",
        "type": "string",
        "placeholder": "engineering@n8n.io",
        "default": "",
        "description": "Email of the team to update"
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "placeholder": "Engineering Team",
        "default": "",
        "description": "Name of the team to update"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "team"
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
    "default": "add",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Add a member to a team",
        "action": "Add a team member"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many team members",
        "action": "Get many team members"
      },
      {
        "name": "Remove",
        "value": "remove",
        "description": "Remove a member from a team",
        "action": "Remove a team member"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "teamMember"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "User Name or ID",
    "name": "userId",
    "type": "options",
    "default": "",
    "description": "User to add to a team. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "teamMember"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getUsers"
    }
  },
  {
    "displayName": "Team Name or ID",
    "name": "teamId",
    "type": "options",
    "default": "",
    "description": "Team to add the user to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "teamMember"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams"
    }
  },
  {
    "displayName": "User Name or ID",
    "name": "memberId",
    "type": "options",
    "default": "",
    "description": "User to remove from the team. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "teamMember"
        ],
        "operation": [
          "remove"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getUsers"
    }
  },
  {
    "displayName": "Team Name or ID",
    "name": "teamId",
    "type": "options",
    "default": "",
    "description": "Team to remove the user from. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "teamMember"
        ],
        "operation": [
          "remove"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams"
    }
  },
  {
    "displayName": "Team Name or ID",
    "name": "teamId",
    "type": "options",
    "default": "",
    "description": "Team to retrieve all members from. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "teamMember"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams"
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
          "teamMember"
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
        "resource": [
          "teamMember"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a user from the current organization",
        "action": "Delete a user"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many users in the current organization",
        "action": "Get many users"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a user in the current organization",
        "action": "Update a user"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "description": "ID of the user to update",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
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
        "displayName": "Role",
        "name": "role",
        "type": "options",
        "default": "Admin",
        "description": "New role for the user",
        "options": [
          {
            "name": "Admin",
            "value": "Admin"
          },
          {
            "name": "Editor",
            "value": "Editor"
          },
          {
            "name": "Viewer",
            "value": "Viewer"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "description": "ID of the user to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "delete"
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
          "user"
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
        "resource": [
          "user"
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
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a dashboard"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a dashboard"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a dashboard"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many dashboards"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a dashboard"
  }
]', '[
  {
    "name": "grafanaApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
