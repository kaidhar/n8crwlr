-- Node Data Import for Cloudflare D1 (Part 57/525)
-- Generated: 2025-10-03T05:06:09.217Z
-- Nodes 57-57 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.clickUpTrigger', 'n8n-nodes-base', 'ClickUp Trigger', 'Handle ClickUp events via webhooks (Beta)', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "accessToken",
    "options": [
      {
        "name": "Access Token",
        "value": "accessToken"
      },
      {
        "name": "OAuth2",
        "value": "oAuth2"
      }
    ]
  },
  {
    "displayName": "Team Name or ID",
    "name": "team",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "getTeams"
    }
  },
  {
    "displayName": "Events",
    "name": "events",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "*",
        "value": "*"
      },
      {
        "name": "folder.created",
        "value": "folderCreated"
      },
      {
        "name": "folder.deleted",
        "value": "folderDeleted"
      },
      {
        "name": "folder.updated",
        "value": "folderUpdated"
      },
      {
        "name": "goal.created",
        "value": "goalCreated"
      },
      {
        "name": "goal.deleted",
        "value": "goalDeleted"
      },
      {
        "name": "goal.updated",
        "value": "goalUpdated"
      },
      {
        "name": "keyResult.created",
        "value": "keyResultCreated"
      },
      {
        "name": "keyResult.deleted",
        "value": "keyResultDelete"
      },
      {
        "name": "keyResult.updated",
        "value": "keyResultUpdated"
      },
      {
        "name": "list.created",
        "value": "listCreated"
      },
      {
        "name": "list.deleted",
        "value": "listDeleted"
      },
      {
        "name": "list.updated",
        "value": "listUpdated"
      },
      {
        "name": "space.created",
        "value": "spaceCreated"
      },
      {
        "name": "space.deleted",
        "value": "spaceDeleted"
      },
      {
        "name": "space.updated",
        "value": "spaceUpdated"
      },
      {
        "name": "task.assignee.updated",
        "value": "taskAssigneeUpdated"
      },
      {
        "name": "task.comment.posted",
        "value": "taskCommentPosted"
      },
      {
        "name": "task.comment.updated",
        "value": "taskCommentUpdated"
      },
      {
        "name": "task.created",
        "value": "taskCreated"
      },
      {
        "name": "task.deleted",
        "value": "taskDeleted"
      },
      {
        "name": "task.dueDate.updated",
        "value": "taskDueDateUpdated"
      },
      {
        "name": "task.moved",
        "value": "taskMoved"
      },
      {
        "name": "task.status.updated",
        "value": "taskStatusUpdated"
      },
      {
        "name": "task.tag.updated",
        "value": "taskTagUpdated"
      },
      {
        "name": "task.timeEstimate.updated",
        "value": "taskTimeEstimateUpdated"
      },
      {
        "name": "task.timeTracked.updated",
        "value": "taskTimeTrackedUpdated"
      },
      {
        "name": "task.updated",
        "value": "taskUpdated"
      }
    ],
    "required": true
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Folder ID",
        "name": "folderId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "List ID",
        "name": "listId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Space ID",
        "name": "spaceId",
        "type": "string",
        "default": ""
      },
      {
        "displayName": "Task ID",
        "name": "taskId",
        "type": "string",
        "default": ""
      }
    ]
  }
]', '[]', '[
  {
    "name": "clickUpApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "accessToken"
        ]
      }
    }
  },
  {
    "name": "clickUpOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383149);
