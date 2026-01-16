-- Node Data Import for Cloudflare D1 (Part 247/525)
-- Generated: 2025-10-03T05:06:10.388Z
-- Nodes 247-247 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.microsoftTeamsTrigger', 'n8n-nodes-base', 'Microsoft Teams Trigger', 'Triggers workflows in n8n based on events from Microsoft Teams, such as new messages or team updates, using specified configurations.', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Trigger On",
    "name": "event",
    "type": "options",
    "default": "newChannelMessage",
    "description": "Select the event to trigger the workflow",
    "options": [
      {
        "name": "New Channel",
        "value": "newChannel",
        "description": "A new channel is created"
      },
      {
        "name": "New Channel Message",
        "value": "newChannelMessage",
        "description": "A message is posted to a channel"
      },
      {
        "name": "New Chat",
        "value": "newChat",
        "description": "A new chat is created"
      },
      {
        "name": "New Chat Message",
        "value": "newChatMessage",
        "description": "A message is posted to a chat"
      },
      {
        "name": "New Team Member",
        "value": "newTeamMember",
        "description": "A new member is added to a team"
      }
    ]
  },
  {
    "displayName": "Watch All Teams",
    "name": "watchAllTeams",
    "type": "boolean",
    "default": false,
    "description": "Whether to watch for the event in all the available teams",
    "displayOptions": {
      "show": {
        "event": [
          "newChannel",
          "newChannelMessage",
          "newTeamMember"
        ]
      }
    }
  },
  {
    "displayName": "Team",
    "name": "teamId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select a team from the list, enter an ID or a URL",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "newChannel",
          "newChannelMessage",
          "newTeamMember"
        ],
        "watchAllTeams": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Watch All Channels",
    "name": "watchAllChannels",
    "type": "boolean",
    "default": false,
    "description": "Whether to watch for the event in all the available channels",
    "displayOptions": {
      "show": {
        "event": [
          "newChannelMessage"
        ],
        "watchAllTeams": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Channel",
    "name": "channelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select a channel from the list, enter an ID or a URL",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "newChannelMessage"
        ],
        "watchAllTeams": [
          false
        ],
        "watchAllChannels": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Watch All Chats",
    "name": "watchAllChats",
    "type": "boolean",
    "default": false,
    "description": "Whether to watch for the event in all the available chats",
    "displayOptions": {
      "show": {
        "event": [
          "newChatMessage"
        ]
      }
    }
  },
  {
    "displayName": "Chat",
    "name": "chatId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select a chat from the list, enter an ID or a URL",
    "required": true,
    "displayOptions": {
      "show": {
        "event": [
          "newChatMessage"
        ],
        "watchAllChats": [
          false
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "microsoftTeamsOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
