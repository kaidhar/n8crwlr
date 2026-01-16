-- Node Data Import for Cloudflare D1 (Part 248/525)
-- Generated: 2025-10-03T05:06:10.392Z
-- Nodes 248-248 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.microsoftToDo', 'n8n-nodes-base', 'Microsoft To Do', 'Consume Microsoft To Do API.', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "task",
    "options": [
      {
        "name": "Linked Resource",
        "value": "linkedResource"
      },
      {
        "name": "List",
        "value": "list"
      },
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
    "default": "get",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "action": "Create a linked resource"
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a linked resource"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a linked resource"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many linked resources"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a linked resource"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "linkedResource"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Task List Name or ID",
    "name": "taskListId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create",
          "delete",
          "get",
          "getAll",
          "update"
        ],
        "resource": [
          "linkedResource"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTaskLists"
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
          "create",
          "delete",
          "get",
          "getAll",
          "update"
        ],
        "resource": [
          "linkedResource"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "displayName",
    "type": "string",
    "default": "",
    "description": "Field indicating title of the linked entity",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "linkedResource"
        ]
      }
    }
  },
  {
    "displayName": "Application Name",
    "name": "applicationName",
    "type": "string",
    "default": "",
    "description": "App name of the source that is sending the linked entity",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "linkedResource"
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
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "default": "",
        "description": "ID of the object that is associated with this task on the third-party/partner system"
      },
      {
        "displayName": "Web URL",
        "name": "webUrl",
        "type": "string",
        "default": "",
        "description": "Deeplink to the linked entity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "linkedResource"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Linked Resource ID",
    "name": "linkedResourceId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "linkedResource"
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
          "linkedResource"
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
          "linkedResource"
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
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Application Name",
        "name": "applicationName",
        "type": "string",
        "default": "",
        "description": "App name of the source that is sending the linked entity"
      },
      {
        "displayName": "Name",
        "name": "displayName",
        "type": "string",
        "default": "",
        "description": "Field indicating title of the linked entity"
      },
      {
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "default": "",
        "description": "ID of the object that is associated with this task on the third-party/partner system"
      },
      {
        "displayName": "Web URL",
        "name": "webUrl",
        "type": "string",
        "default": "",
        "description": "Deeplink to the linked entity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "linkedResource"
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
        "name": "Create",
        "value": "create",
        "action": "Create a task"
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a task"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a task"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many tasks"
      },
      {
        "name": "Update",
        "value": "update",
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
    "displayName": "List Name or ID",
    "name": "taskListId",
    "type": "options",
    "default": "",
    "description": "The identifier of the list, unique in the user''s mailbox. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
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
      "loadOptionsMethod": "getTaskLists"
    }
  },
  {
    "displayName": "Subject",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "A brief description of the task",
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
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Content",
        "name": "content",
        "type": "string",
        "default": "",
        "description": "The content of the task"
      },
      {
        "displayName": "Due",
        "name": "dueDateTime",
        "type": "dateTime",
        "default": "",
        "description": "The date in the specified time zone that the task is to be finished"
      },
      {
        "displayName": "Reminder",
        "name": "reminderDateTime",
        "type": "dateTime",
        "default": "",
        "description": "The date in the specified time zone that the task is to be reminded"
      },
      {
        "displayName": "Importance",
        "name": "importance",
        "type": "options",
        "options": [
          {
            "name": "Low",
            "value": "low"
          },
          {
            "name": "Normal",
            "value": "normal"
          },
          {
            "name": "High",
            "value": "high"
          }
        ],
        "default": "normal",
        "description": "The importance of the task"
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Not Started",
            "value": "notStarted"
          },
          {
            "name": "In Progress",
            "value": "inProgress"
          },
          {
            "name": "Completed",
            "value": "completed"
          },
          {
            "name": "Waiting On Others",
            "value": "waitingOnOthers"
          },
          {
            "name": "Deferred",
            "value": "deferred"
          }
        ],
        "default": "notStarted",
        "description": "Indicates the state or progress of the task"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "List Name or ID",
    "name": "taskListId",
    "type": "options",
    "default": "",
    "description": "The identifier of the list, unique in the user''s mailbox. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete",
          "get",
          "getAll",
          "update"
        ],
        "resource": [
          "task"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTaskLists"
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
          "delete",
          "get",
          "update"
        ],
        "resource": [
          "task"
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
          "task"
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
          "task"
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
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Content",
        "name": "content",
        "type": "string",
        "default": "",
        "description": "The content of the task"
      },
      {
        "displayName": "Due Date Time",
        "name": "dueDateTime",
        "type": "dateTime",
        "default": "",
        "description": "The date in the specified time zone that the task is to be finished"
      },
      {
        "displayName": "Reminder",
        "name": "reminderDateTime",
        "type": "dateTime",
        "default": "",
        "description": "The date in the specified time zone that the task is to be reminded"
      },
      {
        "displayName": "Importance",
        "name": "importance",
        "type": "options",
        "options": [
          {
            "name": "Low",
            "value": "low"
          },
          {
            "name": "Normal",
            "value": "normal"
          },
          {
            "name": "High",
            "value": "high"
          }
        ],
        "default": "normal",
        "description": "The importance of the task"
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Not Started",
            "value": "notStarted"
          },
          {
            "name": "In Progress",
            "value": "inProgress"
          },
          {
            "name": "Completed",
            "value": "completed"
          },
          {
            "name": "Waiting On Others",
            "value": "waitingOnOthers"
          },
          {
            "name": "Deferred",
            "value": "deferred"
          }
        ],
        "default": "notStarted",
        "description": "Indicates the state or progress of the task"
      },
      {
        "displayName": "Subject",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "A brief description of the task"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "task"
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
        "name": "Create",
        "value": "create",
        "action": "Create a list"
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete a list"
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get a list"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many lists"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a list"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "list"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "List Name",
    "name": "displayName",
    "type": "string",
    "default": "",
    "description": "List display name",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "list"
        ]
      }
    }
  },
  {
    "displayName": "List ID",
    "name": "listId",
    "type": "string",
    "default": "",
    "description": "The identifier of the list, unique in the user''s mailbox",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete",
          "get",
          "update"
        ],
        "resource": [
          "list"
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
          "list"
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
          "list"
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
    "displayName": "New List Name",
    "name": "displayName",
    "type": "string",
    "default": "",
    "description": "List display name",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "list"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create"
  },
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
    "name": "microsoftToDoOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
