-- Node Data Import for Cloudflare D1 (Part 334/525)
-- Generated: 2025-10-03T05:06:10.972Z
-- Nodes 334-334 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.segment', 'n8n-nodes-base', 'Segment', 'Consume Segment API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "identify",
    "options": [
      {
        "name": "Group",
        "value": "group",
        "description": "Group lets you associate an identified user with a group"
      },
      {
        "name": "Identify",
        "value": "identify",
        "description": "Identify lets you tie a user to their actions"
      },
      {
        "name": "Track",
        "value": "track",
        "description": "Track lets you record events"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "add",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Add a user to a group",
        "action": "Add a user to a group"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "add"
        ]
      }
    }
  },
  {
    "displayName": "Group ID",
    "name": "groupId",
    "type": "string",
    "default": "",
    "description": "A Group ID is the unique identifier which you recognize a group by in your own database",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "add"
        ]
      }
    }
  },
  {
    "displayName": "Traits",
    "name": "traits",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "traitsUi",
        "displayName": "Trait",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Context",
    "name": "context",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "contextUi",
        "displayName": "Context",
        "values": [
          {
            "displayName": "Active",
            "name": "active",
            "type": "boolean",
            "default": false,
            "description": "Whether a user is active"
          },
          {
            "displayName": "IP",
            "name": "ip",
            "type": "string",
            "default": "",
            "description": "Current user’s IP address"
          },
          {
            "displayName": "Locale",
            "name": "locate",
            "type": "string",
            "default": "",
            "description": "Locale string for the current user, for example en-US"
          },
          {
            "displayName": "Page",
            "name": "page",
            "type": "string",
            "default": "",
            "description": "Dictionary of information about the current page in the browser, containing hash, path, referrer, search, title and URL"
          },
          {
            "displayName": "Timezone",
            "name": "timezone",
            "type": "string",
            "default": "",
            "description": "Timezones are sent as tzdata strings to add user timezone information which might be stripped from the timestamp, for example America/New_York"
          },
          {
            "displayName": "App",
            "name": "app",
            "placeholder": "Add App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "appUi",
                "displayName": "App",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Build",
                    "name": "build",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Campaign",
            "name": "campaign",
            "placeholder": "Campaign App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "campaignUi",
                "displayName": "Campaign",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Source",
                    "name": "source",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Medium",
                    "name": "medium",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Term",
                    "name": "term",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Content",
                    "name": "content",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Device",
            "name": "device",
            "placeholder": "Add Device",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "deviceUi",
                "displayName": "Device",
                "values": [
                  {
                    "displayName": "ID",
                    "name": "id",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Manufacturer",
                    "name": "manufacturer",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Model",
                    "name": "model",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Type",
                    "name": "type",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Integration",
    "name": "integrations",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "integrationsUi",
        "displayName": "Integration",
        "values": [
          {
            "displayName": "All",
            "name": "all",
            "type": "boolean",
            "default": true
          },
          {
            "displayName": "Salesforce",
            "name": "salesforce",
            "type": "boolean",
            "default": false
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "group"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create an identity",
        "action": "Create an identity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "identify"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "event",
    "options": [
      {
        "name": "Event",
        "value": "event",
        "description": "Record the actions your users perform. Every action triggers an event, which can also have associated properties.",
        "action": "Track an event"
      },
      {
        "name": "Page",
        "value": "page",
        "description": "Record page views on your website, along with optional extra information about the page being viewed",
        "action": "Track a page"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "identify"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Traits",
    "name": "traits",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "traitsUi",
        "displayName": "Trait",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "identify"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Context",
    "name": "context",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "contextUi",
        "displayName": "Context",
        "values": [
          {
            "displayName": "Active",
            "name": "active",
            "type": "boolean",
            "default": false,
            "description": "Whether a user is active"
          },
          {
            "displayName": "IP",
            "name": "ip",
            "type": "string",
            "default": "",
            "description": "Current user’s IP address"
          },
          {
            "displayName": "Locale",
            "name": "locate",
            "type": "string",
            "default": "",
            "description": "Locale string for the current user, for example en-US"
          },
          {
            "displayName": "Page",
            "name": "page",
            "type": "string",
            "default": "",
            "description": "Dictionary of information about the current page in the browser, containing hash, path, referrer, search, title and URL"
          },
          {
            "displayName": "Timezone",
            "name": "timezone",
            "type": "string",
            "default": "",
            "description": "Timezones are sent as tzdata strings to add user timezone information which might be stripped from the timestamp, for example America/New_York"
          },
          {
            "displayName": "App",
            "name": "app",
            "placeholder": "Add App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "appUi",
                "displayName": "App",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Build",
                    "name": "build",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Campaign",
            "name": "campaign",
            "placeholder": "Campaign App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "campaignUi",
                "displayName": "Campaign",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Source",
                    "name": "source",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Medium",
                    "name": "medium",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Term",
                    "name": "term",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Content",
                    "name": "content",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Device",
            "name": "device",
            "placeholder": "Add Device",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "deviceUi",
                "displayName": "Device",
                "values": [
                  {
                    "displayName": "ID",
                    "name": "id",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Manufacturer",
                    "name": "manufacturer",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Model",
                    "name": "model",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Type",
                    "name": "type",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "identify"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Integration",
    "name": "integrations",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "integrationsUi",
        "displayName": "Integration",
        "values": [
          {
            "displayName": "All",
            "name": "all",
            "type": "boolean",
            "default": true
          },
          {
            "displayName": "Salesforce",
            "name": "salesforce",
            "type": "boolean",
            "default": false
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "identify"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "event"
        ]
      }
    }
  },
  {
    "displayName": "Event",
    "name": "event",
    "type": "string",
    "default": "",
    "description": "Name of the action that a user has performed",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "event"
        ]
      }
    }
  },
  {
    "displayName": "Context",
    "name": "context",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "contextUi",
        "displayName": "Context",
        "values": [
          {
            "displayName": "Active",
            "name": "active",
            "type": "boolean",
            "default": false,
            "description": "Whether a user is active"
          },
          {
            "displayName": "IP",
            "name": "ip",
            "type": "string",
            "default": "",
            "description": "Current user’s IP address"
          },
          {
            "displayName": "Locale",
            "name": "locate",
            "type": "string",
            "default": "",
            "description": "Locale string for the current user, for example en-US"
          },
          {
            "displayName": "Page",
            "name": "page",
            "type": "string",
            "default": "",
            "description": "Dictionary of information about the current page in the browser, containing hash, path, referrer, search, title and URL"
          },
          {
            "displayName": "Timezone",
            "name": "timezone",
            "type": "string",
            "default": "",
            "description": "Timezones are sent as tzdata strings to add user timezone information which might be stripped from the timestamp, for example America/New_York"
          },
          {
            "displayName": "App",
            "name": "app",
            "placeholder": "Add App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "appUi",
                "displayName": "App",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Build",
                    "name": "build",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Campaign",
            "name": "campaign",
            "placeholder": "Campaign App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "campaignUi",
                "displayName": "Campaign",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Source",
                    "name": "source",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Medium",
                    "name": "medium",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Term",
                    "name": "term",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Content",
                    "name": "content",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Device",
            "name": "device",
            "placeholder": "Add Device",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "deviceUi",
                "displayName": "Device",
                "values": [
                  {
                    "displayName": "ID",
                    "name": "id",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Manufacturer",
                    "name": "manufacturer",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Model",
                    "name": "model",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Type",
                    "name": "type",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "event"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Integration",
    "name": "integrations",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "integrationsUi",
        "displayName": "Integration",
        "values": [
          {
            "displayName": "All",
            "name": "all",
            "type": "boolean",
            "default": true
          },
          {
            "displayName": "Salesforce",
            "name": "salesforce",
            "type": "boolean",
            "default": false
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "event"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Properties",
    "name": "properties",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "propertiesUi",
        "displayName": "Property",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "event"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "User ID",
    "name": "userId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "Name of the page For example, most sites have a “Signup” page that can be useful to tag, so you can see users as they move through your funnel",
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page"
        ]
      }
    }
  },
  {
    "displayName": "Context",
    "name": "context",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "contextUi",
        "displayName": "Context",
        "values": [
          {
            "displayName": "Active",
            "name": "active",
            "type": "boolean",
            "default": false,
            "description": "Whether a user is active"
          },
          {
            "displayName": "IP",
            "name": "ip",
            "type": "string",
            "default": "",
            "description": "Current user’s IP address"
          },
          {
            "displayName": "Locale",
            "name": "locate",
            "type": "string",
            "default": "",
            "description": "Locale string for the current user, for example en-US"
          },
          {
            "displayName": "Page",
            "name": "page",
            "type": "string",
            "default": "",
            "description": "Dictionary of information about the current page in the browser, containing hash, path, referrer, search, title and URL"
          },
          {
            "displayName": "Timezone",
            "name": "timezone",
            "type": "string",
            "default": "",
            "description": "Timezones are sent as tzdata strings to add user timezone information which might be stripped from the timestamp, for example America/New_York"
          },
          {
            "displayName": "App",
            "name": "app",
            "placeholder": "Add App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "appUi",
                "displayName": "App",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Build",
                    "name": "build",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Campaign",
            "name": "campaign",
            "placeholder": "Campaign App",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "campaignUi",
                "displayName": "Campaign",
                "values": [
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Source",
                    "name": "source",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Medium",
                    "name": "medium",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Term",
                    "name": "term",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Content",
                    "name": "content",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          },
          {
            "displayName": "Device",
            "name": "device",
            "placeholder": "Add Device",
            "type": "fixedCollection",
            "typeOptions": {
              "multipleValues": false
            },
            "default": {},
            "options": [
              {
                "name": "deviceUi",
                "displayName": "Device",
                "values": [
                  {
                    "displayName": "ID",
                    "name": "id",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Manufacturer",
                    "name": "manufacturer",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Model",
                    "name": "model",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Name",
                    "name": "name",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Type",
                    "name": "type",
                    "type": "string",
                    "default": ""
                  },
                  {
                    "displayName": "Version",
                    "name": "version",
                    "type": "string",
                    "default": ""
                  }
                ]
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Integration",
    "name": "integrations",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "integrationsUi",
        "displayName": "Integration",
        "values": [
          {
            "displayName": "All",
            "name": "all",
            "type": "boolean",
            "default": true
          },
          {
            "displayName": "Salesforce",
            "name": "salesforce",
            "type": "boolean",
            "default": false
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": false
    }
  },
  {
    "displayName": "Properties",
    "name": "properties",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "propertiesUi",
        "displayName": "Property",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "track"
        ],
        "operation": [
          "page"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  }
]', '[
  {
    "operation": "add",
    "name": "Add",
    "description": "Add a user to a group"
  }
]', '[
  {
    "name": "segmentApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383154);
