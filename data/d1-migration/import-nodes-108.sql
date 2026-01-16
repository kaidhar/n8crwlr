-- Node Data Import for Cloudflare D1 (Part 108/525)
-- Generated: 2025-10-03T05:06:09.492Z
-- Nodes 108-108 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.facebookTrigger', 'n8n-nodes-base', 'Facebook Trigger', 'Starts the workflow when Facebook events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "APP ID",
    "name": "appId",
    "type": "string",
    "default": "",
    "description": "Facebook APP ID",
    "required": true
  },
  {
    "displayName": "To watch Whatsapp business account events use the Whatsapp trigger node",
    "name": "whatsappBusinessAccountNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "object": [
          "whatsappBusinessAccount"
        ]
      }
    }
  },
  {
    "displayName": "Object",
    "name": "object",
    "type": "options",
    "default": "user",
    "description": "The object to subscribe to",
    "options": [
      {
        "name": "Ad Account",
        "value": "adAccount",
        "description": "Get updates about Ad Account"
      },
      {
        "name": "Application",
        "value": "application",
        "description": "Get updates about the app"
      },
      {
        "name": "Certificate Transparency",
        "value": "certificateTransparency",
        "description": "Get updates about Certificate Transparency"
      },
      {
        "name": "Group",
        "value": "group",
        "description": "Get updates about activity in groups and events in groups for Workplace"
      },
      {
        "name": "Instagram",
        "value": "instagram",
        "description": "Get updates about comments on your media"
      },
      {
        "name": "Link",
        "value": "link",
        "description": "Get updates about links for rich previews by an external provider"
      },
      {
        "name": "Page",
        "value": "page",
        "description": "Page updates"
      },
      {
        "name": "Permissions",
        "value": "permissions",
        "description": "Updates regarding granting or revoking permissions"
      },
      {
        "name": "User",
        "value": "user",
        "description": "User profile updates"
      },
      {
        "name": "Whatsapp Business Account",
        "value": "whatsappBusinessAccount",
        "description": "Get updates about Whatsapp business account"
      },
      {
        "name": "Workplace Security",
        "value": "workplaceSecurity",
        "description": "Get updates about Workplace Security"
      }
    ],
    "required": true
  },
  {
    "displayName": "Field Names or IDs",
    "name": "fields",
    "type": "multiOptions",
    "default": [],
    "description": "The set of fields in this object that are subscribed to. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "typeOptions": {
      "loadOptionsMethod": "getObjectFields",
      "loadOptionsDependsOn": [
        "object"
      ]
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Include Values",
        "name": "includeValues",
        "type": "boolean",
        "default": true,
        "description": "Whether change notifications should include the new values"
      }
    ]
  }
]', '[]', '[
  {
    "name": "facebookGraphAppApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
