-- Node Data Import for Cloudflare D1 (Part 33/525)
-- Generated: 2025-10-03T05:06:09.087Z
-- Nodes 33-33 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsSqs', 'n8n-nodes-base', 'AWS SQS', 'Sends messages to AWS SQS', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "sendMessage",
    "options": [
      {
        "name": "Send Message",
        "value": "sendMessage",
        "description": "Send a message to a queue",
        "action": "Send a message to a queue"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Queue Name or ID",
    "name": "queue",
    "type": "options",
    "default": "",
    "description": "Queue to send a message to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "sendMessage"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getQueues"
    }
  },
  {
    "displayName": "Queue Type",
    "name": "queueType",
    "type": "options",
    "default": "standard",
    "options": [
      {
        "name": "FIFO",
        "value": "fifo",
        "description": "FIFO SQS queue"
      },
      {
        "name": "Standard",
        "value": "standard",
        "description": "Standard SQS queue"
      }
    ]
  },
  {
    "displayName": "Send Input Data",
    "name": "sendInputData",
    "type": "boolean",
    "default": true,
    "description": "Whether to send the data the node receives as JSON to SQS"
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "Message to send to the queue",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "sendMessage"
        ],
        "sendInputData": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Message Group ID",
    "name": "messageGroupId",
    "type": "string",
    "default": "",
    "description": "Tag that specifies that a message belongs to a specific message group. Applies only to FIFO (first-in-first-out) queues.",
    "required": true,
    "displayOptions": {
      "show": {
        "queueType": [
          "fifo"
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
        "displayName": "Delay Seconds",
        "name": "delaySeconds",
        "type": "number",
        "displayOptions": {
          "show": {
            "/queueType": [
              "standard"
            ]
          }
        },
        "description": "How long, in seconds, to delay a message for",
        "default": 0,
        "typeOptions": {
          "minValue": 0,
          "maxValue": 900
        }
      },
      {
        "displayName": "Message Attributes",
        "name": "messageAttributes",
        "placeholder": "Add Attribute",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "description": "Attributes to set",
        "default": {},
        "options": [
          {
            "name": "binary",
            "displayName": "Binary",
            "values": [
              {
                "displayName": "Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Name of the attribute"
              },
              {
                "displayName": "Property Name",
                "name": "dataPropertyName",
                "type": "string",
                "default": "data",
                "description": "Name of the binary property which contains the data for the message attribute"
              }
            ]
          },
          {
            "name": "number",
            "displayName": "Number",
            "values": [
              {
                "displayName": "Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Name of the attribute"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "number",
                "default": 0,
                "description": "Number value of the attribute"
              }
            ]
          },
          {
            "name": "string",
            "displayName": "String",
            "values": [
              {
                "displayName": "Name",
                "name": "name",
                "type": "string",
                "default": "",
                "description": "Name of the attribute"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "String value of attribute"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Message Deduplication ID",
        "name": "messageDeduplicationId",
        "type": "string",
        "default": "",
        "description": "Token used for deduplication of sent messages. Applies only to FIFO (first-in-first-out) queues.",
        "displayOptions": {
          "show": {
            "/queueType": [
              "fifo"
            ]
          }
        }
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
    "name": "Send Message",
    "description": "Send a message to a queue"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
