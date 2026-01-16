-- Node Data Import for Cloudflare D1 (Part 239/525)
-- Generated: 2025-10-03T05:06:10.334Z
-- Nodes 239-239 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.microsoftGraphSecurity', 'n8n-nodes-base', 'Microsoft Graph Security', 'Consume the Microsoft Graph Security API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "secureScore",
    "options": [
      {
        "name": "Secure Score",
        "value": "secureScore"
      },
      {
        "name": "Secure Score Control Profile",
        "value": "secureScoreControlProfile"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "action": "Get a secure score"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many secure scores"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "secureScore"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Secure Score ID",
    "name": "secureScoreId",
    "type": "string",
    "default": "",
    "description": "ID of the secure score to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "secureScore"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "resource": [
          "secureScore"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "secureScore"
        ],
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 1000
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Filter Query Parameter",
        "name": "filter",
        "description": "<a href=\"https://docs.microsoft.com/en-us/graph/query-parameters#filter-parameter\">Query parameter</a> to filter results by",
        "type": "string",
        "default": "",
        "placeholder": "currentScore eq 13"
      },
      {
        "displayName": "Include Control Scores",
        "name": "includeControlScores",
        "type": "boolean",
        "default": false
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "secureScore"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "action": "Get a secure score control profile"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many secure score control profiles"
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a secure score control profile"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Secure Score Control Profile ID",
    "name": "secureScoreControlProfileId",
    "type": "string",
    "default": "",
    "description": "ID of the secure score control profile to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 1000
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Filter Query Parameter",
        "name": "filter",
        "description": "<a href=\"https://docs.microsoft.com/en-us/graph/query-parameters#filter-parameter\">Query parameter</a> to filter results by",
        "type": "string",
        "default": "",
        "placeholder": "startsWith(id, ''AATP'')"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Secure Score Control Profile ID",
    "name": "secureScoreControlProfileId",
    "type": "string",
    "default": "",
    "description": "ID of the secure score control profile to update",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Provider",
    "name": "provider",
    "type": "string",
    "default": "",
    "description": "Name of the provider of the security product or service",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Vendor",
    "name": "vendor",
    "type": "string",
    "default": "",
    "description": "Name of the vendor of the security product or service",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "State",
        "name": "state",
        "type": "options",
        "default": "Default",
        "description": "Analyst driven setting on the control",
        "options": [
          {
            "name": "Default",
            "value": "Default"
          },
          {
            "name": "Ignored",
            "value": "Ignored"
          },
          {
            "name": "Third Party",
            "value": "ThirdParty"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "secureScoreControlProfile"
        ],
        "operation": [
          "update"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get"
  },
  {
    "operation": "getAll",
    "name": "Get Many"
  }
]', '[
  {
    "name": "microsoftGraphSecurityOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
