-- Node Data Import for Cloudflare D1 (Part 381/525)
-- Generated: 2025-10-03T05:06:11.298Z
-- Nodes 381-381 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.totp', 'n8n-nodes-base', 'TOTP', 'Generate a time-based one-time password', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "generateSecret",
    "options": [
      {
        "name": "Generate Secret",
        "value": "generateSecret",
        "action": "Generate secret"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Algorithm",
        "name": "algorithm",
        "type": "options",
        "default": "SHA1",
        "description": "HMAC hashing algorithm. Defaults to SHA1.",
        "options": [
          {
            "name": "SHA1",
            "value": "SHA1"
          },
          {
            "name": "SHA224",
            "value": "SHA224"
          },
          {
            "name": "SHA256",
            "value": "SHA256"
          },
          {
            "name": "SHA3-224",
            "value": "SHA3-224"
          },
          {
            "name": "SHA3-256",
            "value": "SHA3-256"
          },
          {
            "name": "SHA3-384",
            "value": "SHA3-384"
          },
          {
            "name": "SHA3-512",
            "value": "SHA3-512"
          },
          {
            "name": "SHA384",
            "value": "SHA384"
          },
          {
            "name": "SHA512",
            "value": "SHA512"
          }
        ]
      },
      {
        "displayName": "Digits",
        "name": "digits",
        "type": "number",
        "default": 6,
        "description": "Number of digits in the generated TOTP code. Defaults to 6 digits."
      },
      {
        "displayName": "Period",
        "name": "period",
        "type": "number",
        "default": 30,
        "description": "How many seconds the generated TOTP code is valid for. Defaults to 30 seconds."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "generateSecret"
        ]
      }
    }
  }
]', '[
  {
    "operation": "generateSecret",
    "name": "Generate Secret"
  }
]', '[
  {
    "name": "totpApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
