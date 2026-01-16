-- Node Data Import for Cloudflare D1 (Part 226/525)
-- Generated: 2025-10-03T05:06:10.259Z
-- Nodes 226-226 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.marketstack', 'n8n-nodes-base', 'Marketstack', 'Consume Marketstack API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "endOfDayData",
    "options": [
      {
        "name": "End-of-Day Data",
        "value": "endOfDayData",
        "description": "Stock market closing data"
      },
      {
        "name": "Exchange",
        "value": "exchange",
        "description": "Stock market exchange"
      },
      {
        "name": "Ticker",
        "value": "ticker",
        "description": "Stock market symbol"
      }
    ],
    "required": true,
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
        "action": "Get many EoD data"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "endOfDayData"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Ticker",
    "name": "symbols",
    "type": "string",
    "default": "",
    "description": "One or multiple comma-separated stock symbols (tickers) to retrieve, e.g. <code>AAPL</code> or <code>AAPL,MSFT</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "endOfDayData"
        ],
        "operation": [
          "getAll"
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
          "endOfDayData"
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
          "endOfDayData"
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
      "minValue": 1
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Exchange",
        "name": "exchange",
        "type": "string",
        "default": "",
        "description": "Stock exchange to filter results by, specified by <a href=\"https://en.wikipedia.org/wiki/Market_Identifier_Code\">Market Identifier Code</a>, e.g. <code>XNAS</code>"
      },
      {
        "displayName": "Latest",
        "name": "latest",
        "type": "boolean",
        "default": false,
        "description": "Whether to fetch the most recent stock market data"
      },
      {
        "displayName": "Sort Order",
        "name": "sort",
        "description": "Order to sort results in",
        "type": "options",
        "options": [
          {
            "name": "Ascending",
            "value": "ASC"
          },
          {
            "name": "Descending",
            "value": "DESC"
          }
        ],
        "default": "DESC"
      },
      {
        "displayName": "Specific Date",
        "name": "specificDate",
        "type": "dateTime",
        "default": "",
        "description": "Date in YYYY-MM-DD format, e.g. <code>2020-01-01</code>, or in ISO-8601 date format, e.g. <code>2020-05-21T00:00:00+0000</code>"
      },
      {
        "displayName": "Timeframe Start Date",
        "name": "dateFrom",
        "type": "dateTime",
        "default": "",
        "description": "Timeframe start date in YYYY-MM-DD format, e.g. <code>2020-01-01</code>, or in ISO-8601 date format, e.g. <code>2020-05-21T00:00:00+0000</code>"
      },
      {
        "displayName": "Timeframe End Date",
        "name": "dateTo",
        "type": "dateTime",
        "default": "",
        "description": "Timeframe end date in YYYY-MM-DD format, e.g. <code>2020-01-01</code>, or in ISO-8601 date format, e.g. <code>2020-05-21T00:00:00+0000</code>"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "endOfDayData"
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
        "action": "Get an exchange"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "exchange"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Exchange",
    "name": "exchange",
    "type": "string",
    "default": "",
    "description": "Stock exchange to retrieve, specified by <a href=\"https://en.wikipedia.org/wiki/Market_Identifier_Code\">Market Identifier Code</a>, e.g. <code>XNAS</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "exchange"
        ],
        "operation": [
          "get"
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
        "action": "Get a ticker"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "ticker"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Ticker",
    "name": "symbol",
    "type": "string",
    "default": "",
    "description": "Stock symbol (ticker) to retrieve, e.g. <code>AAPL</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "ticker"
        ],
        "operation": [
          "get"
        ]
      }
    }
  }
]', '[
  {
    "operation": "getAll",
    "name": "Get Many"
  }
]', '[
  {
    "name": "marketstackApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
