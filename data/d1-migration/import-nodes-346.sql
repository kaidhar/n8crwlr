-- Node Data Import for Cloudflare D1 (Part 346/525)
-- Generated: 2025-10-03T05:06:11.090Z
-- Nodes 346-346 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.slackTrigger', 'n8n-nodes-base', 'Slack Trigger', 'Handle Slack events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "hidden",
    "default": "accessToken"
  },
  {
    "displayName": "Set up a webhook in your Slack app to enable this node. <a href=\"https://docs.n8n.io/integrations/builtin/trigger-nodes/n8n-nodes-base.slacktrigger/#configure-a-webhook-in-slack\" target=\"_blank\">More info</a>. We also recommend setting up a <a href=\"https://docs.n8n.io/integrations/builtin/trigger-nodes/n8n-nodes-base.slacktrigger/#verify-the-webhook\" target=\"_blank\">signing secret</a> to ensure the authenticity of requests.",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "Trigger On",
    "name": "trigger",
    "type": "multiOptions",
    "default": [],
    "options": [
      {
        "name": "Any Event",
        "value": "any_event",
        "description": "Triggers on any event"
      },
      {
        "name": "Bot / App Mention",
        "value": "app_mention",
        "description": "When your bot or app is mentioned in a channel the app is added to"
      },
      {
        "name": "File Made Public",
        "value": "file_public",
        "description": "When a file is made public"
      },
      {
        "name": "File Shared",
        "value": "file_share",
        "description": "When a file is shared in a channel the app is added to"
      },
      {
        "name": "New Message Posted to Channel",
        "value": "message",
        "description": "When a message is posted to a channel the app is added to"
      },
      {
        "name": "New Public Channel Created",
        "value": "channel_created",
        "description": "When a new public channel is created"
      },
      {
        "name": "New User",
        "value": "team_join",
        "description": "When a new user is added to Slack"
      },
      {
        "name": "Reaction Added",
        "value": "reaction_added",
        "description": "When a reaction is added to a message the app is added to"
      }
    ]
  },
  {
    "displayName": "Watch Whole Workspace",
    "name": "watchWorkspace",
    "type": "boolean",
    "default": false,
    "description": "Whether to watch for the event in the whole workspace, rather than a specific channel",
    "displayOptions": {
      "show": {
        "trigger": [
          "any_event",
          "message",
          "reaction_added",
          "file_share",
          "app_mention"
        ]
      }
    }
  },
  {
    "displayName": "This will use one execution for every event in any channel your bot is in, use with caution",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "trigger": [
          "any_event",
          "message",
          "reaction_added",
          "file_share",
          "app_mention"
        ],
        "watchWorkspace": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Channel to Watch",
    "name": "channelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Slack channel to listen to events from. Applies to events: Bot/App mention, File Shared, New Message Posted on Channel, Reaction Added.",
    "required": true,
    "displayOptions": {
      "show": {
        "watchWorkspace": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Download Files",
    "name": "downloadFiles",
    "type": "boolean",
    "default": false,
    "description": "Whether to download the files and add it to the output",
    "displayOptions": {
      "show": {
        "trigger": [
          "any_event",
          "file_share"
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
        "displayName": "Resolve IDs",
        "name": "resolveIds",
        "type": "boolean",
        "default": false,
        "description": "Whether to resolve the IDs to their respective names and return them"
      },
      {
        "displayName": "Usernames or IDs to Ignore",
        "name": "userIds",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getUsers"
        },
        "default": [],
        "description": "A comma-separated string of encoded user IDs. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ]
  }
]', '[]', '[
  {
    "name": "slackApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
