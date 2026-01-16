-- Node Data Import for Cloudflare D1 (Part 90/525)
-- Generated: 2025-10-03T05:06:09.399Z
-- Nodes 90-90 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.dropcontact', 'n8n-nodes-base', 'Dropcontact', 'Find B2B emails and enrich contacts', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
    "required": true,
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
        "description": "Find B2B emails and enrich your contact from his name and his website",
        "action": "Find B2B emails"
      },
      {
        "name": "Fetch Request",
        "value": "fetchRequest"
      }
    ],
    "required": true,
    "noDataExpression": true
  },
  {
    "displayName": "Request ID",
    "name": "requestId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "fetchRequest"
        ]
      }
    }
  },
  {
    "displayName": "Email",
    "name": "email",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "enrich"
        ]
      }
    }
  },
  {
    "displayName": "Simplify Output (Faster)",
    "name": "simplify",
    "type": "boolean",
    "default": false,
    "description": "When off, waits for the contact data before completing. Waiting time can be adjusted with Extend Wait Time option. When on, returns a request_id that can be used later in the Fetch Request operation.",
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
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
        "displayName": "Company SIREN Number",
        "name": "num_siren",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Company SIRET Code",
        "name": "siret",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Company Name",
        "name": "company",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Country",
        "name": "country",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "First Name",
        "name": "first_name",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Full Name",
        "name": "full_name",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Last Name",
        "name": "last_name",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "LinkedIn Profile",
        "name": "linkedin",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Phone Number",
        "name": "phone",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Website",
        "name": "website",
        "type": "string",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
        ],
        "operation": [
          "enrich"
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
        "displayName": "Data Fetch Wait Time",
        "name": "waitTime",
        "type": "number",
        "typeOptions": {
          "minValue": 1
        },
        "displayOptions": {
          "show": {
            "/simplify": [
              false
            ]
          }
        },
        "default": 45,
        "description": "When not simplifying the response, data will be fetched in two steps. This parameter controls how long to wait (in seconds) before trying the second step."
      },
      {
        "displayName": "French Company Enrich",
        "name": "siren",
        "type": "boolean",
        "default": false,
        "description": "Whether you want the <a href=\"https://en.wikipedia.org/wiki/SIREN_code\" target=\"_blank\">SIREN number</a>, NAF code, TVA number, company address and informations about the company leader. Only applies to french companies."
      },
      {
        "displayName": "Language",
        "name": "language",
        "type": "options",
        "options": [
          {
            "name": "English",
            "value": "en"
          },
          {
            "name": "French",
            "value": "fr"
          }
        ],
        "default": "en",
        "description": "Whether the response is in English or French"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "contact"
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
    "name": "Enrich",
    "description": "Find B2B emails and enrich your contact from his name and his website"
  },
  {
    "operation": "fetchRequest",
    "name": "Fetch Request"
  }
]', '[
  {
    "name": "dropcontactApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
