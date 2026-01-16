-- Node Data Import for Cloudflare D1 (Part 299/525)
-- Generated: 2025-10-03T05:06:10.740Z
-- Nodes 299-299 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.postgresTrigger', 'n8n-nodes-base', 'Postgres Trigger', 'Listens to Postgres messages', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Listen For",
    "name": "triggerMode",
    "type": "options",
    "default": "createTrigger",
    "options": [
      {
        "name": "Table Row Change Events",
        "value": "createTrigger",
        "description": "Insert, update or delete"
      },
      {
        "name": "Advanced",
        "value": "listenTrigger",
        "description": "Listen to existing Postgres channel"
      }
    ]
  },
  {
    "displayName": "Schema Name",
    "name": "schema",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": "public"
    },
    "required": true,
    "displayOptions": {
      "show": {
        "triggerMode": [
          "createTrigger"
        ]
      }
    }
  },
  {
    "displayName": "Table Name",
    "name": "tableName",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "triggerMode": [
          "createTrigger"
        ]
      }
    }
  },
  {
    "displayName": "Channel Name",
    "name": "channelName",
    "type": "string",
    "default": "",
    "description": "Name of the channel to listen to",
    "required": true,
    "displayOptions": {
      "show": {
        "triggerMode": [
          "listenTrigger"
        ]
      }
    }
  },
  {
    "displayName": "Event to listen for",
    "name": "firesOn",
    "type": "options",
    "default": "INSERT",
    "options": [
      {
        "name": "Insert",
        "value": "INSERT"
      },
      {
        "name": "Update",
        "value": "UPDATE"
      },
      {
        "name": "Delete",
        "value": "DELETE"
      }
    ],
    "displayOptions": {
      "show": {
        "triggerMode": [
          "createTrigger"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Channel Name",
        "name": "channelName",
        "type": "string",
        "placeholder": "e.g. n8n_channel",
        "description": "Name of the channel to listen to",
        "default": ""
      },
      {
        "displayName": "Function Name",
        "name": "functionName",
        "type": "string",
        "description": "Name of the function to create",
        "placeholder": "e.g. n8n_trigger_function()",
        "default": ""
      },
      {
        "displayName": "Replace if Exists",
        "name": "replaceIfExists",
        "type": "boolean",
        "description": "Whether to replace an existing function and trigger with the same name",
        "default": false
      },
      {
        "displayName": "Trigger Name",
        "name": "triggerName",
        "type": "string",
        "description": "Name of the trigger to create",
        "placeholder": "e.g. n8n_trigger",
        "default": ""
      }
    ],
    "displayOptions": {
      "show": {
        "triggerMode": [
          "createTrigger"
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
        "displayName": "Connection Timeout",
        "name": "connectionTimeout",
        "type": "number",
        "default": 30,
        "description": "Number of seconds reserved for connecting to the database"
      },
      {
        "displayName": "Delay Closing Idle Connection",
        "name": "delayClosingIdleConnection",
        "type": "number",
        "default": 0,
        "description": "Number of seconds to wait before idle connection would be eligible for closing",
        "typeOptions": {
          "minValue": 0
        }
      }
    ]
  }
]', '[]', '[
  {
    "name": "postgres",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
