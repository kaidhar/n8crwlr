-- Node Data Import for Cloudflare D1 (Part 507/525)
-- Generated: 2025-10-03T05:06:12.589Z
-- Nodes 507-507 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.chat', '@n8n/n8n-nodes-langchain', 'Respond to Chat', 'Send a message to a chat', 'input', 'programmatic', 1, 1, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Verify you''re using a chat trigger with the ''Response Mode'' option set to ''Using Response Nodes''",
    "name": "generalNotice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "required": true,
    "typeOptions": {
      "rows": 6
    }
  },
  {
    "displayName": "Wait for User Reply",
    "name": "waitUserReply",
    "type": "boolean",
    "default": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Add Memory Input Connection",
        "name": "memoryConnection",
        "type": "boolean",
        "default": false
      },
      {
        "displayName": "Limit Wait Time",
        "name": "limitWaitTime",
        "type": "fixedCollection",
        "description": "Whether to limit the time this node should wait for a user response before execution resumes",
        "default": {
          "values": {
            "limitType": "afterTimeInterval",
            "resumeAmount": 45,
            "resumeUnit": "minutes"
          }
        },
        "options": [
          {
            "displayName": "Values",
            "name": "values",
            "values": [
              {
                "displayName": "Limit Type",
                "name": "limitType",
                "type": "options",
                "default": "afterTimeInterval",
                "description": "Sets the condition for the execution to resume. Can be a specified date or after some time.",
                "options": [
                  {
                    "name": "After Time Interval",
                    "description": "Waits for a certain amount of time",
                    "value": "afterTimeInterval"
                  },
                  {
                    "name": "At Specified Time",
                    "description": "Waits until the set date and time to continue",
                    "value": "atSpecifiedTime"
                  }
                ]
              },
              {
                "displayName": "Amount",
                "name": "resumeAmount",
                "type": "number",
                "displayOptions": {
                  "show": {
                    "limitType": [
                      "afterTimeInterval"
                    ]
                  }
                },
                "typeOptions": {
                  "minValue": 0,
                  "numberPrecision": 2
                },
                "default": 1,
                "description": "The time to wait"
              },
              {
                "displayName": "Unit",
                "name": "resumeUnit",
                "type": "options",
                "displayOptions": {
                  "show": {
                    "limitType": [
                      "afterTimeInterval"
                    ]
                  }
                },
                "options": [
                  {
                    "name": "Minutes",
                    "value": "minutes"
                  },
                  {
                    "name": "Hours",
                    "value": "hours"
                  },
                  {
                    "name": "Days",
                    "value": "days"
                  }
                ],
                "default": "hours",
                "description": "Unit of the interval value"
              },
              {
                "displayName": "Max Date and Time",
                "name": "maxDateAndTime",
                "type": "dateTime",
                "displayOptions": {
                  "show": {
                    "limitType": [
                      "atSpecifiedTime"
                    ]
                  }
                },
                "default": "",
                "description": "Continue execution after the specified date and time"
              }
            ]
          }
        ],
        "displayOptions": {
          "show": {
            "/waitUserReply": [
              true
            ]
          }
        }
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383158);
