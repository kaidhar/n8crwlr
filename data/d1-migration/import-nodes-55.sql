-- Node Data Import for Cloudflare D1 (Part 55/525)
-- Generated: 2025-10-03T05:06:09.208Z
-- Nodes 55-55 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.clearbit', 'n8n-nodes-base', 'Clearbit', 'Consume Clearbit API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "company",
    "options": [
      {
        "name": "Company",
        "value": "company",
        "description": "The Company API allows you to look up a company by their domain"
      },
      {
        "name": "Person",
        "value": "person",
        "description": "The Person API lets you retrieve social information associated with an email address, such as a person’s name, location and Twitter handle"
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
        "name": "Autocomplete",
        "value": "autocomplete",
        "description": "Auto-complete company names and retrieve logo and domain",
        "action": "Autocomplete a company"
      },
      {
        "name": "Enrich",
        "value": "enrich",
        "description": "Look up person and company data based on an email or domain",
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
    "displayName": "Domain",
    "name": "domain",
    "type": "string",
    "default": "",
    "description": "The domain to look up",
    "required": true,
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Company Name",
        "name": "companyName",
        "type": "string",
        "default": "",
        "description": "The name of the company"
      },
      {
        "displayName": "Facebook",
        "name": "facebook",
        "type": "string",
        "default": "",
        "description": "The Facebook URL for the company"
      },
      {
        "displayName": "Linkedin",
        "name": "linkedin",
        "type": "string",
        "default": "",
        "description": "The LinkedIn URL for the company"
      },
      {
        "displayName": "Twitter",
        "name": "twitter",
        "type": "string",
        "default": "",
        "description": "The Twitter handle for the company"
      }
    ],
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
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name is the partial name of the company",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "company"
        ],
        "operation": [
          "autocomplete"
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
        "description": "Look up a person and company data based on an email or domain",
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
    "description": "The email address to look up",
    "required": true,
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Company",
        "name": "company",
        "type": "string",
        "default": "",
        "description": "The name of the person’s employer"
      },
      {
        "displayName": "Company Domain",
        "name": "companyDomain",
        "type": "string",
        "default": "",
        "description": "The domain for the person’s employer"
      },
      {
        "displayName": "Facebook",
        "name": "facebook",
        "type": "string",
        "default": "",
        "description": "The Facebook URL for the person"
      },
      {
        "displayName": "Family Name",
        "name": "familyName",
        "type": "string",
        "default": "",
        "description": "Last name of person. If you have this, passing this is strongly recommended to improve match rates."
      },
      {
        "displayName": "Given Name",
        "name": "givenName",
        "type": "string",
        "default": "",
        "description": "First name of person"
      },
      {
        "displayName": "IP Address",
        "name": "ipAddress",
        "type": "string",
        "default": "",
        "description": "IP address of the person. If you have this, passing this is strongly recommended to improve match rates."
      },
      {
        "displayName": "Location",
        "name": "location",
        "type": "string",
        "default": "",
        "description": "The city or country where the person resides"
      },
      {
        "displayName": "LinkedIn",
        "name": "linkedIn",
        "type": "string",
        "default": "",
        "description": "The LinkedIn URL for the person"
      },
      {
        "displayName": "Twitter",
        "name": "twitter",
        "type": "string",
        "default": "",
        "description": "The Twitter handle for the person"
      }
    ],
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
    "operation": "autocomplete",
    "name": "Autocomplete",
    "description": "Auto-complete company names and retrieve logo and domain"
  },
  {
    "operation": "enrich",
    "name": "Enrich",
    "description": "Look up person and company data based on an email or domain"
  }
]', '[
  {
    "name": "clearbitApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
