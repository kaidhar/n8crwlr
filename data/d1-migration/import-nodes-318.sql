-- Node Data Import for Cloudflare D1 (Part 318/525)
-- Generated: 2025-10-03T05:06:10.872Z
-- Nodes 318-318 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.redis', 'n8n-nodes-base', 'Redis', 'Get, send and update data in Redis', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "info",
    "options": [
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a key from Redis",
        "action": "Delete a key from Redis"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get the value of a key from Redis",
        "action": "Get the value of a key from Redis"
      },
      {
        "name": "Increment",
        "value": "incr",
        "description": "Atomically increments a key by 1. Creates the key if it does not exist.",
        "action": "Atomically increment a key by 1. Creates the key if it does not exist."
      },
      {
        "name": "Info",
        "value": "info",
        "description": "Returns generic information about the Redis instance",
        "action": "Return generic information about the Redis instance"
      },
      {
        "name": "Keys",
        "value": "keys",
        "description": "Returns all the keys matching a pattern",
        "action": "Return all keys matching a pattern"
      },
      {
        "name": "Pop",
        "value": "pop",
        "description": "Pop data from a redis list",
        "action": "Pop data from a redis list"
      },
      {
        "name": "Publish",
        "value": "publish",
        "description": "Publish message to redis channel",
        "action": "Publish message to redis channel"
      },
      {
        "name": "Push",
        "value": "push",
        "description": "Push data to a redis list",
        "action": "Push data to a redis list"
      },
      {
        "name": "Set",
        "value": "set",
        "description": "Set the value of a key in redis",
        "action": "Set the value of a key in redis"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Key",
    "name": "key",
    "type": "string",
    "default": "",
    "description": "Name of the key to delete from Redis",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "propertyName",
    "type": "string",
    "default": "propertyName",
    "description": "Name of the property to write received data to. Supports dot-notation. Example: \"data.person[0].name\".",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Key",
    "name": "key",
    "type": "string",
    "default": "",
    "description": "Name of the key to get from Redis",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Key Type",
    "name": "keyType",
    "type": "options",
    "default": "automatic",
    "description": "The type of the key to get",
    "options": [
      {
        "name": "Automatic",
        "value": "automatic",
        "description": "Requests the type before requesting the data (slower)"
      },
      {
        "name": "Hash",
        "value": "hash",
        "description": "Data in key is of type ''hash''"
      },
      {
        "name": "List",
        "value": "list",
        "description": "Data in key is of type ''lists''"
      },
      {
        "name": "Sets",
        "value": "sets",
        "description": "Data in key is of type ''sets''"
      },
      {
        "name": "String",
        "value": "string",
        "description": "Data in key is of type ''string''"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "get"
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
        "displayName": "Dot Notation",
        "name": "dotNotation",
        "type": "boolean",
        "default": true,
        "description": "<p>By default, dot-notation is used in property names. This means that \"a.b\" will set the property \"b\" underneath \"a\" so { \"a\": { \"b\": value} }.<p></p>If that is not intended this can be deactivated, it will then set { \"a.b\": value } instead.</p>."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Key",
    "name": "key",
    "type": "string",
    "default": "",
    "description": "Name of the key to increment",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "incr"
        ]
      }
    }
  },
  {
    "displayName": "Expire",
    "name": "expire",
    "type": "boolean",
    "default": false,
    "description": "Whether to set a timeout on key",
    "displayOptions": {
      "show": {
        "operation": [
          "incr"
        ]
      }
    }
  },
  {
    "displayName": "TTL",
    "name": "ttl",
    "type": "number",
    "default": 60,
    "description": "Number of seconds before key expiration",
    "displayOptions": {
      "show": {
        "operation": [
          "incr"
        ],
        "expire": [
          true
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Key Pattern",
    "name": "keyPattern",
    "type": "string",
    "default": "",
    "description": "The key pattern for the keys to return",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "keys"
        ]
      }
    }
  },
  {
    "displayName": "Get Values",
    "name": "getValues",
    "type": "boolean",
    "default": true,
    "description": "Whether to get the value of matching keys",
    "displayOptions": {
      "show": {
        "operation": [
          "keys"
        ]
      }
    }
  },
  {
    "displayName": "Key",
    "name": "key",
    "type": "string",
    "default": "",
    "description": "Name of the key to set in Redis",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "set"
        ]
      }
    }
  },
  {
    "displayName": "Value",
    "name": "value",
    "type": "string",
    "default": "",
    "description": "The value to write in Redis",
    "displayOptions": {
      "show": {
        "operation": [
          "set"
        ]
      }
    }
  },
  {
    "displayName": "Key Type",
    "name": "keyType",
    "type": "options",
    "default": "automatic",
    "description": "The type of the key to set",
    "options": [
      {
        "name": "Automatic",
        "value": "automatic",
        "description": "Tries to figure out the type automatically depending on the data"
      },
      {
        "name": "Hash",
        "value": "hash",
        "description": "Data in key is of type ''hash''"
      },
      {
        "name": "List",
        "value": "list",
        "description": "Data in key is of type ''lists''"
      },
      {
        "name": "Sets",
        "value": "sets",
        "description": "Data in key is of type ''sets''"
      },
      {
        "name": "String",
        "value": "string",
        "description": "Data in key is of type ''string''"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "set"
        ]
      }
    }
  },
  {
    "displayName": "Value Is JSON",
    "name": "valueIsJSON",
    "type": "boolean",
    "default": true,
    "description": "Whether the value is JSON or key value pairs",
    "displayOptions": {
      "show": {
        "keyType": [
          "hash"
        ]
      }
    }
  },
  {
    "displayName": "Expire",
    "name": "expire",
    "type": "boolean",
    "default": false,
    "description": "Whether to set a timeout on key",
    "displayOptions": {
      "show": {
        "operation": [
          "set"
        ]
      }
    }
  },
  {
    "displayName": "TTL",
    "name": "ttl",
    "type": "number",
    "default": 60,
    "description": "Number of seconds before key expiration",
    "displayOptions": {
      "show": {
        "operation": [
          "set"
        ],
        "expire": [
          true
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Channel",
    "name": "channel",
    "type": "string",
    "default": "",
    "description": "Channel name",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "publish"
        ]
      }
    }
  },
  {
    "displayName": "Data",
    "name": "messageData",
    "type": "string",
    "default": "",
    "description": "Data to publish",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "publish"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "string",
    "default": "",
    "description": "Name of the list in Redis",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "push",
          "pop"
        ]
      }
    }
  },
  {
    "displayName": "Data",
    "name": "messageData",
    "type": "string",
    "default": "",
    "description": "Data to push",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "push"
        ]
      }
    }
  },
  {
    "displayName": "Tail",
    "name": "tail",
    "type": "boolean",
    "default": false,
    "description": "Whether to push or pop data from the end of the list",
    "displayOptions": {
      "show": {
        "operation": [
          "push",
          "pop"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "propertyName",
    "type": "string",
    "default": "propertyName",
    "description": "Optional name of the property to write received data to. Supports dot-notation. Example: \"data.person[0].name\".",
    "displayOptions": {
      "show": {
        "operation": [
          "pop"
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
        "displayName": "Dot Notation",
        "name": "dotNotation",
        "type": "boolean",
        "default": true,
        "description": "<p>By default, dot-notation is used in property names. This means that \"a.b\" will set the property \"b\" underneath \"a\" so { \"a\": { \"b\": value} }.<p></p>If that is not intended this can be deactivated, it will then set { \"a.b\": value } instead.</p>."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "pop"
        ]
      }
    }
  }
]', '[
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a key from Redis"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get the value of a key from Redis"
  },
  {
    "operation": "incr",
    "name": "Increment",
    "description": "Atomically increments a key by 1. Creates the key if it does not exist."
  },
  {
    "operation": "info",
    "name": "Info",
    "description": "Returns generic information about the Redis instance"
  },
  {
    "operation": "keys",
    "name": "Keys",
    "description": "Returns all the keys matching a pattern"
  },
  {
    "operation": "pop",
    "name": "Pop",
    "description": "Pop data from a redis list"
  },
  {
    "operation": "publish",
    "name": "Publish",
    "description": "Publish message to redis channel"
  },
  {
    "operation": "push",
    "name": "Push",
    "description": "Push data to a redis list"
  },
  {
    "operation": "set",
    "name": "Set",
    "description": "Set the value of a key in redis"
  }
]', '[
  {
    "name": "redis",
    "required": true,
    "testedBy": "redisConnectionTest"
  }
]', '[
  "main"
]', NULL, 1759383154);
