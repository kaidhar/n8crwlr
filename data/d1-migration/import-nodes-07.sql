-- Node Data Import for Cloudflare D1 (Part 7/525)
-- Generated: 2025-10-03T05:06:08.953Z
-- Nodes 7-7 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.affinityTrigger', 'n8n-nodes-base', 'Affinity Trigger', 'Handle Affinity events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Webhook events that will be enabled for that endpoint",
    "options": [
      {
        "name": "field_value.created",
        "value": "field_value.created"
      },
      {
        "name": "field_value.deleted",
        "value": "field_value.deleted"
      },
      {
        "name": "field_value.updated",
        "value": "field_value.updated"
      },
      {
        "name": "field.created",
        "value": "field.created"
      },
      {
        "name": "field.deleted",
        "value": "field.deleted"
      },
      {
        "name": "field.updated",
        "value": "field.updated"
      },
      {
        "name": "file.created",
        "value": "file.created"
      },
      {
        "name": "file.deleted",
        "value": "file.deleted"
      },
      {
        "name": "list_entry.created",
        "value": "list_entry.created"
      },
      {
        "name": "list_entry.deleted",
        "value": "list_entry.deleted"
      },
      {
        "name": "list.created",
        "value": "list.created"
      },
      {
        "name": "list.deleted",
        "value": "list.deleted"
      },
      {
        "name": "list.updated",
        "value": "list.updated"
      },
      {
        "name": "note.created",
        "value": "note.created"
      },
      {
        "name": "note.deleted",
        "value": "note.deleted"
      },
      {
        "name": "note.updated",
        "value": "note.updated"
      },
      {
        "name": "opportunity.created",
        "value": "opportunity.created"
      },
      {
        "name": "opportunity.deleted",
        "value": "opportunity.deleted"
      },
      {
        "name": "opportunity.updated",
        "value": "opportunity.updated"
      },
      {
        "name": "organization.created",
        "value": "organization.created"
      },
      {
        "name": "organization.deleted",
        "value": "organization.deleted"
      },
      {
        "name": "organization.updated",
        "value": "organization.updated"
      },
      {
        "name": "person.created",
        "value": "person.created"
      },
      {
        "name": "person.deleted",
        "value": "person.deleted"
      },
      {
        "name": "person.updated",
        "value": "person.updated"
      }
    ],
    "required": true
  }
]', '[]', '[
  {
    "name": "affinityApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
