-- Node Data Import for Cloudflare D1 (Part 342/525)
-- Generated: 2025-10-03T05:06:11.027Z
-- Nodes 342-342 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.signl4', 'n8n-nodes-base', 'SIGNL4', 'Consume SIGNL4 API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "alert",
    "options": [
      {
        "name": "Alert",
        "value": "alert"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "send",
    "options": [
      {
        "name": "Send",
        "value": "send",
        "description": "Send an alert",
        "action": "Send an alert"
      },
      {
        "name": "Resolve",
        "value": "resolve",
        "description": "Resolve an alert",
        "action": "Resolve an alert"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "alert"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "A more detailed description for the alert",
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "alert"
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
        "displayName": "Alerting Scenario",
        "name": "alertingScenario",
        "type": "options",
        "options": [
          {
            "name": "Single ACK",
            "value": "single_ack",
            "description": "In case only one person needs to confirm this Signl"
          },
          {
            "name": "Multi ACK",
            "value": "multi_ack",
            "description": "In case this alert must be confirmed by the number of people who are on duty at the time this Singl is raised"
          }
        ],
        "default": "single_ack"
      },
      {
        "displayName": "Attachments",
        "name": "attachmentsUi",
        "placeholder": "Add Attachments",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": false
        },
        "options": [
          {
            "name": "attachmentsBinary",
            "displayName": "Attachments Binary",
            "values": [
              {
                "displayName": "Property Name",
                "name": "property",
                "type": "string",
                "placeholder": "data",
                "default": "",
                "description": "Name of the binary properties which contain data which should be added as attachment"
              }
            ]
          }
        ],
        "default": {}
      },
      {
        "displayName": "External ID",
        "name": "externalId",
        "type": "string",
        "default": "",
        "description": "If the event originates from a record in a 3rd party system, use this parameter to pass the unique ID of that record. That ID will be communicated in outbound webhook notifications from SIGNL4, which is great for correlation/synchronization of that record with the alert. If you resolve / close an alert you must use the same External ID as in the original alert."
      },
      {
        "displayName": "Filtering",
        "name": "filtering",
        "type": "boolean",
        "default": false,
        "description": "Whether to apply event filtering for this event, or not. If set to true, the event will only trigger a notification to the team, if it contains at least one keyword from one of your services and system categories (i.e. it is whitelisted)"
      },
      {
        "displayName": "Location",
        "name": "locationFieldsUi",
        "type": "fixedCollection",
        "placeholder": "Add Location",
        "default": {},
        "description": "Transmit location information (''latitude, longitude'') with your event and display a map in the mobile app",
        "options": [
          {
            "name": "locationFieldsValues",
            "displayName": "Location",
            "values": [
              {
                "displayName": "Latitude",
                "name": "latitude",
                "type": "string",
                "required": true,
                "description": "The location latitude",
                "default": ""
              },
              {
                "displayName": "Longitude",
                "name": "longitude",
                "type": "string",
                "required": true,
                "description": "The location longitude",
                "default": ""
              }
            ]
          }
        ]
      },
      {
        "displayName": "Service",
        "name": "service",
        "type": "string",
        "default": "",
        "description": "Assigns the alert to the service/system category with the specified name"
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "The title or subject of this alert"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "send"
        ],
        "resource": [
          "alert"
        ]
      }
    }
  },
  {
    "displayName": "External ID",
    "name": "externalId",
    "type": "string",
    "default": "",
    "description": "If the event originates from a record in a 3rd party system, use this parameter to pass the unique ID of that record. That ID will be communicated in outbound webhook notifications from SIGNL4, which is great for correlation/synchronization of that record with the alert. If you resolve / close an alert you must use the same External ID as in the original alert.",
    "displayOptions": {
      "show": {
        "operation": [
          "resolve"
        ],
        "resource": [
          "alert"
        ]
      }
    }
  }
]', '[
  {
    "operation": "send",
    "name": "Send",
    "description": "Send an alert"
  },
  {
    "operation": "resolve",
    "name": "Resolve",
    "description": "Resolve an alert"
  }
]', '[
  {
    "name": "signl4Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
