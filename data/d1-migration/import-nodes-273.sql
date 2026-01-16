-- Node Data Import for Cloudflare D1 (Part 273/525)
-- Generated: 2025-10-03T05:06:10.548Z
-- Nodes 273-273 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.onfleetTrigger', 'n8n-nodes-base', 'Onfleet Trigger', 'Starts the workflow when Onfleet events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Trigger On",
    "name": "triggerOn",
    "type": "options",
    "default": [],
    "options": [
      {
        "name": "SMS Recipient Opt Out",
        "value": "SMSRecipientOptOut"
      },
      {
        "name": "SMS Recipient Response Missed",
        "value": "smsRecipientResponseMissed"
      },
      {
        "name": "Task Arrival",
        "value": "taskArrival"
      },
      {
        "name": "Task Assigned",
        "value": "taskAssigned"
      },
      {
        "name": "Task Cloned",
        "value": "taskCloned"
      },
      {
        "name": "Task Completed",
        "value": "taskCompleted"
      },
      {
        "name": "Task Created",
        "value": "taskCreated"
      },
      {
        "name": "Task Delayed",
        "value": "taskDelayed"
      },
      {
        "name": "Task Deleted",
        "value": "taskDeleted"
      },
      {
        "name": "Task ETA",
        "value": "taskEta"
      },
      {
        "name": "Task Failed",
        "value": "taskFailed"
      },
      {
        "name": "Task Started",
        "value": "taskStarted"
      },
      {
        "name": "Task Unassigned",
        "value": "taskUnassigned"
      },
      {
        "name": "Task Updated",
        "value": "taskUpdated"
      },
      {
        "name": "Worker Created",
        "value": "workerCreated"
      },
      {
        "name": "Worker Deleted",
        "value": "workerDeleted"
      },
      {
        "name": "Worker Duty",
        "value": "workerDuty"
      }
    ],
    "required": true
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "A name for the webhook for identification"
      }
    ]
  }
]', '[]', '[
  {
    "name": "onfleetApi",
    "required": true,
    "testedBy": "onfleetApiTest"
  }
]', '[
  "main"
]', NULL, 1759383153);
