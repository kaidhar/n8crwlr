-- Node Data Import for Cloudflare D1 (Part 311/525)
-- Generated: 2025-10-03T05:06:10.827Z
-- Nodes 311-311 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.rabbitmq', 'n8n-nodes-base', 'RabbitMQ', 'Sends messages to a RabbitMQ topic', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "hidden",
    "default": "sendMessage",
    "options": [
      {
        "name": "Send a Message to RabbitMQ",
        "value": "sendMessage",
        "action": "Send a Message to RabbitMQ"
      },
      {
        "name": "Delete From Queue",
        "value": "deleteMessage",
        "action": "Delete From Queue"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "sendMessage",
    "options": [
      {
        "name": "Send a Message to RabbitMQ",
        "value": "sendMessage",
        "action": "Send a Message to RabbitMQ"
      },
      {
        "name": "Delete From Queue",
        "value": "deleteMessage",
        "action": "Delete From Queue"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1.1
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Will delete an item from the queue triggered earlier in the workflow by a RabbitMQ Trigger node",
    "name": "deleteMessage",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "deleteMessage"
        ]
      }
    }
  },
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "queue",
    "description": "To where data should be moved",
    "options": [
      {
        "name": "Queue",
        "value": "queue",
        "description": "Publish data to queue"
      },
      {
        "name": "Exchange",
        "value": "exchange",
        "description": "Publish data to exchange"
      }
    ],
    "displayOptions": {
      "hide": {
        "operation": [
          "deleteMessage"
        ]
      }
    }
  },
  {
    "displayName": "Queue / Topic",
    "name": "queue",
    "type": "string",
    "default": "",
    "description": "Name of the queue to publish to",
    "displayOptions": {
      "show": {
        "mode": [
          "queue"
        ]
      },
      "hide": {
        "operation": [
          "deleteMessage"
        ]
      }
    }
  },
  {
    "displayName": "Exchange",
    "name": "exchange",
    "type": "string",
    "default": "",
    "description": "Name of the exchange to publish to",
    "displayOptions": {
      "show": {
        "mode": [
          "exchange"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "exchangeType",
    "type": "options",
    "default": "fanout",
    "description": "Type of exchange",
    "options": [
      {
        "name": "Direct",
        "value": "direct",
        "description": "Direct exchange type"
      },
      {
        "name": "Topic",
        "value": "topic",
        "description": "Topic exchange type"
      },
      {
        "name": "Headers",
        "value": "headers",
        "description": "Headers exchange type"
      },
      {
        "name": "Fanout",
        "value": "fanout",
        "description": "Fanout exchange type"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "exchange"
        ]
      }
    }
  },
  {
    "displayName": "Routing Key",
    "name": "routingKey",
    "type": "string",
    "default": "",
    "description": "The routing key for the message",
    "displayOptions": {
      "show": {
        "mode": [
          "exchange"
        ]
      }
    }
  },
  {
    "displayName": "Send Input Data",
    "name": "sendInputData",
    "type": "boolean",
    "default": true,
    "description": "Whether to send the data the node receives as JSON",
    "displayOptions": {
      "show": {
        "operation": [
          "sendMessage"
        ]
      }
    }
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Alternate Exchange",
        "name": "alternateExchange",
        "type": "string",
        "displayOptions": {
          "show": {
            "/mode": [
              "exchange"
            ]
          }
        },
        "default": "",
        "description": "An exchange to send messages to if this exchange can’t route them to any queues"
      },
      {
        "displayName": "Arguments",
        "name": "arguments",
        "placeholder": "Add Argument",
        "description": "Arguments to add, See <a href=\"https://amqp-node.github.io/amqplib/channel_api.html#channel_publish\" target=\"_blank\">here</a> for valid options",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "argument",
            "displayName": "Argument",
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
        ]
      },
      {
        "displayName": "Auto Delete Queue",
        "name": "autoDelete",
        "type": "boolean",
        "default": false,
        "description": "Whether the queue will be deleted when the number of consumers drops to zero"
      },
      {
        "displayName": "Durable",
        "name": "durable",
        "type": "boolean",
        "default": true,
        "description": "Whether the queue will survive broker restarts"
      },
      {
        "displayName": "Exclusive",
        "name": "exclusive",
        "type": "boolean",
        "displayOptions": {
          "show": {
            "/mode": [
              "queue"
            ]
          }
        },
        "default": false,
        "description": "Whether to scope the queue to the connection"
      },
      {
        "displayName": "Headers",
        "name": "headers",
        "placeholder": "Add Header",
        "description": "Headers to add",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "header",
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
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "sendMessage"
        ]
      }
    }
  }
]', '[
  {
    "operation": "sendMessage",
    "name": "Send a Message to RabbitMQ"
  },
  {
    "operation": "deleteMessage",
    "name": "Delete From Queue"
  }
]', '[
  {
    "name": "rabbitmq",
    "required": true,
    "testedBy": "rabbitmqConnectionTest"
  }
]', '[
  "main"
]', NULL, 1759383154);
