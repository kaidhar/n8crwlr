-- Node Data Import for Cloudflare D1 (Part 136/525)
-- Generated: 2025-10-03T05:06:09.712Z
-- Nodes 136-136 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleAds', 'n8n-nodes-base', 'Google Ads', 'Use the Google Ads API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "campaign",
    "options": [
      {
        "name": "Campaign",
        "value": "campaign"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many campaigns linked to the specified account",
        "routing": {
          "request": {
            "method": "POST",
            "url": "={{\"/v20/customers/\" + $parameter[\"clientCustomerId\"].toString().replace(/-/g, \"\")  + \"/googleAds:search\"}}",
            "body": {
              "query": "={{ \"select campaign.id, campaign.name, campaign_budget.amount_micros, campaign_budget.period,campaign.status,campaign.optimization_score,campaign.advertising_channel_type,campaign.advertising_channel_sub_type,metrics.impressions,metrics.interactions,metrics.interaction_rate,metrics.average_cost,metrics.cost_micros,metrics.conversions,metrics.cost_per_conversion,metrics.conversions_from_interactions_rate,metrics.video_views,metrics.average_cpm,metrics.ctr from campaign where campaign.id > 0 \" + ([\"allTime\", undefined, \"\"].includes($parameter.additionalOptions?.dateRange) ? \"\" : \" and segments.date DURING \" + $parameter.additionalOptions.dateRange) + \" \" + ([\"all\", undefined, \"\"].includes($parameter.additionalOptions?.campaignStatus) ? \"\" : \" and campaign.status = ''\" + $parameter.additionalOptions.campaignStatus + \"''\") + \"\" }}"
            },
            "headers": {
              "login-customer-id": "={{$parameter[\"managerCustomerId\"].toString().replace(/-/g, \"\")}}"
            }
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Get many campaigns"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a specific campaign",
        "routing": {
          "request": {
            "method": "POST",
            "url": "={{\"/v20/customers/\" + $parameter[\"clientCustomerId\"].toString().replace(/-/g, \"\") + \"/googleAds:search\"}}",
            "returnFullResponse": true,
            "body": {
              "query": "={{ \"select campaign.id, campaign.name, campaign_budget.amount_micros, campaign_budget.period,campaign.status,campaign.optimization_score,campaign.advertising_channel_type,campaign.advertising_channel_sub_type,metrics.impressions,metrics.interactions,metrics.interaction_rate,metrics.average_cost,metrics.cost_micros,metrics.conversions,metrics.cost_per_conversion,metrics.conversions_from_interactions_rate,metrics.video_views,metrics.average_cpm,metrics.ctr from campaign where campaign.id = \" + $parameter[\"campaignId\"].toString().replace(/-/g, \"\")}}"
            },
            "headers": {
              "login-customer-id": "={{$parameter[\"managerCustomerId\"].toString().replace(/-/g, \"\")}}"
            }
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Get a campaign"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Divide field names expressed with <i>micros</i> by 1,000,000 to get the actual value",
    "name": "campaigsNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ]
      }
    }
  },
  {
    "displayName": "Manager Customer ID",
    "name": "managerCustomerId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ]
      }
    }
  },
  {
    "displayName": "Client Customer ID",
    "name": "clientCustomerId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ]
      }
    }
  },
  {
    "displayName": "Campaign ID",
    "name": "campaignId",
    "type": "string",
    "default": "",
    "description": "ID of the campaign",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "campaign"
        ]
      }
    }
  },
  {
    "displayName": "Additional Options",
    "name": "additionalOptions",
    "type": "collection",
    "default": {},
    "description": "Additional options for fetching campaigns",
    "options": [
      {
        "displayName": "Date Range",
        "name": "dateRange",
        "description": "Filters statistics by period",
        "type": "options",
        "options": [
          {
            "name": "All Time",
            "value": "allTime",
            "description": "Fetch statistics for all period"
          },
          {
            "name": "Today",
            "value": "TODAY",
            "description": "Today only"
          },
          {
            "name": "Yesterday",
            "value": "YESTERDAY",
            "description": "Yesterday only"
          },
          {
            "name": "Last 7 Days",
            "value": "LAST_7_DAYS",
            "description": "Last 7 days, not including today"
          },
          {
            "name": "Last Business Week",
            "value": "LAST_BUSINESS_WEEK",
            "description": "The 5 day business week, Monday through Friday, of the previous business week"
          },
          {
            "name": "This Month",
            "value": "THIS_MONTH",
            "description": "All days in the current month"
          },
          {
            "name": "Last Month",
            "value": "LAST_MONTH",
            "description": "All days in the previous month"
          },
          {
            "name": "Last 14 Days",
            "value": "LAST_14_DAYS",
            "description": "The last 14 days not including today"
          },
          {
            "name": "Last 30 Days",
            "value": "LAST_30_DAYS",
            "description": "The last 30 days not including today"
          }
        ],
        "default": "allTime"
      },
      {
        "displayName": "Show Campaigns by Status",
        "name": "campaignStatus",
        "description": "Filters campaigns by status",
        "type": "options",
        "options": [
          {
            "name": "All",
            "value": "all",
            "description": "Fetch all campaigns regardless of status"
          },
          {
            "name": "Enabled",
            "value": "ENABLED",
            "description": "Filter only active campaigns"
          },
          {
            "name": "Paused",
            "value": "PAUSED",
            "description": "Filter only paused campaigns"
          },
          {
            "name": "Removed",
            "value": "REMOVED",
            "description": "Filter only removed campaigns"
          }
        ],
        "default": "all"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "campaign"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  }
]', '[
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many campaigns linked to the specified account"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a specific campaign"
  }
]', '[
  {
    "name": "googleAdsOAuth2Api",
    "required": true,
    "testedBy": {
      "request": {
        "method": "GET",
        "url": "/v20/customers:listAccessibleCustomers"
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383151);
