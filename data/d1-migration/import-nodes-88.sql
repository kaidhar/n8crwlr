-- Node Data Import for Cloudflare D1 (Part 88/525)
-- Generated: 2025-10-03T05:06:09.385Z
-- Nodes 88-88 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.drift', 'n8n-nodes-base', 'Drift', 'Consume Drift API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "accessToken",
    "options": [
      {
        "name": "Access Token",
        "value": "accessToken"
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
    "default": "contact",
    "options": [
      {
        "name": "Contact",
        "value": "contact"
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
        "description": "Create a contact",
        "action": "Create a contact"
      },
      {
        "name": "Custom Attributes",
        "value": "getCustomAttributes",
        "description": "Get custom attributes",
        "action": "Get custom attributes for a contact"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a contact",
        "action": "Delete a contact"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a contact",
        "action": "Get a contact"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a contact",
        "action": "Update a contact"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "The email of the contact",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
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
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The name of the contact"
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": "",
        "description": "The phone number associated with the contact"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for the contact",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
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
        "placeholder": "name@email.com",
        "default": "",
        "description": "The email of the contact"
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The name of the contact"
      },
      {
        "displayName": "Phone",
        "name": "phone",
        "type": "string",
        "default": "",
        "description": "The phone number associated with the contact"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for the contact",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Contact ID",
    "name": "contactId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for the contact",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a contact"
  },
  {
    "operation": "getCustomAttributes",
    "name": "Custom Attributes",
    "description": "Get custom attributes"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a contact"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a contact"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a contact"
  }
]', '[
  {
    "name": "driftApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "accessToken"
        ]
      }
    }
  },
  {
    "name": "driftOAuth2Api",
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
]', NULL, 1759383150);
