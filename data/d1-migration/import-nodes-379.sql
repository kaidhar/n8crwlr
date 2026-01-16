-- Node Data Import for Cloudflare D1 (Part 379/525)
-- Generated: 2025-10-03T05:06:11.286Z
-- Nodes 379-379 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.todoist', 'n8n-nodes-base', 'Todoist', 'Consume Todoist API', 'output', 'programmatic', 0, 0, NULL, 0, 0, 1, '2.1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "apiKey",
    "options": [
      {
        "name": "API Key",
        "value": "apiKey"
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
    "default": "task",
    "options": [
      {
        "name": "Task",
        "value": "task",
        "description": "Task resource"
      },
      {
        "name": "Project",
        "value": "project",
        "description": "Project resource"
      },
      {
        "name": "Section",
        "value": "section",
        "description": "Section resource"
      },
      {
        "name": "Comment",
        "value": "comment",
        "description": "Comment resource"
      },
      {
        "name": "Label",
        "value": "label",
        "description": "Label resource"
      },
      {
        "name": "Reminder",
        "value": "reminder",
        "description": "Reminder resource"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Close",
        "value": "close",
        "description": "Close a task",
        "action": "Close a task"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new task",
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
        "description": "Get a task",
        "action": "Get a task"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many tasks",
        "action": "Get many tasks"
      },
      {
        "name": "Move",
        "value": "move",
        "description": "Move a task",
        "action": "Move a task"
      },
      {
        "name": "Quick Add",
        "value": "quickAdd",
        "description": "Quick add a task using natural language",
        "action": "Quick add a task"
      },
      {
        "name": "Reopen",
        "value": "reopen",
        "description": "Reopen a task",
        "action": "Reopen a task"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a task",
        "action": "Update a task"
      }
    ],
    "required": true,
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Archive",
        "value": "archive",
        "description": "Archive a project",
        "action": "Archive a project"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new project",
        "action": "Create a project"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a project",
        "action": "Delete a project"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a project",
        "action": "Get a project"
      },
      {
        "name": "Get Collaborators",
        "value": "getCollaborators",
        "description": "Get project collaborators",
        "action": "Get project collaborators"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many projects",
        "action": "Get many projects"
      },
      {
        "name": "Unarchive",
        "value": "unarchive",
        "description": "Unarchive a project",
        "action": "Unarchive a project"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a project",
        "action": "Update a project"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ]
      }
    },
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
        "description": "Create a new section",
        "action": "Create a section"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a section",
        "action": "Delete a section"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a section",
        "action": "Get a section"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many sections",
        "action": "Get many sections"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a section",
        "action": "Update a section"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "section"
        ]
      }
    },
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
        "description": "Create a new comment",
        "action": "Create a comment"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a comment",
        "action": "Delete a comment"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a comment",
        "action": "Get a comment"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many comments",
        "action": "Get many comments"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a comment",
        "action": "Update a comment"
      }
    ],
    "required": true,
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new label",
        "action": "Create a label"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a label",
        "action": "Delete a label"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a label",
        "action": "Get a label"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many labels",
        "action": "Get many labels"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a label",
        "action": "Update a label"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "label"
        ]
      }
    },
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
        "description": "Create a new reminder",
        "action": "Create a reminder"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a reminder",
        "action": "Delete a reminder"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many reminders",
        "action": "Get many reminders"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a reminder",
        "action": "Update a reminder"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Task ID",
    "name": "taskId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "delete",
          "close",
          "get",
          "reopen",
          "update",
          "move"
        ]
      }
    }
  },
  {
    "displayName": "Project Name or ID",
    "name": "project",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The destination project. Choose from the list, or specify an ID.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "create",
          "move"
        ]
      }
    }
  },
  {
    "displayName": "Section Name or ID",
    "name": "section",
    "type": "options",
    "default": "",
    "description": "Section to which you want move the task. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "move"
        ]
      },
      "hide": {
        "@version": [
          {
            "_cnd": {
              "gte": 2.1
            }
          }
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSections",
      "loadOptionsDependsOn": [
        "project.value"
      ]
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Section Name or ID",
        "name": "section",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getSections",
          "loadOptionsDependsOn": [
            "project",
            "options.parent"
          ]
        },
        "default": "",
        "description": "The destination section. The task becomes the last root task of the section. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Parent Name or ID",
        "name": "parent",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getItems",
          "loadOptionsDependsOn": [
            "project",
            "options.section"
          ]
        },
        "default": "",
        "description": "The destination parent task. The task becomes the last child task of the parent task. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "move"
        ],
        "@version": [
          {
            "_cnd": {
              "gte": 2.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Label Names",
    "name": "labels",
    "type": "multiOptions",
    "default": [],
    "description": "Optional labels that will be assigned to a created task. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLabels"
    }
  },
  {
    "displayName": "Content",
    "name": "content",
    "type": "string",
    "default": "",
    "description": "Task content",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "Natural language text for quick adding task (e.g., \"Buy milk @Grocery #shopping tomorrow\"). It can include a due date in free form text, a project name starting with the \"#\" character (without spaces), a label starting with the \"@\" character, an assignee starting with the \"+\" character, a priority (e.g., p1), a deadline between \"{}\" (e.g. {in 3 days}), or a description starting from \"//\" until the end of the text.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "quickAdd"
        ]
      }
    },
    "typeOptions": {
      "rows": 3
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Note",
        "name": "note",
        "type": "string",
        "default": "",
        "description": "The content of the note"
      },
      {
        "displayName": "Reminder",
        "name": "reminder",
        "type": "string",
        "default": "",
        "description": "The date of the reminder, added in free form text"
      },
      {
        "displayName": "Auto Reminder",
        "name": "auto_reminder",
        "type": "boolean",
        "default": false,
        "description": "When this option is enabled, the default reminder will be added to the new item if it has a due date with time set"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "task"
        ],
        "operation": [
          "quickAdd"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "A description for the task"
      },
      {
        "displayName": "Due Date Time",
        "name": "dueDateTime",
        "type": "dateTime",
        "default": "",
        "description": "Specific date and time in RFC3339 format in UTC"
      },
      {
        "displayName": "Due String Locale",
        "name": "dueLang",
        "type": "string",
        "default": "",
        "description": "2-letter code specifying language in case due_string is not written in English"
      },
      {
        "displayName": "Due String",
        "name": "dueString",
        "type": "string",
        "default": "",
        "description": "Human defined task due date (ex.: “next Monday”, “Tomorrow”). Value is set using local (not UTC) time."
      },
      {
        "displayName": "Parent Name or ID",
        "name": "parentId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getItems",
          "loadOptionsDependsOn": [
            "project.value",
            "options.section"
          ]
        },
        "default": {},
        "description": "The parent task you want to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Priority",
        "name": "priority",
        "type": "number",
        "typeOptions": {
          "maxValue": 4,
          "minValue": 1
        },
        "default": 1,
        "description": "Task priority from 1 (normal) to 4 (urgent)"
      },
      {
        "displayName": "Section Name or ID",
        "name": "section",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getSections",
          "loadOptionsDependsOn": [
            "project.value"
          ]
        },
        "default": {},
        "description": "The section you want to operate on. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "number",
        "default": 0,
        "description": "Non-zero integer used to sort tasks under the same parent"
      },
      {
        "displayName": "Due Date",
        "name": "dueDate",
        "type": "string",
        "default": "",
        "placeholder": "YYYY-MM-DD",
        "description": "Specific date in YYYY-MM-DD format"
      },
      {
        "displayName": "Assignee ID",
        "name": "assigneeId",
        "type": "string",
        "default": "",
        "description": "Responsible user ID (for shared tasks)"
      },
      {
        "displayName": "Duration",
        "name": "duration",
        "type": "number",
        "default": 0,
        "description": "Positive integer for task duration (must be used with Duration Unit)"
      },
      {
        "displayName": "Duration Unit",
        "name": "durationUnit",
        "type": "options",
        "options": [
          {
            "name": "Minute",
            "value": "minute"
          },
          {
            "name": "Day",
            "value": "day"
          }
        ],
        "default": "minute",
        "description": "Unit of time for duration (must be used with Duration)"
      },
      {
        "displayName": "Deadline Date",
        "name": "deadlineDate",
        "type": "string",
        "default": "",
        "placeholder": "YYYY-MM-DD",
        "description": "Specific deadline date in YYYY-MM-DD format"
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
    "default": 50,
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
      "maxValue": 500
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Filter",
        "name": "filter",
        "type": "string",
        "default": "",
        "description": "Filter by any <a href=\"https://get.todoist.help/hc/en-us/articles/205248842\">supported filter.</a>"
      },
      {
        "displayName": "IDs",
        "name": "ids",
        "type": "string",
        "default": "",
        "description": "A list of the task IDs to retrieve, this should be a comma-separated list"
      },
      {
        "displayName": "Label Name or ID",
        "name": "labelId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getLabels"
        },
        "default": {},
        "description": "Filter tasks by label. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Lang",
        "name": "lang",
        "type": "string",
        "default": "",
        "description": "IETF language tag defining what language filter is written in, if differs from default English"
      },
      {
        "displayName": "Parent Name or ID",
        "name": "parentId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getItems",
          "loadOptionsDependsOn": [
            "filters.projectId",
            "filters.sectionId"
          ]
        },
        "default": "",
        "description": "Filter tasks by parent task ID. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Project Name or ID",
        "name": "projectId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getProjects"
        },
        "default": "",
        "description": "Filter tasks by project ID. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Section Name or ID",
        "name": "sectionId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getSections",
          "loadOptionsDependsOn": [
            "filters.projectId"
          ]
        },
        "default": "",
        "description": "Filter tasks by section ID. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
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
        "description": "Task content"
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "A description for the task"
      },
      {
        "displayName": "Due Date Time",
        "name": "dueDateTime",
        "type": "dateTime",
        "default": "",
        "description": "Specific date and time in RFC3339 format in UTC"
      },
      {
        "displayName": "Due String Locale",
        "name": "dueLang",
        "type": "string",
        "default": "",
        "description": "2-letter code specifying language in case due_string is not written in English"
      },
      {
        "displayName": "Due String",
        "name": "dueString",
        "type": "string",
        "default": "",
        "description": "Human defined task due date (ex.: “next Monday”, “Tomorrow”). Value is set using local (not UTC) time."
      },
      {
        "displayName": "Due String Locale",
        "name": "dueLang",
        "type": "string",
        "default": "",
        "description": "2-letter code specifying language in case due_string is not written in English"
      },
      {
        "displayName": "Label Names",
        "name": "labels",
        "type": "multiOptions",
        "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getLabels"
        },
        "default": []
      },
      {
        "displayName": "Priority",
        "name": "priority",
        "type": "number",
        "typeOptions": {
          "maxValue": 4,
          "minValue": 1
        },
        "default": 1,
        "description": "Task priority from 1 (normal) to 4 (urgent)"
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "number",
        "default": 0,
        "description": "Non-zero integer used to sort tasks under the same parent"
      },
      {
        "displayName": "Due Date",
        "name": "dueDate",
        "type": "string",
        "default": "",
        "placeholder": "YYYY-MM-DD",
        "description": "Specific date in YYYY-MM-DD format"
      },
      {
        "displayName": "Assignee ID",
        "name": "assigneeId",
        "type": "string",
        "default": "",
        "description": "Responsible user ID (for shared tasks)"
      },
      {
        "displayName": "Duration",
        "name": "duration",
        "type": "number",
        "default": 0,
        "description": "Positive integer for task duration (must be used with Duration Unit)"
      },
      {
        "displayName": "Duration Unit",
        "name": "durationUnit",
        "type": "options",
        "options": [
          {
            "name": "Minute",
            "value": "minute"
          },
          {
            "name": "Day",
            "value": "day"
          }
        ],
        "default": "minute",
        "description": "Unit of time for duration (must be used with Duration)"
      },
      {
        "displayName": "Deadline Date",
        "name": "deadlineDate",
        "type": "string",
        "default": "",
        "placeholder": "YYYY-MM-DD",
        "description": "Specific deadline date in YYYY-MM-DD format"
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
    "displayName": "Project ID",
    "name": "projectId",
    "type": "string",
    "default": "",
    "description": "The project ID - can be either a string or number",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "archive",
          "delete",
          "get",
          "getCollaborators",
          "unarchive",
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
    "description": "Name of the project",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "projectOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Color",
        "name": "color",
        "type": "options",
        "options": [
          {
            "name": "Berry Red",
            "value": "berry_red"
          },
          {
            "name": "Red",
            "value": "red"
          },
          {
            "name": "Orange",
            "value": "orange"
          },
          {
            "name": "Yellow",
            "value": "yellow"
          },
          {
            "name": "Olive Green",
            "value": "olive_green"
          },
          {
            "name": "Lime Green",
            "value": "lime_green"
          },
          {
            "name": "Green",
            "value": "green"
          },
          {
            "name": "Mint Green",
            "value": "mint_green"
          },
          {
            "name": "Teal",
            "value": "teal"
          },
          {
            "name": "Sky Blue",
            "value": "sky_blue"
          },
          {
            "name": "Light Blue",
            "value": "light_blue"
          },
          {
            "name": "Blue",
            "value": "blue"
          },
          {
            "name": "Grape",
            "value": "grape"
          },
          {
            "name": "Violet",
            "value": "violet"
          },
          {
            "name": "Lavender",
            "value": "lavender"
          },
          {
            "name": "Magenta",
            "value": "magenta"
          },
          {
            "name": "Salmon",
            "value": "salmon"
          },
          {
            "name": "Charcoal",
            "value": "charcoal"
          },
          {
            "name": "Grey",
            "value": "grey"
          },
          {
            "name": "Taupe",
            "value": "taupe"
          }
        ],
        "default": "",
        "description": "The color of the project"
      },
      {
        "displayName": "Is Favorite",
        "name": "is_favorite",
        "type": "boolean",
        "default": false,
        "description": "Whether the project is a favorite"
      },
      {
        "displayName": "Parent ID",
        "name": "parent_id",
        "type": "string",
        "default": "",
        "description": "Parent project ID"
      },
      {
        "displayName": "View Style",
        "name": "view_style",
        "type": "options",
        "options": [
          {
            "name": "List",
            "value": "list"
          },
          {
            "name": "Board",
            "value": "board"
          }
        ],
        "default": "list",
        "description": "The default view style of the project"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "projectUpdateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "Name of the project"
      },
      {
        "displayName": "Color",
        "name": "color",
        "type": "options",
        "options": [
          {
            "name": "Berry Red",
            "value": "berry_red"
          },
          {
            "name": "Red",
            "value": "red"
          },
          {
            "name": "Orange",
            "value": "orange"
          },
          {
            "name": "Yellow",
            "value": "yellow"
          },
          {
            "name": "Olive Green",
            "value": "olive_green"
          },
          {
            "name": "Lime Green",
            "value": "lime_green"
          },
          {
            "name": "Green",
            "value": "green"
          },
          {
            "name": "Mint Green",
            "value": "mint_green"
          },
          {
            "name": "Teal",
            "value": "teal"
          },
          {
            "name": "Sky Blue",
            "value": "sky_blue"
          },
          {
            "name": "Light Blue",
            "value": "light_blue"
          },
          {
            "name": "Blue",
            "value": "blue"
          },
          {
            "name": "Grape",
            "value": "grape"
          },
          {
            "name": "Violet",
            "value": "violet"
          },
          {
            "name": "Lavender",
            "value": "lavender"
          },
          {
            "name": "Magenta",
            "value": "magenta"
          },
          {
            "name": "Salmon",
            "value": "salmon"
          },
          {
            "name": "Charcoal",
            "value": "charcoal"
          },
          {
            "name": "Grey",
            "value": "grey"
          },
          {
            "name": "Taupe",
            "value": "taupe"
          }
        ],
        "default": "",
        "description": "The color of the project"
      },
      {
        "displayName": "Is Favorite",
        "name": "is_favorite",
        "type": "boolean",
        "default": false,
        "description": "Whether the project is a favorite"
      },
      {
        "displayName": "View Style",
        "name": "view_style",
        "type": "options",
        "options": [
          {
            "name": "List",
            "value": "list"
          },
          {
            "name": "Board",
            "value": "board"
          }
        ],
        "default": "list",
        "description": "The default view style of the project"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Section ID",
    "name": "sectionId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "section"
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
    "displayName": "Project Name or ID",
    "name": "sectionProject",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The project to add the section to",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "section"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "sectionName",
    "type": "string",
    "default": "",
    "description": "Name of the section",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "section"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "sectionOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Order",
        "name": "order",
        "type": "number",
        "default": 0,
        "description": "The order of the section"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "section"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "sectionUpdateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "Name of the section"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "section"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "sectionFilters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Project Name or ID",
        "name": "project_id",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getProjects"
        },
        "default": "",
        "description": "Filter sections by project. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "section"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Comment ID",
    "name": "commentId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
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
    "displayName": "Task ID",
    "name": "commentTaskId",
    "type": "string",
    "default": "",
    "description": "The ID of the task to comment on",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Content",
    "name": "commentContent",
    "type": "string",
    "default": "",
    "description": "Comment content",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "rows": 3
    }
  },
  {
    "displayName": "Update Fields",
    "name": "commentUpdateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Content",
        "name": "content",
        "type": "string",
        "typeOptions": {
          "rows": 3
        },
        "default": "",
        "description": "Comment content"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "commentFilters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Task ID",
        "name": "task_id",
        "type": "string",
        "default": "",
        "description": "Filter comments by task ID"
      },
      {
        "displayName": "Project ID",
        "name": "project_id",
        "type": "string",
        "default": "",
        "description": "Filter comments by project ID"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "comment"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Label ID",
    "name": "labelId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "label"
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
    "displayName": "Name",
    "name": "labelName",
    "type": "string",
    "default": "",
    "description": "Name of the label",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "label"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "labelOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Color",
        "name": "color",
        "type": "options",
        "options": [
          {
            "name": "Berry Red",
            "value": "berry_red"
          },
          {
            "name": "Red",
            "value": "red"
          },
          {
            "name": "Orange",
            "value": "orange"
          },
          {
            "name": "Yellow",
            "value": "yellow"
          },
          {
            "name": "Olive Green",
            "value": "olive_green"
          },
          {
            "name": "Lime Green",
            "value": "lime_green"
          },
          {
            "name": "Green",
            "value": "green"
          },
          {
            "name": "Mint Green",
            "value": "mint_green"
          },
          {
            "name": "Teal",
            "value": "teal"
          },
          {
            "name": "Sky Blue",
            "value": "sky_blue"
          },
          {
            "name": "Light Blue",
            "value": "light_blue"
          },
          {
            "name": "Blue",
            "value": "blue"
          },
          {
            "name": "Grape",
            "value": "grape"
          },
          {
            "name": "Violet",
            "value": "violet"
          },
          {
            "name": "Lavender",
            "value": "lavender"
          },
          {
            "name": "Magenta",
            "value": "magenta"
          },
          {
            "name": "Salmon",
            "value": "salmon"
          },
          {
            "name": "Charcoal",
            "value": "charcoal"
          },
          {
            "name": "Grey",
            "value": "grey"
          },
          {
            "name": "Taupe",
            "value": "taupe"
          }
        ],
        "default": "",
        "description": "The color of the label"
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "number",
        "default": 0,
        "description": "Label order"
      },
      {
        "displayName": "Is Favorite",
        "name": "is_favorite",
        "type": "boolean",
        "default": false,
        "description": "Whether the label is a favorite"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "label"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "labelUpdateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "Name of the label"
      },
      {
        "displayName": "Color",
        "name": "color",
        "type": "options",
        "options": [
          {
            "name": "Berry Red",
            "value": "berry_red"
          },
          {
            "name": "Red",
            "value": "red"
          },
          {
            "name": "Orange",
            "value": "orange"
          },
          {
            "name": "Yellow",
            "value": "yellow"
          },
          {
            "name": "Olive Green",
            "value": "olive_green"
          },
          {
            "name": "Lime Green",
            "value": "lime_green"
          },
          {
            "name": "Green",
            "value": "green"
          },
          {
            "name": "Mint Green",
            "value": "mint_green"
          },
          {
            "name": "Teal",
            "value": "teal"
          },
          {
            "name": "Sky Blue",
            "value": "sky_blue"
          },
          {
            "name": "Light Blue",
            "value": "light_blue"
          },
          {
            "name": "Blue",
            "value": "blue"
          },
          {
            "name": "Grape",
            "value": "grape"
          },
          {
            "name": "Violet",
            "value": "violet"
          },
          {
            "name": "Lavender",
            "value": "lavender"
          },
          {
            "name": "Magenta",
            "value": "magenta"
          },
          {
            "name": "Salmon",
            "value": "salmon"
          },
          {
            "name": "Charcoal",
            "value": "charcoal"
          },
          {
            "name": "Grey",
            "value": "grey"
          },
          {
            "name": "Taupe",
            "value": "taupe"
          }
        ],
        "default": "",
        "description": "The color of the label"
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "number",
        "default": 0,
        "description": "Label order"
      },
      {
        "displayName": "Is Favorite",
        "name": "is_favorite",
        "type": "boolean",
        "default": false,
        "description": "Whether the label is a favorite"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "label"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Reminder ID",
    "name": "reminderId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "delete",
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Task ID",
    "name": "itemId",
    "type": "string",
    "default": "",
    "description": "The ID of the task to attach reminder to",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Due Date Type",
    "name": "dueDateType",
    "type": "options",
    "default": "natural_language",
    "description": "How to specify when the reminder should trigger",
    "options": [
      {
        "name": "Natural Language",
        "value": "natural_language",
        "description": "Human-readable date and time (e.g., \"tomorrow 2pm\")"
      },
      {
        "name": "Full-Day Date",
        "value": "full_day",
        "description": "Date without specific time (floating)"
      },
      {
        "name": "Floating Date with Time",
        "value": "floating_time",
        "description": "Date and time without timezone"
      },
      {
        "name": "Fixed Timezone Date with Time",
        "value": "fixed_timezone",
        "description": "Date and time with specific timezone"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Natural Language Representation",
    "name": "natural_language_representation",
    "type": "string",
    "default": "",
    "description": "Human-readable date and time",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ],
        "dueDateType": [
          "natural_language"
        ]
      }
    }
  },
  {
    "displayName": "Date",
    "name": "date",
    "type": "string",
    "default": "",
    "description": "Full-day date in YYYY-MM-DD format",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ],
        "dueDateType": [
          "full_day"
        ]
      }
    }
  },
  {
    "displayName": "Date Time",
    "name": "datetime",
    "type": "dateTime",
    "default": "",
    "description": "Floating date and time (no timezone)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ],
        "dueDateType": [
          "floating_time"
        ]
      }
    }
  },
  {
    "displayName": "Date Time",
    "name": "datetime",
    "type": "dateTime",
    "default": "",
    "description": "Date and time with timezone",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ],
        "dueDateType": [
          "fixed_timezone"
        ]
      }
    }
  },
  {
    "displayName": "Timezone",
    "name": "timezone",
    "type": "string",
    "default": "",
    "description": "Timezone for the fixed timezone date",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ],
        "dueDateType": [
          "fixed_timezone"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "reminderOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "options": [
          {
            "name": "Absolute",
            "value": "absolute"
          },
          {
            "name": "Relative",
            "value": "relative"
          }
        ],
        "default": "absolute",
        "description": "The reminder type"
      },
      {
        "displayName": "Minute Offset",
        "name": "minute_offset",
        "type": "number",
        "default": 0,
        "description": "Minutes before the task due date"
      },
      {
        "displayName": "Notify User ID",
        "name": "notify_uid",
        "type": "string",
        "default": "",
        "description": "User ID to notify (for shared tasks)"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "reminderUpdateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Due",
        "name": "due",
        "type": "collection",
        "placeholder": "Add Due Date Option",
        "default": {},
        "options": [
          {
            "displayName": "Natural Language",
            "name": "string",
            "type": "string",
            "default": "",
            "placeholder": "e.g., \"tomorrow 2pm\", \"monday 10:45am\"",
            "description": "Human-readable date and time"
          },
          {
            "displayName": "Date",
            "name": "date",
            "type": "string",
            "default": "",
            "placeholder": "YYYY-MM-DD",
            "description": "Specific date in YYYY-MM-DD format"
          },
          {
            "displayName": "Date Time",
            "name": "datetime",
            "type": "dateTime",
            "default": "",
            "description": "Specific date and time"
          },
          {
            "displayName": "Timezone",
            "name": "timezone",
            "type": "string",
            "default": "",
            "placeholder": "e.g., \"America/New_York\"",
            "description": "Timezone for the reminder"
          }
        ],
        "description": "When the reminder should trigger"
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "options": [
          {
            "name": "Absolute",
            "value": "absolute"
          },
          {
            "name": "Relative",
            "value": "relative"
          }
        ],
        "default": "absolute",
        "description": "The reminder type"
      },
      {
        "displayName": "Minute Offset",
        "name": "minute_offset",
        "type": "number",
        "default": 0,
        "description": "Minutes before the task due date"
      },
      {
        "displayName": "Notify User ID",
        "name": "notify_uid",
        "type": "string",
        "default": "",
        "description": "User ID to notify (for shared tasks)"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "reminder"
        ],
        "operation": [
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "close",
    "name": "Close",
    "description": "Close a task"
  },
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new task"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a task"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a task"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many tasks"
  },
  {
    "operation": "move",
    "name": "Move",
    "description": "Move a task"
  },
  {
    "operation": "quickAdd",
    "name": "Quick Add",
    "description": "Quick add a task using natural language"
  },
  {
    "operation": "reopen",
    "name": "Reopen",
    "description": "Reopen a task"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a task"
  }
]', '[
  {
    "name": "todoistApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "apiKey"
        ]
      }
    }
  },
  {
    "name": "todoistOAuth2Api",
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
]', NULL, 1759383155);
