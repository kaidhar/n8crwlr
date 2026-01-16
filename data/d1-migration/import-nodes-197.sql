-- Node Data Import for Cloudflare D1 (Part 197/525)
-- Generated: 2025-10-03T05:06:10.092Z
-- Nodes 197-197 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.kafka', 'n8n-nodes-base', 'Kafka', 'Sends messages to a Kafka topic', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Topic",
    "name": "topic",
    "type": "string",
    "default": "",
    "description": "Name of the queue of topic to publish to"
  },
  {
    "displayName": "Send Input Data",
    "name": "sendInputData",
    "type": "boolean",
    "default": true,
    "description": "Whether to send the data the node receives as JSON to Kafka"
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The message to be sent",
    "displayOptions": {
      "show": {
        "sendInputData": [
          false
        ]
      }
    }
  },
  {
    "displayName": "JSON Parameters",
    "name": "jsonParameters",
    "type": "boolean",
    "default": false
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
    "displayName": "Use Key",
    "name": "useKey",
    "type": "boolean",
    "default": false,
    "description": "Whether to use a message key"
  },
  {
    "displayName": "Key",
    "name": "key",
    "type": "string",
    "default": "",
    "description": "The message key",
    "required": true,
    "displayOptions": {
      "show": {
        "useKey": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Event Name",
    "name": "eventName",
    "type": "string",
    "default": "",
    "description": "Namespace and Name of Schema in Schema Registry (namespace.name)",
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
    "displayName": "Headers",
    "name": "headersUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "headerValues",
        "displayName": "Header",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "jsonParameters": [
          false
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Headers (JSON)",
    "name": "headerParametersJson",
    "type": "json",
    "default": "",
    "description": "Header parameters as JSON (flat object)",
    "displayOptions": {
      "show": {
        "jsonParameters": [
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
        "displayName": "Acks",
        "name": "acks",
        "type": "boolean",
        "default": false,
        "description": "Whether or not producer must wait for acknowledgement from all replicas"
      },
      {
        "displayName": "Compression",
        "name": "compression",
        "type": "boolean",
        "default": false,
        "description": "Whether to send the data in a compressed format using the GZIP codec"
      },
      {
        "displayName": "Timeout",
        "name": "timeout",
        "type": "number",
        "default": 30000,
        "description": "The time to await a response in ms"
      }
    ]
  }
]', '[]', '[
  {
    "name": "kafka",
    "required": true,
    "testedBy": "kafkaConnectionTest"
  }
]', '[
  "main"
]', NULL, 1759383152);
