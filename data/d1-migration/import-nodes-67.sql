-- Node Data Import for Cloudflare D1 (Part 67/525)
-- Generated: 2025-10-03T05:06:09.270Z
-- Nodes 67-67 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.convertKit', 'n8n-nodes-base', 'ConvertKit', 'Consume ConvertKit API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "form",
    "options": [
      {
        "name": "Custom Field",
        "value": "customField"
      },
      {
        "name": "Form",
        "value": "form"
      },
      {
        "name": "Sequence",
        "value": "sequence"
      },
      {
        "name": "Tag",
        "value": "tag"
      },
      {
        "name": "Tag Subscriber",
        "value": "tagSubscriber"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "update",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a field",
        "action": "Create a custom field"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a field",
        "action": "Delete a custom field"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many fields",
        "action": "Get many custom fields"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a field",
        "action": "Update a custom field"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "customField"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Field ID",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The ID of your custom field",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customField"
        ],
        "operation": [
          "update",
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Label",
    "name": "label",
    "type": "string",
    "default": "",
    "description": "The label of the custom field",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "customField"
        ],
        "operation": [
          "update",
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
          "customField"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "customField"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "addSubscriber",
    "description": "The operations to perform",
    "options": [
      {
        "name": "Add Subscriber",
        "value": "addSubscriber",
        "description": "Add a subscriber",
        "action": "Add a subscriber"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many forms",
        "action": "Get many forms"
      },
      {
        "name": "Get Subscriptions",
        "value": "getSubscriptions",
        "description": "List subscriptions to a form including subscriber data",
        "action": "Get all subscriptions"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Form Name or ID",
    "name": "id",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ],
        "operation": [
          "addSubscriber",
          "getSubscriptions"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getForms"
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "The subscriber''s email address",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ],
        "operation": [
          "addSubscriber"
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
        "displayName": "Custom Fields",
        "name": "fieldsUi",
        "placeholder": "Add Custom Field",
        "description": "Object of key/value pairs for custom fields (the custom field must exist before you can use it here)",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "fieldsValues",
            "displayName": "Custom Field",
            "values": [
              {
                "displayName": "Field Key",
                "name": "key",
                "type": "string",
                "default": "",
                "placeholder": "last_name",
                "description": "The field''s key"
              },
              {
                "displayName": "Field Value",
                "name": "value",
                "type": "string",
                "default": "",
                "placeholder": "Doe",
                "description": "Value of the field"
              }
            ]
          }
        ]
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "The subscriber''s first name"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ],
        "operation": [
          "addSubscriber"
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
          "getAll",
          "getSubscriptions"
        ],
        "resource": [
          "form"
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
        "operation": [
          "getAll",
          "getSubscriptions"
        ],
        "resource": [
          "form"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "description": "Receive only active subscribers or cancelled subscribers",
    "options": [
      {
        "displayName": "Subscriber State",
        "name": "subscriberState",
        "type": "options",
        "options": [
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Cancelled",
            "value": "cancelled"
          }
        ],
        "default": "active"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ],
        "operation": [
          "getSubscriptions"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "addSubscriber",
    "description": "The operations to perform",
    "options": [
      {
        "name": "Add Subscriber",
        "value": "addSubscriber",
        "description": "Add a subscriber",
        "action": "Add a subscriber"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many sequences",
        "action": "Get many sequences"
      },
      {
        "name": "Get Subscriptions",
        "value": "getSubscriptions",
        "description": "Get all subscriptions to a sequence including subscriber data",
        "action": "Get all subscriptions to a sequence"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sequence"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Sequence Name or ID",
    "name": "id",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sequence"
        ],
        "operation": [
          "addSubscriber",
          "getSubscriptions"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSequences"
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "The subscriber''s email address",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "sequence"
        ],
        "operation": [
          "addSubscriber"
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
          "getAll",
          "getSubscriptions"
        ],
        "resource": [
          "sequence"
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
        "operation": [
          "getAll",
          "getSubscriptions"
        ],
        "resource": [
          "sequence"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Custom Fields",
        "name": "fieldsUi",
        "placeholder": "Add Custom Field",
        "description": "Object of key/value pairs for custom fields (the custom field must exist before you can use it here)",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "fieldsValues",
            "displayName": "Custom Field",
            "values": [
              {
                "displayName": "Field Key",
                "name": "key",
                "type": "string",
                "default": "",
                "placeholder": "last_name",
                "description": "The field''s key"
              },
              {
                "displayName": "Field Value",
                "name": "value",
                "type": "string",
                "default": "",
                "placeholder": "Doe",
                "description": "Value of the field"
              }
            ]
          }
        ]
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "The subscriber''s first name"
      },
      {
        "displayName": "Tag Names or IDs",
        "name": "tags",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getTags"
        },
        "default": [],
        "description": "Tags. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sequence"
        ],
        "operation": [
          "addSubscriber"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "description": "Receive only active subscribers or cancelled subscribers",
    "options": [
      {
        "displayName": "Subscriber State",
        "name": "subscriberState",
        "type": "options",
        "options": [
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Cancelled",
            "value": "cancelled"
          }
        ],
        "default": "active"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "sequence"
        ],
        "operation": [
          "getSubscriptions"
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
        "description": "Create a tag",
        "action": "Create a tag"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many tags",
        "action": "Get many tags"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "tag"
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
    "description": "Tag name, multiple can be added separated by comma",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "tag"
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
          "tag"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "tag"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Add a tag to a subscriber",
        "action": "Add a tag to a subscriber"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "List subscriptions to a tag including subscriber data",
        "action": "Get many tag subscriptions"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a tag from a subscriber",
        "action": "Delete a tag from a subscriber"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "tagSubscriber"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Tag Name or ID",
    "name": "tagId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "tagSubscriber"
        ],
        "operation": [
          "add",
          "getAll",
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTags"
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "Subscriber email address",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "tagSubscriber"
        ],
        "operation": [
          "add",
          "delete"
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
        "displayName": "Custom Fields",
        "name": "fields",
        "placeholder": "Add Custom Field",
        "description": "Object of key/value pairs for custom fields (the custom field must exist before you can use it here)",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "field",
            "displayName": "Custom Field",
            "values": [
              {
                "displayName": "Field Key",
                "name": "key",
                "type": "string",
                "default": "",
                "placeholder": "last_name",
                "description": "The field''s key"
              },
              {
                "displayName": "Field Value",
                "name": "value",
                "type": "string",
                "default": "",
                "placeholder": "Doe",
                "description": "Value of the field"
              }
            ]
          }
        ]
      },
      {
        "displayName": "First Name",
        "name": "firstName",
        "type": "string",
        "default": "",
        "description": "Subscriber first name"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "tagSubscriber"
        ],
        "operation": [
          "add"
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
          "tagSubscriber"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "tagSubscriber"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "description": "Receive only active subscribers or cancelled subscribers",
    "options": [
      {
        "displayName": "Subscriber State",
        "name": "subscriberState",
        "type": "options",
        "options": [
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Cancelled",
            "value": "cancelled"
          }
        ],
        "default": "active"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "tagSubscriber"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a field"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a field"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many fields"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a field"
  }
]', '[
  {
    "name": "convertKitApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
