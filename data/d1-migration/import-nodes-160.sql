-- Node Data Import for Cloudflare D1 (Part 160/525)
-- Generated: 2025-10-03T05:06:09.863Z
-- Nodes 160-160 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleTasks', 'n8n-nodes-base', 'Google Tasks', 'Consume Google Tasks API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "task",
    "options": [
      {
        "name": "Task",
        "value": "task"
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
        "description": "Add a task to tasklist",
        "action": "Create a task"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a task",
        "action": "Delete a task"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve a task",
        "action": "Get a task"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many tasks from a tasklist",
        "action": "Get many tasks"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a task",
        "action": "Update a task"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "TaskList Name or ID",
    "name": "task",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "task"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTasks"
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Title of the task",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "task"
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
        "displayName": "Completion Date",
        "name": "completed",
        "type": "dateTime",
        "default": "",
        "description": "Completion date of the task (as a RFC 3339 timestamp). This field is omitted if the task has not been completed."
      },
      {
        "displayName": "Deleted",
        "name": "deleted",
        "type": "boolean",
        "default": false,
        "description": "Whether the task has been deleted"
      },
      {
        "displayName": "Due Date",
        "name": "dueDate",
        "type": "dateTime",
        "default": "",
        "description": "Due date of the task"
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": "",
        "description": "Additional Notes"
      },
      {
        "displayName": "Parent",
        "name": "parent",
        "type": "string",
        "default": "",
        "description": "Parent task identifier. If the task is created at the top level, this parameter is omitted."
      },
      {
        "displayName": "Previous",
        "name": "previous",
        "type": "string",
        "default": "",
        "description": "Previous sibling task identifier. If the task is created at the first position among its siblings, this parameter is omitted."
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Needs Action",
            "value": "needsAction"
          },
          {
            "name": "Completed",
            "value": "completed"
          }
        ],
        "default": "",
        "description": "Current status of the task"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "task"
        ]
      }
    }
  },
  {
    "displayName": "TaskList Name or ID",
    "name": "task",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ],
        "resource": [
          "task"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTasks"
    }
  },
  {
    "displayName": "Task ID",
    "name": "taskId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ],
        "resource": [
          "task"
        ]
      }
    }
  },
  {
    "displayName": "TaskList Name or ID",
    "name": "task",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "task"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTasks"
    }
  },
  {
    "displayName": "Task ID",
    "name": "taskId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "task"
        ]
      }
    }
  },
  {
    "displayName": "TaskList Name or ID",
    "name": "task",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "task"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTasks"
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
        ],
        "resource": [
          "task"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 20,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "task"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Completed Max",
        "name": "completedMax",
        "type": "dateTime",
        "default": "",
        "description": "Upper bound for a task completion date (as a RFC 3339 timestamp) to filter by"
      },
      {
        "displayName": "Completed Min",
        "name": "completedMin",
        "type": "dateTime",
        "default": "",
        "description": "Lower bound for a task completion date (as a RFC 3339 timestamp) to filter by"
      },
      {
        "displayName": "Due Min",
        "name": "dueMin",
        "type": "dateTime",
        "default": "",
        "description": "Lower bound for a task due date (as a RFC 3339 timestamp) to filter by"
      },
      {
        "displayName": "Due Max",
        "name": "dueMax",
        "type": "dateTime",
        "default": "",
        "description": "Upper bound for a task due date (as a RFC 3339 timestamp) to filter by"
      },
      {
        "displayName": "Show Completed",
        "name": "showCompleted",
        "type": "boolean",
        "default": true,
        "description": "Whether completed tasks are returned in the result. <strong>Show Hidden</strong> must also be True to show tasks completed in first party clients such as the web UI or Google''s mobile apps."
      },
      {
        "displayName": "Show Deleted",
        "name": "showDeleted",
        "type": "boolean",
        "default": false,
        "description": "Whether deleted tasks are returned in the result"
      },
      {
        "displayName": "Show Hidden",
        "name": "showHidden",
        "type": "boolean",
        "default": false,
        "description": "Whether hidden tasks are returned in the result"
      },
      {
        "displayName": "Updated Min",
        "name": "updatedMin",
        "type": "dateTime",
        "default": "",
        "description": "Lower bound for a task last modification time (as a RFC 3339 timestamp) to filter by"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "task"
        ]
      }
    }
  },
  {
    "displayName": "TaskList Name or ID",
    "name": "task",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "task"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTasks"
    }
  },
  {
    "displayName": "Task ID",
    "name": "taskId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "task"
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
        "displayName": "Completion Date",
        "name": "completed",
        "type": "dateTime",
        "default": "",
        "description": "Completion date of the task (as a RFC 3339 timestamp). This field is omitted if the task has not been completed."
      },
      {
        "displayName": "Deleted",
        "name": "deleted",
        "type": "boolean",
        "default": false,
        "description": "Whether the task has been deleted"
      },
      {
        "displayName": "Due Date",
        "name": "dueDate",
        "type": "dateTime",
        "default": "",
        "description": "Due date of the task"
      },
      {
        "displayName": "Notes",
        "name": "notes",
        "type": "string",
        "default": "",
        "description": "Additional Notes"
      },
      {
        "displayName": "Previous",
        "name": "previous",
        "type": "string",
        "default": "",
        "description": "Previous sibling task identifier. If the task is created at the first position among its siblings, this parameter is omitted."
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Needs Update",
            "value": "needsAction"
          },
          {
            "name": "Completed",
            "value": "completed"
          }
        ],
        "default": "",
        "description": "Current status of the task"
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Title of the task"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "task"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Add a task to tasklist"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a task"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Retrieve a task"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Retrieve many tasks from a tasklist"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a task"
  }
]', '[
  {
    "name": "googleTasksOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
