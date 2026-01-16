-- Node Data Import for Cloudflare D1 (Part 377/525)
-- Generated: 2025-10-03T05:06:11.271Z
-- Nodes 377-377 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.theHiveTrigger', 'n8n-nodes-base', 'TheHive Trigger', 'Starts the workflow when TheHive events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 1, '2', NULL, '[
  {
    "displayName": "You must set up the webhook in TheHive — instructions <a href=\"https://docs.n8n.io/integrations/builtin/trigger-nodes/n8n-nodes-base.thehivetrigger/#configure-a-webhook-in-thehive\" target=\"_blank\">here</a>",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Events types",
    "options": [
      {
        "name": "*",
        "value": "*",
        "description": "Any time any event is triggered (Wildcard Event)"
      },
      {
        "name": "Alert Created",
        "value": "alert_create",
        "description": "Triggered when an alert is created"
      },
      {
        "name": "Alert Deleted",
        "value": "alert_delete",
        "description": "Triggered when an alert is deleted"
      },
      {
        "name": "Alert Updated",
        "value": "alert_update",
        "description": "Triggered when an alert is updated"
      },
      {
        "name": "Case Created",
        "value": "case_create",
        "description": "Triggered when a case is created"
      },
      {
        "name": "Case Deleted",
        "value": "case_delete",
        "description": "Triggered when a case is deleted"
      },
      {
        "name": "Case Updated",
        "value": "case_update",
        "description": "Triggered when a case is updated"
      },
      {
        "name": "Log Created",
        "value": "case_task_log_create",
        "description": "Triggered when a task log is created"
      },
      {
        "name": "Log Deleted",
        "value": "case_task_log_delete",
        "description": "Triggered when a task log is deleted"
      },
      {
        "name": "Log Updated",
        "value": "case_task_log_update",
        "description": "Triggered when a task log is updated"
      },
      {
        "name": "Observable Created",
        "value": "case_artifact_create",
        "description": "Triggered when an observable is created"
      },
      {
        "name": "Observable Deleted",
        "value": "case_artifact_delete",
        "description": "Triggered when an observable is deleted"
      },
      {
        "name": "Observable Updated",
        "value": "case_artifact_update",
        "description": "Triggered when an observable is updated"
      },
      {
        "name": "Task Created",
        "value": "case_task_create",
        "description": "Triggered when a task is created"
      },
      {
        "name": "Task Deleted",
        "value": "case_task_delete",
        "description": "Triggered when a task is deleted"
      },
      {
        "name": "Task Updated",
        "value": "case_task_update",
        "description": "Triggered when a task is updated"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "description": "Events types",
    "options": [
      {
        "name": "*",
        "value": "*",
        "description": "Any time any event is triggered (Wildcard Event)"
      },
      {
        "name": "Alert Created",
        "value": "alert_create",
        "description": "Triggered when an alert is created"
      },
      {
        "name": "Alert Deleted",
        "value": "alert_delete",
        "description": "Triggered when an alert is deleted"
      },
      {
        "name": "Alert Updated",
        "value": "alert_update",
        "description": "Triggered when an alert is updated"
      },
      {
        "name": "Case Created",
        "value": "case_create",
        "description": "Triggered when a case is created"
      },
      {
        "name": "Case Deleted",
        "value": "case_delete",
        "description": "Triggered when a case is deleted"
      },
      {
        "name": "Case Updated",
        "value": "case_update",
        "description": "Triggered when a case is updated"
      },
      {
        "name": "Log Created",
        "value": "case_task_log_create",
        "description": "Triggered when a task log is created"
      },
      {
        "name": "Log Deleted",
        "value": "case_task_log_delete",
        "description": "Triggered when a task log is deleted"
      },
      {
        "name": "Log Updated",
        "value": "case_task_log_update",
        "description": "Triggered when a task log is updated"
      },
      {
        "name": "Observable Created",
        "value": "case_artifact_create",
        "description": "Triggered when an observable is created"
      },
      {
        "name": "Observable Deleted",
        "value": "case_artifact_delete",
        "description": "Triggered when an observable is deleted"
      },
      {
        "name": "Observable Updated",
        "value": "case_artifact_update",
        "description": "Triggered when an observable is updated"
      },
      {
        "name": "Task Created",
        "value": "case_task_create",
        "description": "Triggered when a task is created"
      },
      {
        "name": "Task Updated",
        "value": "case_task_update",
        "description": "Triggered when a task is updated"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383155);
