-- Node Data Import for Cloudflare D1 (Part 13/525)
-- Generated: 2025-10-03T05:06:08.981Z
-- Nodes 13-13 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.amqp', 'n8n-nodes-base', 'AMQP Sender', 'Sends a raw-message via AMQP 1.0, executed once per item', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Queue / Topic",
    "name": "sink",
    "type": "string",
    "default": "",
    "description": "Name of the queue of topic to publish to"
  },
  {
    "displayName": "Headers",
    "name": "headerParametersJson",
    "type": "json",
    "default": "",
    "description": "Header parameters as JSON (flat object). Sent as application_properties in amqp-message meta info."
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Container ID",
        "name": "containerId",
        "type": "string",
        "default": "",
        "description": "Will be used to pass to the RHEA Backend as container_id"
      },
      {
        "displayName": "Data as Object",
        "name": "dataAsObject",
        "type": "boolean",
        "default": false,
        "description": "Whether to send the data as an object"
      },
      {
        "displayName": "Reconnect",
        "name": "reconnect",
        "type": "boolean",
        "default": true,
        "description": "Whether to automatically reconnect if disconnected"
      },
      {
        "displayName": "Reconnect Limit",
        "name": "reconnectLimit",
        "type": "number",
        "default": 50,
        "description": "Maximum number of reconnect attempts"
      },
      {
        "displayName": "Send Property",
        "name": "sendOnlyProperty",
        "type": "string",
        "default": "",
        "description": "The only property to send. If empty the whole item will be sent."
      }
    ]
  }
]', '[]', '[
  {
    "name": "amqp",
    "required": true,
    "testedBy": "amqpConnectionTest"
  }
]', '[
  "main"
]', NULL, 1759383149);
