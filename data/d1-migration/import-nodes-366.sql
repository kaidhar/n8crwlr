-- Node Data Import for Cloudflare D1 (Part 366/525)
-- Generated: 2025-10-03T05:06:11.208Z
-- Nodes 366-366 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.surveyMonkeyTrigger', 'n8n-nodes-base', 'SurveyMonkey Trigger', 'Starts the workflow when Survey Monkey events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 1, 0, '1', NULL, '[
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
    "displayName": "Type",
    "name": "objectType",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Collector",
        "value": "collector"
      },
      {
        "name": "Survey",
        "value": "survey"
      }
    ],
    "required": true
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Collector Created",
        "value": "collector_created",
        "description": "A collector is created"
      },
      {
        "name": "Collector Deleted",
        "value": "collector_deleted",
        "description": "A collector is deleted"
      },
      {
        "name": "Collector Updated",
        "value": "collector_updated",
        "description": "A collector is updated"
      },
      {
        "name": "Response Completed",
        "value": "response_completed",
        "description": "A survey response is completed"
      },
      {
        "name": "Response Created",
        "value": "response_created",
        "description": "A respondent begins a survey"
      },
      {
        "name": "Response Deleted",
        "value": "response_deleted",
        "description": "A response is deleted"
      },
      {
        "name": "Response Disqualified",
        "value": "response_disqualified",
        "description": "A survey response is disqualified"
      },
      {
        "name": "Response Overquota",
        "value": "response_overquota",
        "description": "A response is over a survey’s quota"
      },
      {
        "name": "Response Updated",
        "value": "response_updated",
        "description": "A survey response is updated"
      },
      {
        "name": "Survey Created",
        "value": "survey_created",
        "description": "A survey is created"
      },
      {
        "name": "Survey Deleted",
        "value": "survey_deleted",
        "description": "A survey is deleted"
      },
      {
        "name": "Survey Updated",
        "value": "survey_updated",
        "description": "A survey is updated"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "objectType": [
          "survey"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "options",
    "default": "",
    "options": [
      {
        "name": "Collector Deleted",
        "value": "collector_deleted",
        "description": "A collector is deleted"
      },
      {
        "name": "Collector Updated",
        "value": "collector_updated",
        "description": "A collector is updated"
      },
      {
        "name": "Response Completed",
        "value": "response_completed",
        "description": "A survey response is completed"
      },
      {
        "name": "Response Created",
        "value": "response_created",
        "description": "A respondent begins a survey"
      },
      {
        "name": "Response Deleted",
        "value": "response_deleted",
        "description": "A response is deleted"
      },
      {
        "name": "Response Disqualified",
        "value": "response_disqualified",
        "description": "A survey response is disqualified"
      },
      {
        "name": "Response Overquota",
        "value": "response_overquota",
        "description": "A response is over a survey’s quota"
      },
      {
        "name": "Response Updated",
        "value": "response_updated",
        "description": "A survey response is updated"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "objectType": [
          "collector"
        ]
      }
    }
  },
  {
    "displayName": "Survey Names or IDs",
    "name": "surveyIds",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "objectType": [
          "survey"
        ]
      },
      "hide": {
        "event": [
          "survey_created"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSurveys"
    }
  },
  {
    "displayName": "Survey Name or ID",
    "name": "surveyId",
    "type": "options",
    "default": [],
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "objectType": [
          "collector"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSurveys"
    }
  },
  {
    "displayName": "Collector Names or IDs",
    "name": "collectorIds",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "options": [],
    "required": true,
    "displayOptions": {
      "show": {
        "objectType": [
          "collector"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getCollectors",
      "loadOptionsDependsOn": [
        "surveyId"
      ]
    }
  },
  {
    "displayName": "Resolve Data",
    "name": "resolveData",
    "type": "boolean",
    "default": true,
    "description": "By default the webhook-data only contain the IDs. If this option gets activated, it will resolve the data automatically.",
    "displayOptions": {
      "show": {
        "event": [
          "response_completed"
        ]
      }
    }
  },
  {
    "displayName": "Only Answers",
    "name": "onlyAnswers",
    "type": "boolean",
    "default": true,
    "description": "Whether to return only the answers of the form and not any of the other data",
    "displayOptions": {
      "show": {
        "resolveData": [
          true
        ],
        "event": [
          "response_completed"
        ]
      }
    }
  }
]', '[]', '[
  {
    "name": "surveyMonkeyApi",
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
    "name": "surveyMonkeyOAuth2Api",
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
]', NULL, 1759383155);
