-- Node Data Import for Cloudflare D1 (Part 295/525)
-- Generated: 2025-10-03T05:06:10.713Z
-- Nodes 295-295 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.pipedriveTrigger', 'n8n-nodes-base', 'Pipedrive Trigger', 'Starts the workflow when Pipedrive events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 1, '1.1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "apiToken",
    "options": [
      {
        "name": "API Token",
        "value": "apiToken"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Incoming Authentication",
    "name": "incomingAuthentication",
    "type": "options",
    "default": "none",
    "description": "If authentication should be activated for the webhook (makes it more secure)",
    "options": [
      {
        "name": "Basic Auth",
        "value": "basicAuth"
      },
      {
        "name": "None",
        "value": "none"
      }
    ]
  },
  {
    "displayName": "Action",
    "name": "action",
    "type": "options",
    "default": "*",
    "description": "Type of action to receive notifications about",
    "options": [
      {
        "name": "Added",
        "value": "added",
        "description": "Data got added",
        "action": "Data was added"
      },
      {
        "name": "All",
        "value": "*",
        "description": "Any change",
        "action": "Any change"
      },
      {
        "name": "Deleted",
        "value": "deleted",
        "description": "Data got deleted",
        "action": "Data was deleted"
      },
      {
        "name": "Merged",
        "value": "merged",
        "description": "Data got merged",
        "action": "Data was merged"
      },
      {
        "name": "Updated",
        "value": "updated",
        "description": "Data got updated",
        "action": "Data was updated"
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Action",
    "name": "action",
    "type": "options",
    "default": "*",
    "description": "Type of action to receive notifications about",
    "options": [
      {
        "name": "All",
        "value": "*",
        "description": "Any change",
        "action": "Any change"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Data got added",
        "action": "Data was added"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Data got deleted",
        "action": "Data was deleted"
      },
      {
        "name": "Change",
        "value": "change",
        "description": "Data got changed",
        "action": "Data was changed"
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          {
            "_cnd": {
              "lte": 1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Entity",
    "name": "entity",
    "type": "options",
    "default": "*",
    "description": "Type of object to receive notifications about",
    "options": [
      {
        "name": "Activity",
        "value": "activity"
      },
      {
        "name": "Activity Type",
        "value": "activityType"
      },
      {
        "name": "All",
        "value": "*"
      },
      {
        "name": "Deal",
        "value": "deal"
      },
      {
        "name": "Note",
        "value": "note"
      },
      {
        "name": "Organization",
        "value": "organization"
      },
      {
        "name": "Person",
        "value": "person"
      },
      {
        "name": "Pipeline",
        "value": "pipeline"
      },
      {
        "name": "Product",
        "value": "product"
      },
      {
        "name": "Stage",
        "value": "stage"
      },
      {
        "name": "User",
        "value": "user"
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          {
            "_cnd": {
              "lte": 1
            }
          }
        ]
      }
    }
  },
  {
    "displayName": "Object",
    "name": "object",
    "type": "options",
    "default": "*",
    "description": "Type of object to receive notifications about",
    "options": [
      {
        "name": "Activity",
        "value": "activity"
      },
      {
        "name": "Activity Type",
        "value": "activityType"
      },
      {
        "name": "All",
        "value": "*"
      },
      {
        "name": "Deal",
        "value": "deal"
      },
      {
        "name": "Note",
        "value": "note"
      },
      {
        "name": "Organization",
        "value": "organization"
      },
      {
        "name": "Person",
        "value": "person"
      },
      {
        "name": "Pipeline",
        "value": "pipeline"
      },
      {
        "name": "Product",
        "value": "product"
      },
      {
        "name": "Stage",
        "value": "stage"
      },
      {
        "name": "User",
        "value": "user"
      }
    ],
    "displayOptions": {
      "hide": {
        "@version": [
          {
            "_cnd": {
              "gte": 1.1
            }
          }
        ]
      }
    }
  }
]', '[
  {
    "operation": "added",
    "name": "Added",
    "description": "Data got added"
  },
  {
    "operation": "*",
    "name": "All",
    "description": "Any change"
  },
  {
    "operation": "deleted",
    "name": "Deleted",
    "description": "Data got deleted"
  },
  {
    "operation": "merged",
    "name": "Merged",
    "description": "Data got merged"
  },
  {
    "operation": "updated",
    "name": "Updated",
    "description": "Data got updated"
  }
]', '[
  {
    "name": "pipedriveApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "apiToken"
        ]
      }
    }
  },
  {
    "name": "pipedriveOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ]
      }
    }
  },
  {
    "name": "httpBasicAuth",
    "required": true,
    "displayOptions": {
      "show": {
        "incomingAuthentication": [
          "basicAuth"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383154);
