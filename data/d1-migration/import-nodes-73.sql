-- Node Data Import for Cloudflare D1 (Part 73/525)
-- Generated: 2025-10-03T05:06:09.306Z
-- Nodes 73-73 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.cron', 'n8n-nodes-base', 'Cron', 'Triggers the workflow at a specific time', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "This workflow will run on the schedule you define here once you <a data-key=\"activate\">activate</a> it.<br><br>For testing, you can also trigger it manually: by going back to the canvas and clicking ''execute workflow''",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Trigger Times",
    "name": "triggerTimes",
    "type": "fixedCollection",
    "default": {},
    "description": "Triggers for the workflow",
    "options": [
      {
        "name": "item",
        "displayName": "Item",
        "values": [
          {
            "displayName": "Mode",
            "name": "mode",
            "type": "options",
            "options": [
              {
                "name": "Every Minute",
                "value": "everyMinute"
              },
              {
                "name": "Every Hour",
                "value": "everyHour"
              },
              {
                "name": "Every Day",
                "value": "everyDay"
              },
              {
                "name": "Every Week",
                "value": "everyWeek"
              },
              {
                "name": "Every Month",
                "value": "everyMonth"
              },
              {
                "name": "Every X",
                "value": "everyX"
              },
              {
                "name": "Custom",
                "value": "custom"
              }
            ],
            "default": "everyDay",
            "description": "How often to trigger."
          },
          {
            "displayName": "Hour",
            "name": "hour",
            "type": "number",
            "typeOptions": {
              "minValue": 0,
              "maxValue": 23
            },
            "displayOptions": {
              "hide": {
                "mode": [
                  "custom",
                  "everyHour",
                  "everyMinute",
                  "everyX"
                ]
              }
            },
            "default": 14,
            "description": "The hour of the day to trigger (24h format)"
          },
          {
            "displayName": "Minute",
            "name": "minute",
            "type": "number",
            "typeOptions": {
              "minValue": 0,
              "maxValue": 59
            },
            "displayOptions": {
              "hide": {
                "mode": [
                  "custom",
                  "everyMinute",
                  "everyX"
                ]
              }
            },
            "default": 0,
            "description": "The minute of the day to trigger"
          },
          {
            "displayName": "Day of Month",
            "name": "dayOfMonth",
            "type": "number",
            "displayOptions": {
              "show": {
                "mode": [
                  "everyMonth"
                ]
              }
            },
            "typeOptions": {
              "minValue": 1,
              "maxValue": 31
            },
            "default": 1,
            "description": "The day of the month to trigger"
          },
          {
            "displayName": "Weekday",
            "name": "weekday",
            "type": "options",
            "displayOptions": {
              "show": {
                "mode": [
                  "everyWeek"
                ]
              }
            },
            "options": [
              {
                "name": "Monday",
                "value": "1"
              },
              {
                "name": "Tuesday",
                "value": "2"
              },
              {
                "name": "Wednesday",
                "value": "3"
              },
              {
                "name": "Thursday",
                "value": "4"
              },
              {
                "name": "Friday",
                "value": "5"
              },
              {
                "name": "Saturday",
                "value": "6"
              },
              {
                "name": "Sunday",
                "value": "0"
              }
            ],
            "default": "1",
            "description": "The weekday to trigger"
          },
          {
            "displayName": "Cron Expression",
            "name": "cronExpression",
            "type": "string",
            "displayOptions": {
              "show": {
                "mode": [
                  "custom"
                ]
              }
            },
            "default": "* * * * * *",
            "description": "Use custom cron expression. Values and ranges as follows:<ul><li>Seconds: 0-59</li><li>Minutes: 0 - 59</li><li>Hours: 0 - 23</li><li>Day of Month: 1 - 31</li><li>Months: 0 - 11 (Jan - Dec)</li><li>Day of Week: 0 - 6 (Sun - Sat)</li></ul>"
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "number",
            "typeOptions": {
              "minValue": 0,
              "maxValue": 1000
            },
            "displayOptions": {
              "show": {
                "mode": [
                  "everyX"
                ]
              }
            },
            "default": 2,
            "description": "All how many X minutes/hours it should trigger"
          },
          {
            "displayName": "Unit",
            "name": "unit",
            "type": "options",
            "displayOptions": {
              "show": {
                "mode": [
                  "everyX"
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
              }
            ],
            "default": "hours",
            "description": "If it should trigger all X minutes or hours"
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true,
      "multipleValueButtonText": "Add Time"
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383150);
