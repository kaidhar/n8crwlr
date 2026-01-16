-- Node Data Import for Cloudflare D1 (Part 198/525)
-- Generated: 2025-10-03T05:06:10.100Z
-- Nodes 198-198 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.kafkaTrigger', 'n8n-nodes-base', 'Kafka Trigger', 'Consume messages from a Kafka topic', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Topic",
    "name": "topic",
    "type": "string",
    "default": "",
    "description": "Name of the queue of topic to consume from",
    "required": true
  },
  {
    "displayName": "Group ID",
    "name": "groupId",
    "type": "string",
    "default": "",
    "description": "ID of the consumer group",
    "required": true
  },
  {
    "displayName": "Use Schema Registry",
    "name": "useSchemaRegistry",
    "type": "boolean",
    "default": false,
    "description": "Whether to use Confluent Schema Registry"
  },
  {
    "displayName": "Schema Registry URL",
    "name": "schemaRegistryUrl",
    "type": "string",
    "default": "",
    "description": "URL of the schema registry",
    "required": true,
    "displayOptions": {
      "show": {
        "useSchemaRegistry": [
          true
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
        "displayName": "Allow Topic Creation",
        "name": "allowAutoTopicCreation",
        "type": "boolean",
        "default": false,
        "description": "Whether to allow sending message to a previously non exisiting topic"
      },
      {
        "displayName": "Auto Commit Threshold",
        "name": "autoCommitThreshold",
        "type": "number",
        "default": 0,
        "description": "The consumer will commit offsets after resolving a given number of messages"
      },
      {
        "displayName": "Auto Commit Interval",
        "name": "autoCommitInterval",
        "type": "number",
        "default": 0,
        "description": "The consumer will commit offsets after a given period, for example, five seconds",
        "hint": "Value in milliseconds"
      },
      {
        "displayName": "Heartbeat Interval",
        "name": "heartbeatInterval",
        "type": "number",
        "default": 3000,
        "description": "Heartbeats are used to ensure that the consumer''s session stays active",
        "hint": "The value must be set lower than Session Timeout"
      },
      {
        "displayName": "Max Number of Requests",
        "name": "maxInFlightRequests",
        "type": "number",
        "default": 1,
        "description": "The maximum number of unacknowledged requests the client will send on a single connection"
      },
      {
        "displayName": "Read Messages From Beginning",
        "name": "fromBeginning",
        "type": "boolean",
        "default": true,
        "description": "Whether to read message from beginning"
      },
      {
        "displayName": "JSON Parse Message",
        "name": "jsonParseMessage",
        "type": "boolean",
        "default": false,
        "description": "Whether to try to parse the message to an object"
      },
      {
        "displayName": "Parallel Processing",
        "name": "parallelProcessing",
        "type": "boolean",
        "default": true,
        "displayOptions": {
          "hide": {
            "@version": [
              1
            ]
          }
        },
        "description": "Whether to process messages in parallel or by keeping the message in order"
      },
      {
        "displayName": "Only Message",
        "name": "onlyMessage",
        "type": "boolean",
        "displayOptions": {
          "show": {
            "jsonParseMessage": [
              true
            ]
          }
        },
        "default": false,
        "description": "Whether to return only the message property"
      },
      {
        "displayName": "Return Headers",
        "name": "returnHeaders",
        "type": "boolean",
        "default": false,
        "description": "Whether to return the headers received from Kafka"
      },
      {
        "displayName": "Session Timeout",
        "name": "sessionTimeout",
        "type": "number",
        "default": 30000,
        "description": "The time to await a response in ms",
        "hint": "Value in milliseconds"
      }
    ]
  }
]', '[]', '[
  {
    "name": "kafka",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
