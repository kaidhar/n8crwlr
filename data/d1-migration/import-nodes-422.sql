-- Node Data Import for Cloudflare D1 (Part 422/525)
-- Generated: 2025-10-03T05:06:11.802Z
-- Nodes 422-422 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.zendeskTrigger', 'n8n-nodes-base', 'Zendesk Trigger', 'Handle Zendesk events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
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
    "displayName": "Service",
    "name": "service",
    "type": "options",
    "default": "support",
    "options": [
      {
        "name": "Support",
        "value": "support"
      }
    ],
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Field Names or IDs",
        "name": "fields",
        "description": "The fields to return the values of. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
        "type": "multiOptions",
        "default": [],
        "typeOptions": {
          "loadOptionsMethod": "getFields"
        }
      }
    ],
    "displayOptions": {
      "show": {
        "service": [
          "support"
        ]
      }
    }
  },
  {
    "displayName": "Conditions",
    "name": "conditions",
    "type": "fixedCollection",
    "default": {},
    "description": "The condition to set",
    "options": [
      {
        "name": "all",
        "displayName": "All",
        "values": [
          {
            "displayName": "Resource",
            "name": "resource",
            "type": "options",
            "noDataExpression": true,
            "options": [
              {
                "name": "Ticket",
                "value": "ticket"
              }
            ],
            "default": "ticket"
          },
          {
            "displayName": "Field",
            "name": "field",
            "type": "options",
            "displayOptions": {
              "show": {
                "resource": [
                  "ticket"
                ]
              }
            },
            "options": [
              {
                "name": "Assignee",
                "value": "assignee"
              },
              {
                "name": "Group",
                "value": "group"
              },
              {
                "name": "Priority",
                "value": "priority"
              },
              {
                "name": "Status",
                "value": "status"
              },
              {
                "name": "Type",
                "value": "type"
              }
            ],
            "default": "status"
          },
          {
            "displayName": "Operation",
            "name": "operation",
            "type": "options",
            "options": [
              {
                "name": "Changed",
                "value": "changed"
              },
              {
                "name": "Changed From",
                "value": "value_previous"
              },
              {
                "name": "Changed To",
                "value": "value"
              },
              {
                "name": "Greater Than",
                "value": "greater_than"
              },
              {
                "name": "Is",
                "value": "is"
              },
              {
                "name": "Is Not",
                "value": "is_not"
              },
              {
                "name": "Less Than",
                "value": "less_than"
              },
              {
                "name": "Not Changed",
                "value": "not_changed"
              },
              {
                "name": "Not Changed From",
                "value": "not_value_previous"
              },
              {
                "name": "Not Changed To",
                "value": "not_value"
              }
            ],
            "displayOptions": {
              "hide": {
                "field": [
                  "assignee"
                ]
              }
            },
            "default": "is"
          },
          {
            "displayName": "Operation",
            "name": "operation",
            "type": "options",
            "options": [
              {
                "name": "Changed",
                "value": "changed"
              },
              {
                "name": "Changed From",
                "value": "value_previous"
              },
              {
                "name": "Changed To",
                "value": "value"
              },
              {
                "name": "Is",
                "value": "is"
              },
              {
                "name": "Is Not",
                "value": "is_not"
              },
              {
                "name": "Not Changed",
                "value": "not_changed"
              },
              {
                "name": "Not Changed From",
                "value": "not_value_previous"
              },
              {
                "name": "Not Changed To",
                "value": "not_value"
              }
            ],
            "displayOptions": {
              "show": {
                "field": [
                  "assignee"
                ]
              }
            },
            "default": "is"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "displayOptions": {
              "show": {
                "field": [
                  "status"
                ]
              },
              "hide": {
                "operation": [
                  "changed",
                  "not_changed"
                ],
                "field": [
                  "assignee",
                  "group",
                  "priority",
                  "type"
                ]
              }
            },
            "options": [
              {
                "name": "Closed",
                "value": "closed"
              },
              {
                "name": "New",
                "value": "new"
              },
              {
                "name": "Open",
                "value": "open"
              },
              {
                "name": "Pending",
                "value": "pending"
              },
              {
                "name": "Solved",
                "value": "solved"
              }
            ],
            "default": "open"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "displayOptions": {
              "show": {
                "field": [
                  "type"
                ]
              },
              "hide": {
                "operation": [
                  "changed",
                  "not_changed"
                ],
                "field": [
                  "assignee",
                  "group",
                  "priority",
                  "status"
                ]
              }
            },
            "options": [
              {
                "name": "Question",
                "value": "question"
              },
              {
                "name": "Incident",
                "value": "incident"
              },
              {
                "name": "Problem",
                "value": "problem"
              },
              {
                "name": "Task",
                "value": "task"
              }
            ],
            "default": "question"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "displayOptions": {
              "show": {
                "field": [
                  "priority"
                ]
              },
              "hide": {
                "operation": [
                  "changed",
                  "not_changed"
                ],
                "field": [
                  "assignee",
                  "group",
                  "type",
                  "status"
                ]
              }
            },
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
              },
              {
                "name": "Urgent",
                "value": "urgent"
              }
            ],
            "default": "low"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getGroups"
            },
            "displayOptions": {
              "show": {
                "field": [
                  "group"
                ]
              },
              "hide": {
                "field": [
                  "assignee",
                  "priority",
                  "type",
                  "status"
                ]
              }
            },
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getUsers"
            },
            "displayOptions": {
              "show": {
                "field": [
                  "assignee"
                ]
              },
              "hide": {
                "field": [
                  "group",
                  "priority",
                  "type",
                  "status"
                ]
              }
            },
            "default": ""
          }
        ]
      },
      {
        "name": "any",
        "displayName": "Any",
        "values": [
          {
            "displayName": "Resource",
            "name": "resource",
            "type": "options",
            "noDataExpression": true,
            "options": [
              {
                "name": "Ticket",
                "value": "ticket"
              }
            ],
            "default": "ticket"
          },
          {
            "displayName": "Field",
            "name": "field",
            "type": "options",
            "displayOptions": {
              "show": {
                "resource": [
                  "ticket"
                ]
              }
            },
            "options": [
              {
                "name": "Assignee",
                "value": "assignee"
              },
              {
                "name": "Group",
                "value": "group"
              },
              {
                "name": "Priority",
                "value": "priority"
              },
              {
                "name": "Status",
                "value": "status"
              },
              {
                "name": "Type",
                "value": "type"
              }
            ],
            "default": "status"
          },
          {
            "displayName": "Operation",
            "name": "operation",
            "type": "options",
            "options": [
              {
                "name": "Changed",
                "value": "changed"
              },
              {
                "name": "Changed From",
                "value": "value_previous"
              },
              {
                "name": "Changed To",
                "value": "value"
              },
              {
                "name": "Greater Than",
                "value": "greater_than"
              },
              {
                "name": "Is",
                "value": "is"
              },
              {
                "name": "Is Not",
                "value": "is_not"
              },
              {
                "name": "Less Than",
                "value": "less_than"
              },
              {
                "name": "Not Changed",
                "value": "not_changed"
              },
              {
                "name": "Not Changed From",
                "value": "not_value_previous"
              },
              {
                "name": "Not Changed To",
                "value": "not_value"
              }
            ],
            "displayOptions": {
              "hide": {
                "field": [
                  "assignee"
                ]
              }
            },
            "default": "is"
          },
          {
            "displayName": "Operation",
            "name": "operation",
            "type": "options",
            "options": [
              {
                "name": "Changed",
                "value": "changed"
              },
              {
                "name": "Changed From",
                "value": "value_previous"
              },
              {
                "name": "Changed To",
                "value": "value"
              },
              {
                "name": "Is",
                "value": "is"
              },
              {
                "name": "Is Not",
                "value": "is_not"
              },
              {
                "name": "Not Changed",
                "value": "not_changed"
              },
              {
                "name": "Not Changed From",
                "value": "not_value_previous"
              },
              {
                "name": "Not Changed To",
                "value": "not_value"
              }
            ],
            "displayOptions": {
              "show": {
                "field": [
                  "assignee"
                ]
              }
            },
            "default": "is"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "displayOptions": {
              "show": {
                "field": [
                  "status"
                ]
              },
              "hide": {
                "operation": [
                  "changed",
                  "not_changed"
                ],
                "field": [
                  "assignee",
                  "group",
                  "priority",
                  "type"
                ]
              }
            },
            "options": [
              {
                "name": "Closed",
                "value": "closed"
              },
              {
                "name": "New",
                "value": "new"
              },
              {
                "name": "Open",
                "value": "open"
              },
              {
                "name": "Pending",
                "value": "pending"
              },
              {
                "name": "Solved",
                "value": "solved"
              }
            ],
            "default": "open"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "displayOptions": {
              "show": {
                "field": [
                  "type"
                ]
              },
              "hide": {
                "operation": [
                  "changed",
                  "not_changed"
                ],
                "field": [
                  "assignee",
                  "group",
                  "priority",
                  "status"
                ]
              }
            },
            "options": [
              {
                "name": "Question",
                "value": "question"
              },
              {
                "name": "Incident",
                "value": "incident"
              },
              {
                "name": "Problem",
                "value": "problem"
              },
              {
                "name": "Task",
                "value": "task"
              }
            ],
            "default": "question"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "displayOptions": {
              "show": {
                "field": [
                  "priority"
                ]
              },
              "hide": {
                "operation": [
                  "changed",
                  "not_changed"
                ],
                "field": [
                  "assignee",
                  "group",
                  "type",
                  "status"
                ]
              }
            },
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
              },
              {
                "name": "Urgent",
                "value": "urgent"
              }
            ],
            "default": "low"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getGroups"
            },
            "displayOptions": {
              "show": {
                "field": [
                  "group"
                ]
              },
              "hide": {
                "field": [
                  "assignee",
                  "priority",
                  "type",
                  "status"
                ]
              }
            },
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getUsers"
            },
            "displayOptions": {
              "show": {
                "field": [
                  "assignee"
                ]
              },
              "hide": {
                "field": [
                  "group",
                  "priority",
                  "type",
                  "status"
                ]
              }
            },
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "service": [
          "support"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  }
]', '[]', '[
  {
    "name": "zendeskApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "apiToken"
        ]
      }
    }
  },
  {
    "name": "zendeskOAuth2Api",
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
]', NULL, 1759383156);
