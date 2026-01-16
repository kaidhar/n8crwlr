-- Node Data Import for Cloudflare D1 (Part 86/525)
-- Generated: 2025-10-03T05:06:09.366Z
-- Nodes 86-86 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.discourse', 'n8n-nodes-base', 'Discourse', 'Consume Discourse API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "post",
    "options": [
      {
        "name": "Category",
        "value": "category"
      },
      {
        "name": "Group",
        "value": "group"
      },
      {
        "name": "Post",
        "value": "post"
      },
      {
        "name": "User",
        "value": "user"
      },
      {
        "name": "User Group",
        "value": "userGroup"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "description": "Choose an operation",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a category",
        "action": "Create a category"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many categories",
        "action": "Get many categories"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a category",
        "action": "Update a category"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "category"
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
    "description": "Name of the category",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "category"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Color",
    "name": "color",
    "type": "color",
    "default": "0000FF",
    "description": "Color of the category",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "category"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Text Color",
    "name": "textColor",
    "type": "color",
    "default": "0000FF",
    "description": "Text color of the category",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "category"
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
          "category"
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
          "category"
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
    "displayName": "Category ID",
    "name": "categoryId",
    "type": "string",
    "default": "",
    "description": "ID of the category",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "category"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "New name of the category",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "category"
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
        "displayName": "Color",
        "name": "color",
        "type": "color",
        "default": "0000FF",
        "description": "Color of the category"
      },
      {
        "displayName": "Text Color",
        "name": "textColor",
        "type": "color",
        "default": "0000FF",
        "description": "Text color of the category"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "category"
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
    "description": "Choose an operation",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a group",
        "action": "Create a group"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a group",
        "action": "Get a group"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many groups",
        "action": "Get many groups"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a group",
        "action": "Update a group"
      }
    ],
    "required": true,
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
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name of the group",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "get",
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
    "default": 50,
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
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Group ID",
    "name": "groupId",
    "type": "string",
    "default": "",
    "description": "ID of the group to update",
    "required": true,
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
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "New name of the group",
    "required": true,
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "description": "Choose an operation",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a post",
        "action": "Create a post"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a post",
        "action": "Get a post"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many posts",
        "action": "Get many posts"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a post",
        "action": "Update a post"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
    "description": "Title of the post",
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Content",
    "name": "content",
    "type": "string",
    "default": "",
    "description": "Content of the post",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
        "displayName": "Category Name or ID",
        "name": "category",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getCategories"
        },
        "default": "",
        "description": "ID of the category. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Reply To Post Number",
        "name": "reply_to_post_number",
        "type": "string",
        "default": "",
        "description": "The number of the post to reply to"
      },
      {
        "displayName": "Topic ID",
        "name": "topic_id",
        "type": "string",
        "default": "",
        "description": "ID of the topic"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "post"
        ]
      }
    }
  },
  {
    "displayName": "Post ID",
    "name": "postId",
    "type": "string",
    "default": "",
    "description": "ID of the post",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
          "post"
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
          "post"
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
    "displayName": "Post ID",
    "name": "postId",
    "type": "string",
    "default": "",
    "description": "ID of the post",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Content",
    "name": "content",
    "type": "string",
    "default": "",
    "description": "Content of the post. HTML is supported.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
        "displayName": "Edit Reason",
        "name": "edit_reason",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Cooked",
        "name": "cooked",
        "type": "boolean",
        "default": false
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
    "description": "Choose an operation",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a user",
        "action": "Create a user"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a user",
        "action": "Get a user"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many users",
        "action": "Get many users"
      }
    ],
    "required": true,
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
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name of the user to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "Email of the user to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Username",
    "name": "username",
    "type": "string",
    "default": "",
    "description": "The username of the user to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Password",
    "name": "password",
    "type": "string",
    "default": "",
    "description": "The password of the user to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "password": true
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Active",
        "name": "active",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Approved",
        "name": "approved",
        "type": "boolean",
        "default": false
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "By",
    "name": "by",
    "type": "options",
    "default": "username",
    "description": "What to search by",
    "options": [
      {
        "name": "Username",
        "value": "username"
      },
      {
        "name": "SSO External ID",
        "value": "externalId"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Username",
    "name": "username",
    "type": "string",
    "default": "",
    "description": "The username of the user to return",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "get"
        ],
        "by": [
          "username"
        ]
      }
    }
  },
  {
    "displayName": "SSO External ID",
    "name": "externalId",
    "type": "string",
    "default": "",
    "description": "Discourse SSO external ID",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "get"
        ],
        "by": [
          "externalId"
        ]
      }
    }
  },
  {
    "displayName": "Flag",
    "name": "flag",
    "type": "options",
    "default": "",
    "description": "User flags to search for",
    "options": [
      {
        "name": "Active",
        "value": "active"
      },
      {
        "name": "Blocked",
        "value": "blocked"
      },
      {
        "name": "New",
        "value": "new"
      },
      {
        "name": "Staff",
        "value": "staff"
      },
      {
        "name": "Suspect",
        "value": "suspect"
      },
      {
        "name": "Suspended",
        "value": "suspended"
      }
    ],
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
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Ascending",
        "name": "asc",
        "type": "boolean",
        "default": true,
        "description": "Whether to sort ascending"
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "options",
        "options": [
          {
            "name": "Created",
            "value": "created"
          },
          {
            "name": "Days Visited",
            "value": "days_visited"
          },
          {
            "name": "Email",
            "value": "email"
          },
          {
            "name": "Last Emailed",
            "value": "last_emailed"
          },
          {
            "name": "Posts",
            "value": "posts"
          },
          {
            "name": "Posts Read",
            "value": "posts_read"
          },
          {
            "name": "Read Time",
            "value": "read_time"
          },
          {
            "name": "Seen",
            "value": "seen"
          },
          {
            "name": "Topics Viewed",
            "value": "topics_viewed"
          },
          {
            "name": "Trust Level",
            "value": "trust_level"
          },
          {
            "name": "Username",
            "value": "username"
          }
        ],
        "default": "created",
        "description": "What to order by"
      },
      {
        "displayName": "Show Emails",
        "name": "showEmails",
        "type": "boolean",
        "default": false,
        "description": "Whether to include user email addresses"
      },
      {
        "displayName": "Stats",
        "name": "stats",
        "type": "boolean",
        "default": false,
        "description": "Whether to return user stats"
      }
    ],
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "add",
    "description": "Choose an operation",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Create a user to group",
        "action": "Add a user to a group"
      },
      {
        "name": "Remove",
        "value": "remove",
        "description": "Remove user from group",
        "action": "Remove a user from a group"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "userGroup"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Usernames",
    "name": "usernames",
    "type": "string",
    "default": "",
    "description": "Usernames to add to group. Multiples can be defined separated by comma.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "userGroup"
        ],
        "operation": [
          "add"
        ]
      }
    }
  },
  {
    "displayName": "Group ID",
    "name": "groupId",
    "type": "string",
    "default": "",
    "description": "ID of the group",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "userGroup"
        ],
        "operation": [
          "add"
        ]
      }
    }
  },
  {
    "displayName": "Usernames",
    "name": "usernames",
    "type": "string",
    "default": "",
    "description": "Usernames to remove from group. Multiples can be defined separated by comma.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "userGroup"
        ],
        "operation": [
          "remove"
        ]
      }
    }
  },
  {
    "displayName": "Group ID",
    "name": "groupId",
    "type": "string",
    "default": "",
    "description": "ID of the group to remove",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "userGroup"
        ],
        "operation": [
          "remove"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a category"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many categories"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a category"
  }
]', '[
  {
    "name": "discourseApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
