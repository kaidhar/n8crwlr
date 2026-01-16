-- Node Data Import for Cloudflare D1 (Part 181/525)
-- Generated: 2025-10-03T05:06:09.990Z
-- Nodes 181-181 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.humanticAi', 'n8n-nodes-base', 'Humantic AI', 'Consume Humantic AI API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "profile",
    "options": [
      {
        "name": "Profile",
        "value": "profile"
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
        "description": "Create a profile",
        "action": "Create a profile"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve a profile",
        "action": "Get a profile"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a profile",
        "action": "Update a profile"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "profile"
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
    "description": "The LinkedIn profile URL or email ID for creating a Humantic profile. If you are sending the resume, this should be a unique string.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "profile"
        ]
      }
    }
  },
  {
    "displayName": "Send Resume",
    "name": "sendResume",
    "type": "boolean",
    "default": false,
    "description": "Whether to send a resume for a resume based analysis",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "profile"
        ]
      }
    }
  },
  {
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "profile"
        ],
        "sendResume": [
          true
        ]
      }
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "description": "This value is the same as the User ID that was provided when the analysis was created. This could be a LinkedIn URL, email ID, or a unique string in case of resume based analysis.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "profile"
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
        "displayName": "Persona",
        "name": "persona",
        "type": "multiOptions",
        "options": [
          {
            "name": "Sales",
            "value": "sales"
          },
          {
            "name": "Hiring",
            "value": "hiring"
          }
        ],
        "default": [],
        "description": "Fetch the Humantic profile of the user for a particular persona type. Multiple persona values can be supported using comma as a delimiter."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "profile"
        ]
      }
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "description": "This value is the same as the User ID that was provided when the analysis was created. Currently only supported for profiles created using LinkedIn URL.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "profile"
        ]
      }
    }
  },
  {
    "displayName": "Send Resume",
    "name": "sendResume",
    "type": "boolean",
    "default": false,
    "description": "Whether to send a resume for a resume of the user",
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "profile"
        ]
      }
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "Additional text written by the user",
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "profile"
        ],
        "sendResume": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ],
        "resource": [
          "profile"
        ],
        "sendResume": [
          true
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a profile"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Retrieve a profile"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a profile"
  }
]', '[
  {
    "name": "humanticAiApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
