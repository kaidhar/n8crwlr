-- Node Data Import for Cloudflare D1 (Part 392/525)
-- Generated: 2025-10-03T05:06:11.381Z
-- Nodes 392-392 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.uplead', 'n8n-nodes-base', 'Uplead', 'Consume Uplead API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "company",
    "options": [
      {
        "name": "Company",
        "value": "company",
        "description": "Company API lets you lookup company data via a domain name or company name"
      },
      {
        "name": "Person",
        "value": "person",
        "description": "Person API lets you lookup a person based on an email address OR based on a domain name + first name + last name"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "enrich",
    "options": [
      {
        "name": "Enrich",
        "value": "enrich",
        "action": "Enrich a company"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Company",
    "name": "company",
    "type": "string",
    "default": "",
    "description": "The name of the company (e.g – amazon)",
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "enrich"
        ]
      }
    }
  },
  {
    "displayName": "Domain",
    "name": "domain",
    "type": "string",
    "default": "",
    "description": "The domain name (e.g – amazon.com)",
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "enrich"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "enrich",
    "options": [
      {
        "name": "Enrich",
        "value": "enrich",
        "action": "Enrich a person"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "person"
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
    "description": "Email address (e.g – mbenioff@salesforce.com)",
    "displayOptions": {
      "show": {
        "resource": [
          "person"
        ],
        "operation": [
          "enrich"
        ]
      }
    }
  },
  {
    "displayName": "First Name",
    "name": "firstname",
    "type": "string",
    "default": "",
    "description": "First name of the person (e.g – Marc)",
    "displayOptions": {
      "show": {
        "resource": [
          "person"
        ],
        "operation": [
          "enrich"
        ]
      }
    }
  },
  {
    "displayName": "Last Name",
    "name": "lastname",
    "type": "string",
    "default": "",
    "description": "Last name of the person (e.g – Benioff)",
    "displayOptions": {
      "show": {
        "resource": [
          "person"
        ],
        "operation": [
          "enrich"
        ]
      }
    }
  },
  {
    "displayName": "Domain",
    "name": "domain",
    "type": "string",
    "default": "",
    "description": "The domain name (e.g – salesforce.com)",
    "displayOptions": {
      "show": {
        "resource": [
          "person"
        ],
        "operation": [
          "enrich"
        ]
      }
    }
  }
]', '[
  {
    "operation": "enrich",
    "name": "Enrich"
  }
]', '[
  {
    "name": "upleadApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
