-- Node Data Import for Cloudflare D1 (Part 182/525)
-- Generated: 2025-10-03T05:06:09.999Z
-- Nodes 182-182 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.hunter', 'n8n-nodes-base', 'Hunter', 'Consume Hunter API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "domainSearch",
    "description": "Operation to consume",
    "options": [
      {
        "name": "Domain Search",
        "value": "domainSearch",
        "description": "Get every email address found on the internet using a given domain name, with sources",
        "action": "Get every email address found on the internet using a given domain name, with sources"
      },
      {
        "name": "Email Finder",
        "value": "emailFinder",
        "description": "Generate or retrieve the most likely email address from a domain name, a first name and a last name",
        "action": "Generate or retrieve the most likely email address from a domain name, a first name and a last name"
      },
      {
        "name": "Email Verifier",
        "value": "emailVerifier",
        "description": "Verify the deliverability of an email address",
        "action": "Verify the deliverability of an email address"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Domain",
    "name": "domain",
    "type": "string",
    "default": "",
    "description": "Domain name from which you want to find the email addresses. For example, \"stripe.com\".",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "domainSearch"
        ]
      }
    }
  },
  {
    "displayName": "Only Emails",
    "name": "onlyEmails",
    "type": "boolean",
    "default": true,
    "description": "Whether to return only the found emails",
    "displayOptions": {
      "show": {
        "operation": [
          "domainSearch"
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
          "domainSearch"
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
          "domainSearch"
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
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Type",
        "name": "type",
        "type": "options",
        "default": "",
        "options": [
          {
            "name": "Personal",
            "value": "personal"
          },
          {
            "name": "Generic",
            "value": "generic"
          }
        ]
      },
      {
        "displayName": "Seniority",
        "name": "seniority",
        "type": "multiOptions",
        "default": [],
        "options": [
          {
            "name": "Junior",
            "value": "junior"
          },
          {
            "name": "Senior",
            "value": "senior"
          },
          {
            "name": "Executive",
            "value": "executive"
          }
        ]
      },
      {
        "displayName": "Department",
        "name": "department",
        "type": "multiOptions",
        "default": [],
        "options": [
          {
            "name": "Communication",
            "value": "communication"
          },
          {
            "name": "Executive",
            "value": "executive"
          },
          {
            "name": "Finance",
            "value": "finance"
          },
          {
            "name": "HR",
            "value": "hr"
          },
          {
            "name": "IT",
            "value": "it"
          },
          {
            "name": "Legal",
            "value": "legal"
          },
          {
            "name": "Management",
            "value": "management"
          },
          {
            "name": "Marketing",
            "value": "marketing"
          },
          {
            "name": "Sales",
            "value": "sales"
          },
          {
            "name": "Support",
            "value": "support"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "domainSearch"
        ]
      }
    }
  },
  {
    "displayName": "Domain",
    "name": "domain",
    "type": "string",
    "default": "",
    "description": "Domain name from which you want to find the email addresses. For example, \"stripe.com\".",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "emailFinder"
        ]
      }
    }
  },
  {
    "displayName": "First Name",
    "name": "firstname",
    "type": "string",
    "default": "",
    "description": "The person''s first name. It doesn''t need to be in lowercase.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "emailFinder"
        ]
      }
    }
  },
  {
    "displayName": "Last Name",
    "name": "lastname",
    "type": "string",
    "default": "",
    "description": "The person''s last name. It doesn''t need to be in lowercase.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "emailFinder"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "description": "The email address you want to verify",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "emailVerifier"
        ]
      }
    }
  }
]', '[
  {
    "operation": "domainSearch",
    "name": "Domain Search",
    "description": "Get every email address found on the internet using a given domain name, with sources"
  },
  {
    "operation": "emailFinder",
    "name": "Email Finder",
    "description": "Generate or retrieve the most likely email address from a domain name, a first name and a last name"
  },
  {
    "operation": "emailVerifier",
    "name": "Email Verifier",
    "description": "Verify the deliverability of an email address"
  }
]', '[
  {
    "name": "hunterApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
