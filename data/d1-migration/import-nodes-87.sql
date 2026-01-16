-- Node Data Import for Cloudflare D1 (Part 87/525)
-- Generated: 2025-10-03T05:06:09.380Z
-- Nodes 87-87 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.disqus', 'n8n-nodes-base', 'Disqus', 'Access data on Disqus', 'input', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "forum",
    "options": [
      {
        "name": "Forum",
        "value": "forum"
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
        "description": "Return forum details",
        "action": "Get a forum"
      },
      {
        "name": "Get All Categories",
        "value": "getCategories",
        "description": "Return a list of categories within a forum",
        "action": "Get all categories in a forum"
      },
      {
        "name": "Get All Threads",
        "value": "getThreads",
        "description": "Return a list of threads within a forum",
        "action": "Get all threads in a forum"
      },
      {
        "name": "Get All Posts",
        "value": "getPosts",
        "description": "Return a list of posts within a forum",
        "action": "Get all posts in a forum"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "forum"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Forum Name",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The short name(aka ID) of the forum to get",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "forum"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Attach",
        "name": "attach",
        "type": "multiOptions",
        "options": [
          {
            "name": "Counters",
            "value": "counters"
          },
          {
            "name": "followsForum",
            "value": "followsForum"
          },
          {
            "name": "forumCanDisableAds",
            "value": "forumCanDisableAds"
          },
          {
            "name": "forumDaysAlive",
            "value": "forumDaysAlive"
          },
          {
            "name": "forumFeatures",
            "value": "forumFeatures"
          },
          {
            "name": "forumForumCategory",
            "value": "forumForumCategory"
          },
          {
            "name": "forumIntegration",
            "value": "forumIntegration"
          },
          {
            "name": "forumNewPolicy",
            "value": "forumNewPolicy"
          },
          {
            "name": "forumPermissions",
            "value": "forumPermissions"
          }
        ],
        "default": []
      },
      {
        "displayName": "Related",
        "name": "related",
        "type": "multiOptions",
        "options": [
          {
            "name": "author",
            "value": "author"
          }
        ],
        "default": [],
        "description": "You may specify relations to include with your response"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "forum"
        ]
      }
    }
  },
  {
    "displayName": "Forum Name",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The short name(aka ID) of the forum to get",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getPosts"
        ],
        "resource": [
          "forum"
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
          "forum"
        ],
        "operation": [
          "getPosts"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "forum"
        ],
        "operation": [
          "getPosts"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Filters",
        "name": "filters",
        "type": "multiOptions",
        "options": [
          {
            "name": "Has_Bad_Word",
            "value": "Has_Bad_Word"
          },
          {
            "name": "Has_Link",
            "value": "Has_Link"
          },
          {
            "name": "Has_Low_Rep_Author",
            "value": "Has_Low_Rep_Author"
          },
          {
            "name": "Has_Media",
            "value": "Has_Media"
          },
          {
            "name": "Is_Anonymous",
            "value": "Is_Anonymous"
          },
          {
            "name": "Is_At_Flag_Limit",
            "value": "Is_At_Flag_Limit"
          },
          {
            "name": "Is_Flagged",
            "value": "Is_Flagged"
          },
          {
            "name": "Is_Toxic",
            "value": "Is_Toxic"
          },
          {
            "name": "Modified_By_Rule",
            "value": "Modified_By_Rule"
          },
          {
            "name": "No_Issue",
            "value": "No_Issue"
          },
          {
            "name": "Shadow_Banned",
            "value": "Shadow_Banned"
          }
        ],
        "default": [],
        "description": "You may specify filters for your response"
      },
      {
        "displayName": "Include",
        "name": "include",
        "type": "multiOptions",
        "options": [
          {
            "name": "Approved",
            "value": "approved"
          }
        ],
        "default": [],
        "description": "You may specify relations to include with your response"
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "options",
        "options": [
          {
            "name": "ASC",
            "value": "asc"
          },
          {
            "name": "DESC",
            "value": "desc"
          }
        ],
        "default": "asc",
        "description": "You may specify order to sort your response"
      },
      {
        "displayName": "Query",
        "name": "query",
        "type": "string",
        "default": "",
        "description": "You may specify query forChoices: asc, desc your response"
      },
      {
        "displayName": "Related",
        "name": "related",
        "type": "multiOptions",
        "options": [
          {
            "name": "Thread",
            "value": "thread"
          }
        ],
        "default": [],
        "description": "You may specify relations to include with your response"
      },
      {
        "displayName": "Since",
        "name": "since",
        "type": "dateTime",
        "default": "",
        "description": "Unix timestamp (or ISO datetime standard)"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getPosts"
        ],
        "resource": [
          "forum"
        ]
      }
    }
  },
  {
    "displayName": "Forum Name",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The short name(aka ID) of the forum to get Categories",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getCategories"
        ],
        "resource": [
          "forum"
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
          "forum"
        ],
        "operation": [
          "getCategories"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "forum"
        ],
        "operation": [
          "getCategories"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Order",
        "name": "order",
        "type": "options",
        "options": [
          {
            "name": "ASC",
            "value": "asc"
          },
          {
            "name": "DESC",
            "value": "desc"
          }
        ],
        "default": "asc",
        "description": "You may specify order to sort your response"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getCategories"
        ],
        "resource": [
          "forum"
        ]
      }
    }
  },
  {
    "displayName": "Forum Name",
    "name": "id",
    "type": "string",
    "default": "",
    "description": "The short name(aka ID) of the forum to get Threads",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getThreads"
        ],
        "resource": [
          "forum"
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
          "forum"
        ],
        "operation": [
          "getThreads"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "forum"
        ],
        "operation": [
          "getThreads"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Related",
        "name": "related",
        "type": "multiOptions",
        "options": [
          {
            "name": "author",
            "value": "author"
          },
          {
            "name": "Forum",
            "value": "forum"
          }
        ],
        "default": [],
        "description": "You may specify relations to include with your response"
      },
      {
        "displayName": "Include",
        "name": "include",
        "type": "multiOptions",
        "options": [
          {
            "name": "Closed",
            "value": "closed"
          },
          {
            "name": "Open",
            "value": "open"
          },
          {
            "name": "Killed",
            "value": "killed"
          }
        ],
        "default": [],
        "description": "You may specify relations to include with your response"
      },
      {
        "displayName": "Order",
        "name": "order",
        "type": "options",
        "options": [
          {
            "name": "ASC",
            "value": "asc"
          },
          {
            "name": "DESC",
            "value": "desc"
          }
        ],
        "default": "asc",
        "description": "You may specify order to sort your response"
      },
      {
        "displayName": "Since",
        "name": "since",
        "type": "dateTime",
        "default": "",
        "description": "Unix timestamp (or ISO datetime standard)"
      },
      {
        "displayName": "Thread",
        "name": "thread",
        "type": "string",
        "default": "",
        "description": "Looks up a thread by ID. You may pass us the \"ident\" query type instead of an ID by including \"forum\". You may pass us the \"link\" query type to filter by URL. You must pass the \"forum\" if you do not have the Pro API Access addon."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getThreads"
        ],
        "resource": [
          "forum"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Return forum details"
  },
  {
    "operation": "getCategories",
    "name": "Get All Categories",
    "description": "Return a list of categories within a forum"
  },
  {
    "operation": "getThreads",
    "name": "Get All Threads",
    "description": "Return a list of threads within a forum"
  },
  {
    "operation": "getPosts",
    "name": "Get All Posts",
    "description": "Return a list of posts within a forum"
  }
]', '[
  {
    "name": "disqusApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383150);
