-- Node Data Import for Cloudflare D1 (Part 206/525)
-- Generated: 2025-10-03T05:06:10.141Z
-- Nodes 206-206 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.lemlistTrigger', 'n8n-nodes-base', 'Lemlist Trigger', 'Handle Lemlist events via webhooks', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "*",
        "value": "*"
      },
      {
        "name": "Contacted",
        "value": "contacted"
      },
      {
        "name": "Hooked",
        "value": "hooked"
      },
      {
        "name": "Attracted",
        "value": "attracted"
      },
      {
        "name": "Warmed",
        "value": "warmed"
      },
      {
        "name": "Interested",
        "value": "interested"
      },
      {
        "name": "Skipped",
        "value": "skipped"
      },
      {
        "name": "Not Interested",
        "value": "notInterested"
      },
      {
        "name": "Emails Sent",
        "value": "emailsSent"
      },
      {
        "name": "Emails Opened",
        "value": "emailsOpened"
      },
      {
        "name": "Emails Clicked",
        "value": "emailsClicked"
      },
      {
        "name": "Emails Replied",
        "value": "emailsReplied"
      },
      {
        "name": "Emails Bounced",
        "value": "emailsBounced"
      },
      {
        "name": "Emails Send Failed",
        "value": "emailsSendFailed"
      },
      {
        "name": "Emails Failed",
        "value": "emailsFailed"
      },
      {
        "name": "Emails Unsubscribed",
        "value": "emailsUnsubscribed"
      },
      {
        "name": "Emails Interested",
        "value": "emailsInterested"
      },
      {
        "name": "Emails Not Interested",
        "value": "emailsNotInterested"
      },
      {
        "name": "Opportunities Done",
        "value": "opportunitiesDone"
      },
      {
        "name": "Aircall Created",
        "value": "aircallCreated"
      },
      {
        "name": "Aircall Ended",
        "value": "aircallEnded"
      },
      {
        "name": "Aircall Done",
        "value": "aircallDone"
      },
      {
        "name": "Aircall Interested",
        "value": "aircallInterested"
      },
      {
        "name": "Aircall Not Interested",
        "value": "aircallNotInterested"
      },
      {
        "name": "Api Done",
        "value": "apiDone"
      },
      {
        "name": "Api Interested",
        "value": "apiInterested"
      },
      {
        "name": "Api Not Interested",
        "value": "apiNotInterested"
      },
      {
        "name": "Api Failed",
        "value": "apiFailed"
      },
      {
        "name": "LinkedIn Visit Done",
        "value": "linkedinVisitDone"
      },
      {
        "name": "LinkedIn Visit Failed",
        "value": "linkedinVisitFailed"
      },
      {
        "name": "LinkedIn Invite Done",
        "value": "linkedinInviteDone"
      },
      {
        "name": "LinkedIn Invite Failed",
        "value": "linkedinInviteFailed"
      },
      {
        "name": "LinkedIn Invite Accepted",
        "value": "linkedinInviteAccepted"
      },
      {
        "name": "LinkedIn Replied",
        "value": "linkedinReplied"
      },
      {
        "name": "LinkedIn Sent",
        "value": "linkedinSent"
      },
      {
        "name": "LinkedIn Voice Note Done",
        "value": "linkedinVoiceNoteDone"
      },
      {
        "name": "LinkedIn Voice Note Failed",
        "value": "linkedinVoiceNoteFailed"
      },
      {
        "name": "LinkedIn Interested",
        "value": "linkedinInterested"
      },
      {
        "name": "LinkedIn Not Interested",
        "value": "linkedinNotInterested"
      },
      {
        "name": "LinkedIn Send Failed",
        "value": "linkedinSendFailed"
      },
      {
        "name": "Manual Interested",
        "value": "manualInterested"
      },
      {
        "name": "Manual Not Interested",
        "value": "manualNotInterested"
      },
      {
        "name": "Paused",
        "value": "paused"
      },
      {
        "name": "Resumed",
        "value": "resumed"
      },
      {
        "name": "Custom Domain Errors",
        "value": "customDomainErrors"
      },
      {
        "name": "Connection Issue",
        "value": "connectionIssue"
      },
      {
        "name": "Send Limit Reached",
        "value": "sendLimitReached"
      },
      {
        "name": "Lemwarm Paused",
        "value": "lemwarmPaused"
      }
    ],
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Campaign Name or ID",
        "name": "campaignId",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getCampaigns"
        },
        "default": "",
        "description": "We''ll call this hook only for this campaignId. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Is First",
        "name": "isFirst",
        "type": "boolean",
        "default": false,
        "description": "Whether to call this hook only the first time this activity happened"
      }
    ]
  }
]', '[]', '[
  {
    "name": "lemlistApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
