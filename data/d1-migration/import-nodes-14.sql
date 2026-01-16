-- Node Data Import for Cloudflare D1 (Part 14/525)
-- Generated: 2025-10-03T05:06:08.986Z
-- Nodes 14-14 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.amqpTrigger', 'n8n-nodes-base', 'AMQP Trigger', 'Listens to AMQP 1.0 Messages', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Queue / Topic",
    "name": "sink",
    "type": "string",
    "default": "",
    "description": "Name of the queue of topic to listen to"
  },
  {
    "displayName": "Clientname",
    "name": "clientname",
    "type": "string",
    "default": "",
    "description": "Leave empty for non-durable topic subscriptions or queues"
  },
  {
    "displayName": "Subscription",
    "name": "subscription",
    "type": "string",
    "default": "",
    "description": "Leave empty for non-durable topic subscriptions or queues"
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
        "displayName": "Convert Body To String",
        "name": "jsonConvertByteArrayToString",
        "type": "boolean",
        "default": false,
        "description": "Whether to convert JSON Body content ([\"body\"][\"content\"]) from Byte Array to string. Needed for Azure Service Bus."
      },
      {
        "displayName": "JSON Parse Body",
        "name": "jsonParseBody",
        "type": "boolean",
        "default": false,
        "description": "Whether to parse the body to an object"
      },
      {
        "displayName": "Messages per Cicle",
        "name": "pullMessagesNumber",
        "type": "number",
        "default": 100,
        "description": "Number of messages to pull from the bus for every cicle"
      },
      {
        "displayName": "Only Body",
        "name": "onlyBody",
        "type": "boolean",
        "default": false,
        "description": "Whether to return only the body property"
      },
      {
        "displayName": "Parallel Processing",
        "name": "parallelProcessing",
        "type": "boolean",
        "default": true,
        "description": "Whether to process messages in parallel"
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
        "displayName": "Sleep Time",
        "name": "sleepTime",
        "type": "number",
        "default": 10,
        "description": "Milliseconds to sleep after every cicle"
      }
    ]
  }
]', '[]', '[
  {
    "name": "amqp",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
