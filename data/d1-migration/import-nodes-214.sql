-- Node Data Import for Cloudflare D1 (Part 214/525)
-- Generated: 2025-10-03T05:06:10.188Z
-- Nodes 214-214 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.loneScale', 'n8n-nodes-base', 'LoneScale', 'Create List, add / delete items', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "list",
    "description": "Create a new list",
    "options": [
      {
        "name": "List",
        "value": "list",
        "description": "Manipulate list"
      },
      {
        "name": "Item",
        "value": "item",
        "description": "Manipulate item"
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
        "description": "Create a list",
        "action": "Create a list"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "add",
    "options": [
      {
        "name": "Create",
        "value": "add",
        "description": "Create an item",
        "action": "Create a item"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "PEOPLE",
    "description": "Type of your list",
    "options": [
      {
        "name": "Company",
        "value": "COMPANY",
        "description": "List of company"
      },
      {
        "name": "Contact",
        "value": "PEOPLE",
        "description": "List of contact"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "List Name or ID",
    "name": "list",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLists",
      "loadOptionsDependsOn": [
        "type"
      ]
    }
  },
  {
    "displayName": "First Name",
    "name": "first_name",
    "type": "string",
    "default": "",
    "description": "Contact first name",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ],
        "resource": [
          "item"
        ],
        "type": [
          "PEOPLE"
        ]
      }
    }
  },
  {
    "displayName": "Last Name",
    "name": "last_name",
    "type": "string",
    "default": "",
    "description": "Contact last name",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ],
        "resource": [
          "item"
        ],
        "type": [
          "PEOPLE"
        ]
      }
    }
  },
  {
    "displayName": "Company Name",
    "name": "company_name",
    "type": "string",
    "default": "",
    "description": "Contact company name",
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ],
        "resource": [
          "item"
        ],
        "type": [
          "COMPANY"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "peopleAdditionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Full Name",
        "name": "full_name",
        "type": "string",
        "default": "",
        "description": "Contact full name"
      },
      {
        "displayName": "Contact Email",
        "name": "email",
        "type": "string",
        "placeholder": "name@email.com",
        "default": ""
      },
      {
        "displayName": "Company Name",
        "name": "company_name",
        "type": "string",
        "default": "",
        "description": "Contact company name"
      },
      {
        "displayName": "Current Position",
        "name": "current_position",
        "type": "string",
        "default": "",
        "description": "Contact current position"
      },
      {
        "displayName": "Company Domain",
        "name": "domain",
        "type": "string",
        "default": "",
        "description": "Contact company domain"
      },
      {
        "displayName": "Linkedin Url",
        "name": "linkedin_url",
        "type": "string",
        "default": "",
        "description": "Contact Linkedin URL"
      },
      {
        "displayName": "Contact Location",
        "name": "location",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Contact ID",
        "name": "contact_id",
        "type": "string",
        "default": "",
        "description": "Contact ID from your source"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ],
        "resource": [
          "item"
        ],
        "type": [
          "PEOPLE"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "companyAdditionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Linkedin Url",
        "name": "linkedin_url",
        "type": "string",
        "default": "",
        "description": "Company Linkedin URL"
      },
      {
        "displayName": "Company Domain",
        "name": "domain",
        "type": "string",
        "default": "",
        "description": "Company company domain"
      },
      {
        "displayName": "Contact Location",
        "name": "location",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Contact ID",
        "name": "contact_id",
        "type": "string",
        "default": "",
        "description": "Contact ID from your source"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ],
        "resource": [
          "item"
        ],
        "type": [
          "COMPANY"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name of your list",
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
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "COMPANY",
    "description": "Type of your list",
    "options": [
      {
        "name": "Company",
        "value": "COMPANY",
        "description": "Create a list of companies",
        "action": "Create a list of companies"
      },
      {
        "name": "Contact",
        "value": "PEOPLE",
        "description": "Create a list of contacts",
        "action": "Create a list of contacts"
      }
    ],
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
    },
    "noDataExpression": true
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a list"
  }
]', '[
  {
    "name": "loneScaleApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
