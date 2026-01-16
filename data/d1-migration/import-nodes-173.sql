-- Node Data Import for Cloudflare D1 (Part 173/525)
-- Generated: 2025-10-03T05:06:09.943Z
-- Nodes 173-173 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.helpScoutTrigger', 'n8n-nodes-base', 'Help Scout Trigger', 'Starts the workflow when Help Scout events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Conversation - Assigned",
        "value": "convo.assigned"
      },
      {
        "name": "Conversation - Created",
        "value": "convo.created"
      },
      {
        "name": "Conversation - Deleted",
        "value": "convo.deleted"
      },
      {
        "name": "Conversation - Merged",
        "value": "convo.merged"
      },
      {
        "name": "Conversation - Moved",
        "value": "convo.moved"
      },
      {
        "name": "Conversation - Status",
        "value": "convo.status"
      },
      {
        "name": "Conversation - Tags",
        "value": "convo.tags"
      },
      {
        "name": "Conversation Agent Reply - Created",
        "value": "convo.agent.reply.created"
      },
      {
        "name": "Conversation Customer Reply - Created",
        "value": "convo.customer.reply.created"
      },
      {
        "name": "Conversation Note - Created",
        "value": "convo.note.created"
      },
      {
        "name": "Customer - Created",
        "value": "customer.created"
      },
      {
        "name": "Rating - Received",
        "value": "satisfaction.ratings"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "helpScoutOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
