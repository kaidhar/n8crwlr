-- Node Data Import for Cloudflare D1 (Part 221/525)
-- Generated: 2025-10-03T05:06:10.232Z
-- Nodes 221-221 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mailgun', 'n8n-nodes-base', 'Mailgun', 'Sends an email via Mailgun', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "From Email",
    "name": "fromEmail",
    "type": "string",
    "default": "",
    "description": "Email address of the sender optional with name",
    "required": true
  },
  {
    "displayName": "To Email",
    "name": "toEmail",
    "type": "string",
    "default": "",
    "description": "Email address of the recipient. Multiple ones can be separated by comma.",
    "required": true
  },
  {
    "displayName": "Cc Email",
    "name": "ccEmail",
    "type": "string",
    "default": "",
    "description": "Cc Email address of the recipient. Multiple ones can be separated by comma."
  },
  {
    "displayName": "Bcc Email",
    "name": "bccEmail",
    "type": "string",
    "default": "",
    "description": "Bcc Email address of the recipient. Multiple ones can be separated by comma."
  },
  {
    "displayName": "Subject",
    "name": "subject",
    "type": "string",
    "default": "",
    "description": "Subject line of the email"
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "Plain text message of email",
    "typeOptions": {
      "rows": 5
    }
  },
  {
    "displayName": "HTML",
    "name": "html",
    "type": "string",
    "default": "",
    "description": "HTML text message of email",
    "typeOptions": {
      "rows": 5,
      "editor": "htmlEditor"
    }
  },
  {
    "displayName": "Attachments",
    "name": "attachments",
    "type": "string",
    "default": "",
    "description": "Name of the binary properties which contain data which should be added to email as attachment. Multiple ones can be comma-separated."
  }
]', '[]', '[
  {
    "name": "mailgunApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
