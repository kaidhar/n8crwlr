-- Node Data Import for Cloudflare D1 (Part 208/525)
-- Generated: 2025-10-03T05:06:10.155Z
-- Nodes 208-208 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.linear', 'n8n-nodes-base', 'Linear', 'Consume Linear API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "apiToken",
    "options": [
      {
        "name": "API Token",
        "value": "apiToken"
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
    "default": "issue",
    "options": [
      {
        "name": "Comment",
        "value": "comment"
      },
      {
        "name": "Issue",
        "value": "issue"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "addComment",
    "options": [
      {
        "name": "Add Comment",
        "value": "addComment",
        "description": "Add a comment to an issue",
        "action": "Add a comment to an issue"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Issue ID",
    "name": "issueId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ],
        "operation": [
          "addComment"
        ]
      }
    }
  },
  {
    "displayName": "Comment",
    "name": "comment",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ],
        "operation": [
          "addComment"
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
        "displayName": "Parent Comment ID",
        "name": "parentId",
        "type": "string",
        "description": "ID of the parent comment if this is a reply",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ],
        "operation": [
          "addComment"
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
        "name": "Add Link",
        "value": "addLink",
        "description": "Add a link to an issue",
        "action": "Add a link to an issue"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Create an issue",
        "action": "Create an issue"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete an issue",
        "action": "Delete an issue"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get an issue",
        "action": "Get an issue"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many issues",
        "action": "Get many issues"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an issue",
        "action": "Update an issue"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Team Name or ID",
    "name": "teamId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams"
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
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
        "displayName": "Assignee Name or ID",
        "name": "assigneeId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getUsers"
        },
        "default": ""
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Priority",
        "name": "priorityId",
        "type": "options",
        "options": [
          {
            "name": "Urgent",
            "value": 1
          },
          {
            "name": "High",
            "value": 2
          },
          {
            "name": "Normal",
            "value": 3
          },
          {
            "name": "Low",
            "value": 4
          },
          {
            "name": "No Priority",
            "value": 0
          }
        ],
        "default": 0
      },
      {
        "displayName": "State Name or ID",
        "name": "stateId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getStates"
        },
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Issue ID",
    "name": "issueId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "addLink",
          "get",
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
          "issue"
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
          "issue"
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
    "displayName": "Issue ID",
    "name": "issueId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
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
        "displayName": "Assignee Name or ID",
        "name": "assigneeId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getUsers"
        },
        "default": ""
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Priority Name/ID",
        "name": "priorityId",
        "type": "options",
        "options": [
          {
            "name": "Urgent",
            "value": 1
          },
          {
            "name": "High",
            "value": 2
          },
          {
            "name": "Medium",
            "value": 3
          },
          {
            "name": "Low",
            "value": 3
          },
          {
            "name": "No Priority",
            "value": 0
          }
        ],
        "default": 0
      },
      {
        "displayName": "State Name or ID",
        "name": "stateId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getStates"
        },
        "default": ""
      },
      {
        "displayName": "Team Name or ID",
        "name": "teamId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getTeams"
        },
        "default": ""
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
          "issue"
        ],
        "operation": [
          "update"
        ],
        "@version": [
          1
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
        "displayName": "Assignee Name or ID",
        "name": "assigneeId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getUsers"
        },
        "default": ""
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Priority Name/ID",
        "name": "priorityId",
        "type": "options",
        "options": [
          {
            "name": "Urgent",
            "value": 1
          },
          {
            "name": "High",
            "value": 2
          },
          {
            "name": "Medium",
            "value": 3
          },
          {
            "name": "Low",
            "value": 4
          },
          {
            "name": "No Priority",
            "value": 0
          }
        ],
        "default": 0
      },
      {
        "displayName": "State Name or ID",
        "name": "stateId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getStates"
        },
        "default": ""
      },
      {
        "displayName": "Team Name or ID",
        "name": "teamId",
        "type": "options",
        "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getTeams"
        },
        "default": ""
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
          "issue"
        ],
        "operation": [
          "update"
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
    "displayName": "Link",
    "name": "link",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "addLink"
        ]
      }
    }
  }
]', '[
  {
    "operation": "addComment",
    "name": "Add Comment",
    "description": "Add a comment to an issue"
  }
]', '[
  {
    "name": "linearApi",
    "required": true,
    "testedBy": "linearApiTest",
    "displayOptions": {
      "show": {
        "authentication": [
          "apiToken"
        ]
      }
    }
  },
  {
    "name": "linearOAuth2Api",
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
]', NULL, 1759383152);
