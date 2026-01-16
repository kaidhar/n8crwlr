-- Node Data Import for Cloudflare D1 (Part 39/525)
-- Generated: 2025-10-03T05:06:09.113Z
-- Nodes 39-39 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.beeminder', 'n8n-nodes-base', 'Beeminder', 'Consume Beeminder API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
    "default": "datapoint",
    "options": [
      {
        "name": "Charge",
        "value": "charge"
      },
      {
        "name": "Datapoint",
        "value": "datapoint"
      },
      {
        "name": "Goal",
        "value": "goal"
      },
      {
        "name": "User",
        "value": "user"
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
        "name": "Create",
        "value": "create",
        "description": "Create a charge",
        "action": "Create a charge"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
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
        "description": "Create datapoint for goal",
        "action": "Create datapoint for goal"
      },
      {
        "name": "Create All",
        "value": "createAll",
        "description": "Create multiple datapoints at once",
        "action": "Create multiple datapoints at once"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a datapoint",
        "action": "Delete a datapoint"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a single datapoint",
        "action": "Get a single datapoint"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many datapoints for a goal",
        "action": "Get many datapoints for a goal"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a datapoint",
        "action": "Update a datapoint"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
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
        "name": "Create",
        "value": "create",
        "description": "Create a new goal",
        "action": "Create a new goal"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a specific goal",
        "action": "Get a specific goal"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many goals",
        "action": "Get many goals"
      },
      {
        "name": "Get Archived",
        "value": "getArchived",
        "description": "Get archived goals",
        "action": "Get archived goals"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a goal",
        "action": "Update a goal"
      },
      {
        "name": "Refresh",
        "value": "refresh",
        "description": "Refresh goal data",
        "action": "Refresh goal data"
      },
      {
        "name": "Short Circuit",
        "value": "shortCircuit",
        "description": "Short circuit pledge",
        "action": "Short circuit pledge"
      },
      {
        "name": "Step Down",
        "value": "stepDown",
        "description": "Step down pledge",
        "action": "Step down pledge"
      },
      {
        "name": "Cancel Step Down",
        "value": "cancelStepDown",
        "action": "Cancel step down"
      },
      {
        "name": "Uncle",
        "value": "uncle",
        "description": "Derail a goal and charge the pledge amount",
        "action": "Derail a goal and charge the pledge amount"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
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
        "description": "Get user information",
        "action": "Get user information"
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
    "displayName": "Goal Name or ID",
    "name": "goalName",
    "type": "options",
    "default": "",
    "description": "The name of the goal. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getGoals"
    }
  },
  {
    "displayName": "Goal Name or ID",
    "name": "goalName",
    "type": "options",
    "default": "",
    "description": "The name of the goal to derail. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "uncle"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getGoals"
    }
  },
  {
    "displayName": "Goal Name or ID",
    "name": "goalName",
    "type": "options",
    "default": "",
    "description": "The name of the goal. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "get",
          "update",
          "refresh",
          "shortCircuit",
          "stepDown",
          "cancelStepDown"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getGoals"
    }
  },
  {
    "displayName": "Amount",
    "name": "amount",
    "type": "number",
    "default": 0,
    "description": "Charge amount in USD",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Datapoints",
    "name": "datapoints",
    "type": "json",
    "default": "[]",
    "description": "Array of datapoint objects to create. Each object should contain value and optionally timestamp, comment, etc.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
        ],
        "operation": [
          "createAll"
        ]
      }
    }
  },
  {
    "displayName": "Goal Slug",
    "name": "slug",
    "type": "string",
    "default": "",
    "description": "Unique identifier for the goal",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Goal Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Human-readable title for the goal",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Goal Type",
    "name": "goal_type",
    "type": "options",
    "default": "hustler",
    "description": "Type of goal. <a href=\"https://api.beeminder.com/#attributes-2\">More info here.</a>.",
    "options": [
      {
        "name": "Hustler",
        "value": "hustler"
      },
      {
        "name": "Biker",
        "value": "biker"
      },
      {
        "name": "Fatloser",
        "value": "fatloser"
      },
      {
        "name": "Gainer",
        "value": "gainer"
      },
      {
        "name": "Inboxer",
        "value": "inboxer"
      },
      {
        "name": "Drinker",
        "value": "drinker"
      },
      {
        "name": "Custom",
        "value": "custom"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Goal Units",
    "name": "gunits",
    "type": "string",
    "default": "",
    "description": "Units for the goal (e.g., \"hours\", \"pages\", \"pounds\")",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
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
          "datapoint"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 30,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "datapoint"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 300
    }
  },
  {
    "displayName": "Value",
    "name": "value",
    "type": "number",
    "default": 1,
    "description": "Datapoint value to send",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Datapoint ID",
    "name": "datapointId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
        ],
        "operation": [
          "update",
          "delete",
          "get"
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
        "displayName": "Comment",
        "name": "comment",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "placeholder": "",
        "description": "Defaults to \"now\" if none is passed in, or the existing timestamp if the datapoint is being updated rather than created"
      },
      {
        "displayName": "Request ID",
        "name": "requestid",
        "type": "string",
        "default": "",
        "placeholder": "",
        "description": "String to uniquely identify a datapoint"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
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
        "displayName": "Note",
        "name": "note",
        "type": "string",
        "default": "",
        "description": "Charge explanation"
      },
      {
        "displayName": "Dry Run",
        "name": "dryrun",
        "type": "boolean",
        "default": false,
        "description": "Whether to test charge creation without actually charging"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "charge"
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
        "displayName": "Goal Date",
        "name": "goaldate",
        "type": "dateTime",
        "default": null,
        "description": "Target date for the goal"
      },
      {
        "displayName": "Goal Value",
        "name": "goalval",
        "type": "number",
        "default": null,
        "description": "Target value for the goal"
      },
      {
        "displayName": "Rate",
        "name": "rate",
        "type": "number",
        "default": null,
        "description": "Rate of progress (units per day)"
      },
      {
        "displayName": "Initial Value",
        "name": "initval",
        "type": "number",
        "default": 0,
        "description": "Initial value for today''s date"
      },
      {
        "displayName": "Secret",
        "name": "secret",
        "type": "boolean",
        "default": false,
        "description": "Whether the goal is secret"
      },
      {
        "displayName": "Data Public",
        "name": "datapublic",
        "type": "boolean",
        "default": false,
        "description": "Whether the data is public"
      },
      {
        "displayName": "Data Source",
        "name": "datasource",
        "type": "options",
        "options": [
          {
            "name": "API",
            "value": "api"
          },
          {
            "name": "IFTTT",
            "value": "ifttt"
          },
          {
            "name": "Zapier",
            "value": "zapier"
          },
          {
            "name": "Manual",
            "value": "manual"
          }
        ],
        "default": "manual",
        "description": "Data source for the goal"
      },
      {
        "displayName": "Dry Run",
        "name": "dryrun",
        "type": "boolean",
        "default": false,
        "description": "Whether to test the endpoint without actually creating a goal"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "json",
        "default": "[]",
        "description": "Array of alphanumeric tags for the goal. Replaces existing tags.",
        "placeholder": "[\"tag1\", \"tag2\"]"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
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
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Human-readable title for the goal"
      },
      {
        "displayName": "Y-Axis",
        "name": "yaxis",
        "type": "string",
        "default": "",
        "description": "Y-axis label for the goal graph"
      },
      {
        "displayName": "Tmin",
        "name": "tmin",
        "type": "string",
        "default": "",
        "placeholder": "yyyy-mm-dd",
        "description": "Minimum date for the goal in format yyyy-mm-dd"
      },
      {
        "displayName": "Tmax",
        "name": "tmax",
        "type": "string",
        "default": "",
        "placeholder": "yyyy-mm-dd",
        "description": "Maximum date for the goal in format yyyy-mm-dd"
      },
      {
        "displayName": "Secret",
        "name": "secret",
        "type": "boolean",
        "default": false,
        "description": "Whether the goal is secret"
      },
      {
        "displayName": "Data Public",
        "name": "datapublic",
        "type": "boolean",
        "default": false,
        "description": "Whether the data is public"
      },
      {
        "displayName": "Road All",
        "name": "roadall",
        "type": "json",
        "default": "[]",
        "description": "Array of arrays defining the bright red line. Each sub-array contains [date, value, rate] with exactly one field null.",
        "placeholder": "[[\"2023-01-01\", 0, null], [null, 100, 1]]"
      },
      {
        "displayName": "Data Source",
        "name": "datasource",
        "type": "options",
        "options": [
          {
            "name": "API",
            "value": "api"
          },
          {
            "name": "IFTTT",
            "value": "ifttt"
          },
          {
            "name": "Zapier",
            "value": "zapier"
          },
          {
            "name": "Manual",
            "value": ""
          }
        ],
        "default": "",
        "description": "Data source for the goal. Use empty string for manual entry."
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "json",
        "default": "[]",
        "description": "Array of alphanumeric tags for the goal. Replaces existing tags.",
        "placeholder": "[\"tag1\", \"tag2\"]"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "update"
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
        "displayName": "Include Datapoints",
        "name": "datapoints",
        "type": "boolean",
        "default": false,
        "description": "Whether to include datapoints in the response"
      },
      {
        "displayName": "Emaciated",
        "name": "emaciated",
        "type": "boolean",
        "default": false,
        "description": "Whether to include the goal attributes called road, roadall, and fullroad will be stripped from the goal object"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "get"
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
        "displayName": "Associations",
        "name": "associations",
        "type": "boolean",
        "default": false,
        "description": "Whether to include associations in the response"
      },
      {
        "displayName": "Diff Since",
        "name": "diff_since",
        "type": "dateTime",
        "default": null,
        "description": "Only goals and datapoints that have been created or updated since the timestamp will be returned"
      },
      {
        "displayName": "Skinny",
        "name": "skinny",
        "type": "boolean",
        "default": false,
        "description": "Whether to return minimal user data"
      },
      {
        "displayName": "Emaciated",
        "name": "emaciated",
        "type": "boolean",
        "default": false,
        "description": "Whether to include the goal attributes called road, roadall, and fullroad will be stripped from any goal objects returned with the user"
      },
      {
        "displayName": "Datapoints Count",
        "name": "datapoints_count",
        "type": "number",
        "default": null,
        "description": "Number of datapoints to include"
      }
    ],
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Emaciated",
        "name": "emaciated",
        "type": "boolean",
        "default": false,
        "description": "Whether to include the goal attributes called road, roadall, and fullroad will be stripped from the goal objects"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "getAll"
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
        "displayName": "Emaciated",
        "name": "emaciated",
        "type": "boolean",
        "default": false,
        "description": "Whether to include the goal attributes called road, roadall, and fullroad will be stripped from the goal objects"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "goal"
        ],
        "operation": [
          "getArchived"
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
        "displayName": "Sort",
        "name": "sort",
        "type": "string",
        "default": "id",
        "placeholder": "",
        "description": "Attribute to sort on"
      },
      {
        "displayName": "Page",
        "name": "page",
        "type": "number",
        "displayOptions": {
          "show": {
            "/returnAll": [
              false
            ]
          }
        },
        "default": 1,
        "typeOptions": {
          "minValue": 1
        },
        "description": "Used to paginate results, 1-indexed, meaning page 1 is the first page"
      },
      {
        "displayName": "Per Page",
        "name": "per",
        "type": "number",
        "displayOptions": {
          "show": {
            "/returnAll": [
              false
            ]
          }
        },
        "default": 25,
        "typeOptions": {
          "minValue": 0
        },
        "description": "Number of results per page. Default 25. Ignored without page parameter. Must be non-negative"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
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
        "displayName": "Value",
        "name": "value",
        "type": "number",
        "default": 1,
        "placeholder": "",
        "description": "Datapoint value to send"
      },
      {
        "displayName": "Comment",
        "name": "comment",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Timestamp",
        "name": "timestamp",
        "type": "dateTime",
        "default": "",
        "placeholder": "",
        "description": "Defaults to \"now\" if none is passed in, or the existing timestamp if the datapoint is being updated rather than created"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "datapoint"
        ],
        "operation": [
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a charge"
  }
]', '[
  {
    "name": "beeminderApi",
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
    "name": "beeminderOAuth2Api",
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
]', NULL, 1759383149);
