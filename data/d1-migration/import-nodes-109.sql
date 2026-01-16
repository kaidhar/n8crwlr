-- Node Data Import for Cloudflare D1 (Part 109/525)
-- Generated: 2025-10-03T05:06:09.496Z
-- Nodes 109-109 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.facebookLeadAdsTrigger', 'n8n-nodes-base', 'Facebook Lead Ads Trigger', 'Handle Facebook Lead Ads events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Due to Facebook API limitations, you can use just one Facebook Lead Ads trigger for each Facebook App",
    "name": "facebookLeadAdsNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "newLead",
    "options": [
      {
        "name": "New Lead",
        "value": "newLead"
      }
    ],
    "required": true
  },
  {
    "displayName": "Page",
    "name": "page",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The page linked to the form for retrieving new leads",
    "required": true
  },
  {
    "displayName": "Form",
    "name": "form",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The form to monitor for fetching lead details upon submission",
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Simplify Output",
        "name": "simplifyOutput",
        "type": "boolean",
        "default": true,
        "description": "Whether to return a simplified version of the webhook event instead of all fields"
      }
    ]
  }
]', '[]', '[
  {
    "name": "facebookLeadAdsOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
