-- Node Data Import for Cloudflare D1 (Part 80/525)
-- Generated: 2025-10-03T05:06:09.337Z
-- Nodes 80-80 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.dateTime', 'n8n-nodes-base', 'Date & Time', 'Allows you to manipulate date and time values', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getCurrentDate",
    "options": [
      {
        "name": "Add to a Date",
        "value": "addToDate"
      },
      {
        "name": "Extract Part of a Date",
        "value": "extractDate"
      },
      {
        "name": "Format a Date",
        "value": "formatDate"
      },
      {
        "name": "Get Current Date",
        "value": "getCurrentDate"
      },
      {
        "name": "Get Time Between Dates",
        "value": "getTimeBetweenDates"
      },
      {
        "name": "Round a Date",
        "value": "roundDate"
      },
      {
        "name": "Subtract From a Date",
        "value": "subtractFromDate"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "You can also refer to the current date in n8n expressions by using <code>{{$now}}</code> or <code>{{$today}}</code>. <a target=\"_blank\" href=\"https://docs.n8n.io/code/cookbook/luxon/\">More info</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "getCurrentDate"
        ]
      }
    }
  },
  {
    "displayName": "Include Current Time",
    "name": "includeTime",
    "type": "boolean",
    "default": true,
    "description": "When deactivated, the time will be set to midnight",
    "displayOptions": {
      "show": {
        "operation": [
          "getCurrentDate"
        ]
      }
    }
  },
  {
    "displayName": "Output Field Name",
    "name": "outputFieldName",
    "type": "string",
    "default": "currentDate",
    "description": "Name of the field to put the output in",
    "displayOptions": {
      "show": {
        "operation": [
          "getCurrentDate"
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
        "displayName": "Include Input Fields",
        "name": "includeInputFields",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all fields of the input item in the output item"
      },
      {
        "displayName": "Timezone",
        "name": "timezone",
        "type": "string",
        "placeholder": "America/New_York",
        "default": "",
        "description": "The timezone to use. If not set, the timezone of the n8n instance will be used. Use ‘GMT’ for +00:00 timezone."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getCurrentDate"
        ]
      }
    }
  },
  {
    "displayName": "You can also do this using an expression, e.g. <code>{{your_date.plus(5, ''minutes'')}}</code>. <a target=''_blank'' href=''https://docs.n8n.io/code/cookbook/luxon/''>More info</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "addToDate"
        ]
      }
    }
  },
  {
    "displayName": "Date to Add To",
    "name": "magnitude",
    "type": "string",
    "default": "",
    "description": "The date that you want to change",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "addToDate"
        ]
      }
    }
  },
  {
    "displayName": "Time Unit to Add",
    "name": "timeUnit",
    "type": "options",
    "default": "days",
    "description": "Time unit for Duration parameter below",
    "options": [
      {
        "name": "Years",
        "value": "years"
      },
      {
        "name": "Quarters",
        "value": "quarters"
      },
      {
        "name": "Months",
        "value": "months"
      },
      {
        "name": "Weeks",
        "value": "weeks"
      },
      {
        "name": "Days",
        "value": "days"
      },
      {
        "name": "Hours",
        "value": "hours"
      },
      {
        "name": "Minutes",
        "value": "minutes"
      },
      {
        "name": "Seconds",
        "value": "seconds"
      },
      {
        "name": "Milliseconds",
        "value": "milliseconds"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "addToDate"
        ]
      }
    }
  },
  {
    "displayName": "Duration",
    "name": "duration",
    "type": "number",
    "default": 0,
    "description": "The number of time units to add to the date",
    "displayOptions": {
      "show": {
        "operation": [
          "addToDate"
        ]
      }
    }
  },
  {
    "displayName": "Output Field Name",
    "name": "outputFieldName",
    "type": "string",
    "default": "newDate",
    "description": "Name of the field to put the output in",
    "displayOptions": {
      "show": {
        "operation": [
          "addToDate"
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
        "displayName": "Include Input Fields",
        "name": "includeInputFields",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all fields of the input item in the output item"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "addToDate"
        ]
      }
    }
  },
  {
    "displayName": "You can also do this using an expression, e.g. <code>{{your_date.minus(5, ''minutes'')}}</code>. <a target=''_blank'' href=''https://docs.n8n.io/code/cookbook/luxon/''>More info</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "subtractFromDate"
        ]
      }
    }
  },
  {
    "displayName": "Date to Subtract From",
    "name": "magnitude",
    "type": "string",
    "default": "",
    "description": "The date that you want to change",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "subtractFromDate"
        ]
      }
    }
  },
  {
    "displayName": "Time Unit to Subtract",
    "name": "timeUnit",
    "type": "options",
    "default": "days",
    "description": "Time unit for Duration parameter below",
    "options": [
      {
        "name": "Years",
        "value": "years"
      },
      {
        "name": "Quarters",
        "value": "quarters"
      },
      {
        "name": "Months",
        "value": "months"
      },
      {
        "name": "Weeks",
        "value": "weeks"
      },
      {
        "name": "Days",
        "value": "days"
      },
      {
        "name": "Hours",
        "value": "hours"
      },
      {
        "name": "Minutes",
        "value": "minutes"
      },
      {
        "name": "Seconds",
        "value": "seconds"
      },
      {
        "name": "Milliseconds",
        "value": "milliseconds"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "subtractFromDate"
        ]
      }
    }
  },
  {
    "displayName": "Duration",
    "name": "duration",
    "type": "number",
    "default": 0,
    "description": "The number of time units to subtract from the date",
    "displayOptions": {
      "show": {
        "operation": [
          "subtractFromDate"
        ]
      }
    }
  },
  {
    "displayName": "Output Field Name",
    "name": "outputFieldName",
    "type": "string",
    "default": "newDate",
    "description": "Name of the field to put the output in",
    "displayOptions": {
      "show": {
        "operation": [
          "subtractFromDate"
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
        "displayName": "Include Input Fields",
        "name": "includeInputFields",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all fields of the input item in the output item"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "subtractFromDate"
        ]
      }
    }
  },
  {
    "displayName": "You can also do this using an expression, e.g. <code>{{your_date.format(''yyyy-MM-dd'')}}</code>. <a target=''_blank'' href=''https://docs.n8n.io/code/cookbook/luxon/''>More info</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "formatDate"
        ]
      }
    }
  },
  {
    "displayName": "Date",
    "name": "date",
    "type": "string",
    "default": "",
    "description": "The date that you want to format",
    "displayOptions": {
      "show": {
        "operation": [
          "formatDate"
        ]
      }
    }
  },
  {
    "displayName": "Format",
    "name": "format",
    "type": "options",
    "default": "MM/dd/yyyy",
    "description": "The format to convert the date to",
    "options": [
      {
        "name": "Custom Format",
        "value": "custom"
      },
      {
        "name": "MM/DD/YYYY",
        "value": "MM/dd/yyyy",
        "description": "Example: 09/04/1986"
      },
      {
        "name": "YYYY/MM/DD",
        "value": "yyyy/MM/dd",
        "description": "Example: 1986/04/09"
      },
      {
        "name": "MMMM DD YYYY",
        "value": "MMMM dd yyyy",
        "description": "Example: April 09 1986"
      },
      {
        "name": "MM-DD-YYYY",
        "value": "MM-dd-yyyy",
        "description": "Example: 09-04-1986"
      },
      {
        "name": "YYYY-MM-DD",
        "value": "yyyy-MM-dd",
        "description": "Example: 1986-04-09"
      },
      {
        "name": "Unix Timestamp",
        "value": "X",
        "description": "Example: 1672531200"
      },
      {
        "name": "Unix Ms Timestamp",
        "value": "x",
        "description": "Example: 1674691200000"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "formatDate"
        ]
      }
    }
  },
  {
    "displayName": "Custom Format",
    "name": "customFormat",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "format": [
          "custom"
        ],
        "operation": [
          "formatDate"
        ]
      }
    }
  },
  {
    "displayName": "Output Field Name",
    "name": "outputFieldName",
    "type": "string",
    "default": "formattedDate",
    "description": "Name of the field to put the output in",
    "displayOptions": {
      "show": {
        "operation": [
          "formatDate"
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
        "displayName": "Include Input Fields",
        "name": "includeInputFields",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all fields of the input item in the output item"
      },
      {
        "displayName": "From Date Format",
        "name": "fromFormat",
        "type": "string",
        "default": "e.g yyyyMMdd",
        "hint": "Tokens are case sensitive",
        "description": "Format in which the input ''Date'' is, it''s helpful when the format is not recognized automatically. Use those <a href=\"https://moment.github.io/luxon/#/formatting?id=table-of-tokens&id=table-of-tokens\" target=\"_blank\">tokens</a> to define the format."
      },
      {
        "displayName": "Use Workflow Timezone",
        "name": "timezone",
        "type": "boolean",
        "default": false,
        "description": "Whether to use the timezone of the input or the workflow''s timezone"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "formatDate"
        ]
      }
    }
  },
  {
    "displayName": "You can also do this using an expression, e.g. <code>{{ your_date.beginningOf(''month'') }}</code> or <code>{{ your_date.endOfMonth() }}</code>. <a target=''_blank'' href=''https://docs.n8n.io/code/cookbook/luxon/''>More info</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "roundDate"
        ]
      }
    }
  },
  {
    "displayName": "Date",
    "name": "date",
    "type": "string",
    "default": "",
    "description": "The date that you want to round",
    "displayOptions": {
      "show": {
        "operation": [
          "roundDate"
        ]
      }
    }
  },
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "roundDown",
    "options": [
      {
        "name": "Round Down",
        "value": "roundDown"
      },
      {
        "name": "Round Up",
        "value": "roundUp"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "roundDate"
        ]
      }
    }
  },
  {
    "displayName": "To Nearest",
    "name": "toNearest",
    "type": "options",
    "default": "month",
    "options": [
      {
        "name": "Year",
        "value": "year"
      },
      {
        "name": "Month",
        "value": "month"
      },
      {
        "name": "Week",
        "value": "week"
      },
      {
        "name": "Day",
        "value": "day"
      },
      {
        "name": "Hour",
        "value": "hour"
      },
      {
        "name": "Minute",
        "value": "minute"
      },
      {
        "name": "Second",
        "value": "second"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "roundDate"
        ],
        "mode": [
          "roundDown"
        ]
      }
    }
  },
  {
    "displayName": "To",
    "name": "to",
    "type": "options",
    "default": "month",
    "options": [
      {
        "name": "End of Month",
        "value": "month"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "roundDate"
        ],
        "mode": [
          "roundUp"
        ]
      }
    }
  },
  {
    "displayName": "Output Field Name",
    "name": "outputFieldName",
    "type": "string",
    "default": "roundedDate",
    "description": "Name of the field to put the output in",
    "displayOptions": {
      "show": {
        "operation": [
          "roundDate"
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
        "displayName": "Include Input Fields",
        "name": "includeInputFields",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all fields of the input item in the output item"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "roundDate"
        ]
      }
    }
  },
  {
    "displayName": "Start Date",
    "name": "startDate",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "getTimeBetweenDates"
        ]
      }
    }
  },
  {
    "displayName": "End Date",
    "name": "endDate",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "getTimeBetweenDates"
        ]
      }
    }
  },
  {
    "displayName": "Units",
    "name": "units",
    "type": "multiOptions",
    "default": [
      "day"
    ],
    "options": [
      {
        "name": "Year",
        "value": "year"
      },
      {
        "name": "Month",
        "value": "month"
      },
      {
        "name": "Week",
        "value": "week"
      },
      {
        "name": "Day",
        "value": "day"
      },
      {
        "name": "Hour",
        "value": "hour"
      },
      {
        "name": "Minute",
        "value": "minute"
      },
      {
        "name": "Second",
        "value": "second"
      },
      {
        "name": "Millisecond",
        "value": "millisecond"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getTimeBetweenDates"
        ]
      }
    }
  },
  {
    "displayName": "Output Field Name",
    "name": "outputFieldName",
    "type": "string",
    "default": "timeDifference",
    "description": "Name of the field to put the output in",
    "displayOptions": {
      "show": {
        "operation": [
          "getTimeBetweenDates"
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
        "displayName": "Include Input Fields",
        "name": "includeInputFields",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all fields of the input item in the output item"
      },
      {
        "displayName": "Output as ISO String",
        "name": "isoString",
        "type": "boolean",
        "default": false,
        "description": "Whether to output the date as ISO string or not"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getTimeBetweenDates"
        ]
      }
    }
  },
  {
    "displayName": "You can also do this using an expression, e.g. <code>{{ your_date.extract(\"month\") }}}</code>. <a target=\"_blank\" href=\"https://docs.n8n.io/code/cookbook/luxon/\">More info</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "extractDate"
        ]
      }
    }
  },
  {
    "displayName": "Date",
    "name": "date",
    "type": "string",
    "default": "",
    "description": "The date that you want to round",
    "displayOptions": {
      "show": {
        "operation": [
          "extractDate"
        ]
      }
    }
  },
  {
    "displayName": "Part",
    "name": "part",
    "type": "options",
    "default": "month",
    "options": [
      {
        "name": "Year",
        "value": "year"
      },
      {
        "name": "Month",
        "value": "month"
      },
      {
        "name": "Week",
        "value": "week"
      },
      {
        "name": "Day",
        "value": "day"
      },
      {
        "name": "Hour",
        "value": "hour"
      },
      {
        "name": "Minute",
        "value": "minute"
      },
      {
        "name": "Second",
        "value": "second"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "extractDate"
        ]
      }
    }
  },
  {
    "displayName": "Output Field Name",
    "name": "outputFieldName",
    "type": "string",
    "default": "datePart",
    "description": "Name of the field to put the output in",
    "displayOptions": {
      "show": {
        "operation": [
          "extractDate"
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
        "displayName": "Include Input Fields",
        "name": "includeInputFields",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all fields of the input item in the output item"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "extractDate"
        ]
      }
    }
  }
]', '[
  {
    "operation": "addToDate",
    "name": "Add to a Date"
  },
  {
    "operation": "extractDate",
    "name": "Extract Part of a Date"
  },
  {
    "operation": "formatDate",
    "name": "Format a Date"
  },
  {
    "operation": "getCurrentDate",
    "name": "Get Current Date"
  },
  {
    "operation": "getTimeBetweenDates",
    "name": "Get Time Between Dates"
  },
  {
    "operation": "roundDate",
    "name": "Round a Date"
  },
  {
    "operation": "subtractFromDate",
    "name": "Subtract From a Date"
  }
]', '[]', '[
  "main"
]', NULL, 1759383150);
