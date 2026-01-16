-- Node Data Import for Cloudflare D1 (Part 389/525)
-- Generated: 2025-10-03T05:06:11.355Z
-- Nodes 389-389 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.twitter', 'n8n-nodes-base', 'X (Formerly Twitter)', 'Consume the X API', 'output', 'programmatic', 0, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "tweet",
    "options": [
      {
        "name": "Direct Message",
        "value": "directMessage",
        "description": "Send a direct message to a user"
      },
      {
        "name": "List",
        "value": "list",
        "description": "Add a user to a list"
      },
      {
        "name": "Tweet",
        "value": "tweet",
        "description": "Create, like, search, or delete a tweet"
      },
      {
        "name": "User",
        "value": "user",
        "description": "Search users by username"
      }
    ],
    "noDataExpression": true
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
        "description": "Send a direct message to a user",
        "action": "Create Direct Message"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "directMessage"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "User",
    "name": "user",
    "type": "resourceLocator",
    "default": {
      "mode": "username",
      "value": ""
    },
    "description": "The user you want to send the message to",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "directMessage"
        ]
      }
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The text of the direct message. URL encoding is required. Max length of 10,000 characters.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "directMessage"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Attachment ID",
        "name": "attachments",
        "type": "string",
        "default": "",
        "placeholder": "1664279886239010824",
        "description": "The attachment ID to associate with the message"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "directMessage"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "add",
    "options": [
      {
        "name": "Add Member",
        "value": "add",
        "description": "Add a member to a list",
        "action": "Add Member to List"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "list"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "id",
      "value": ""
    },
    "description": "The list you want to add the user to",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ],
        "resource": [
          "list"
        ]
      }
    }
  },
  {
    "displayName": "User",
    "name": "user",
    "type": "resourceLocator",
    "default": {
      "mode": "username",
      "value": ""
    },
    "description": "The user you want to add to the list",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ],
        "resource": [
          "list"
        ]
      }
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
        "description": "Create, quote, or reply to a tweet",
        "action": "Create Tweet"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a tweet",
        "action": "Delete Tweet"
      },
      {
        "name": "Like",
        "value": "like",
        "description": "Like a tweet",
        "action": "Like Tweet"
      },
      {
        "name": "Retweet",
        "value": "retweet",
        "description": "Retweet a tweet",
        "action": "Retweet Tweet"
      },
      {
        "name": "Search",
        "value": "search",
        "description": "Search for tweets from the last seven days",
        "action": "Search Tweets"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "tweet"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The text of the status update. URLs must be encoded. Links wrapped with the t.co shortener will affect character count",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "tweet"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Options",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Location ID",
        "name": "location",
        "type": "string",
        "placeholder": "4e696bef7e24d378",
        "default": "",
        "description": "Location information for the tweet"
      },
      {
        "displayName": "Media ID",
        "name": "attachments",
        "type": "string",
        "default": "",
        "placeholder": "1664279886239010824",
        "description": "The attachment ID to associate with the message"
      },
      {
        "displayName": "Quote a Tweet",
        "name": "inQuoteToStatusId",
        "type": "resourceLocator",
        "default": {
          "mode": "id",
          "value": ""
        },
        "description": "The tweet being quoted",
        "modes": [
          {
            "displayName": "By ID",
            "name": "id",
            "type": "string",
            "validation": [],
            "placeholder": "e.g. 1187836157394112513",
            "url": ""
          },
          {
            "displayName": "By URL",
            "name": "url",
            "type": "string",
            "validation": [],
            "placeholder": "e.g. https://twitter.com/n8n_io/status/1187836157394112513",
            "url": ""
          }
        ]
      },
      {
        "displayName": "Reply to Tweet",
        "name": "inReplyToStatusId",
        "type": "resourceLocator",
        "default": {
          "mode": "id",
          "value": ""
        },
        "description": "The tweet being replied to",
        "modes": [
          {
            "displayName": "By ID",
            "name": "id",
            "type": "string",
            "validation": [],
            "placeholder": "e.g. 1187836157394112513",
            "url": ""
          },
          {
            "displayName": "By URL",
            "name": "url",
            "type": "string",
            "validation": [],
            "placeholder": "e.g. https://twitter.com/n8n_io/status/1187836157394112513",
            "url": ""
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "tweet"
        ]
      }
    }
  },
  {
    "displayName": "Locations are not supported due to Twitter V2 API limitations",
    "name": "noticeLocation",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "/additionalFields.location": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Attachements are not supported due to Twitter V2 API limitations",
    "name": "noticeAttachments",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "/additionalFields.attachments": [
          ""
        ]
      }
    }
  },
  {
    "displayName": "Tweet",
    "name": "tweetDeleteId",
    "type": "resourceLocator",
    "default": {
      "mode": "id",
      "value": ""
    },
    "description": "The tweet to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "tweet"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Tweet",
    "name": "tweetId",
    "type": "resourceLocator",
    "default": {
      "mode": "id",
      "value": ""
    },
    "description": "The tweet to like",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "like"
        ],
        "resource": [
          "tweet"
        ]
      }
    }
  },
  {
    "displayName": "Search Term",
    "name": "searchText",
    "type": "string",
    "default": "",
    "description": "A UTF-8, URL-encoded search query of 500 characters maximum, including operators. Queries may additionally be limited by complexity. Check the searching examples <a href=\"https://developer.twitter.com/en/docs/tweets/search/guides/standard-operators\">here</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ],
        "resource": [
          "tweet"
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
          "tweet"
        ],
        "operation": [
          "search"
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
          "tweet"
        ],
        "operation": [
          "search"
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
    "displayName": "Options",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Sort Order",
        "name": "sortOrder",
        "type": "options",
        "options": [
          {
            "name": "Recent",
            "value": "recency"
          },
          {
            "name": "Relevant",
            "value": "relevancy"
          }
        ],
        "description": "The order in which to return results",
        "default": "recency"
      },
      {
        "displayName": "After",
        "name": "startTime",
        "type": "dateTime",
        "default": "",
        "description": "Tweets before this date will not be returned. This date must be within the last 7 days if you don''t have Academic Research access."
      },
      {
        "displayName": "Before",
        "name": "endTime",
        "type": "dateTime",
        "default": "",
        "description": "Tweets after this date will not be returned. This date must be within the last 7 days if you don''t have Academic Research access."
      },
      {
        "displayName": "Tweet Fields",
        "name": "tweetFieldsObject",
        "type": "multiOptions",
        "options": [
          {
            "name": "Attachments",
            "value": "attachments"
          },
          {
            "name": "Author ID",
            "value": "author_id"
          },
          {
            "name": "Context Annotations",
            "value": "context_annotations"
          },
          {
            "name": "Conversation ID",
            "value": "conversation_id"
          },
          {
            "name": "Created At",
            "value": "created_at"
          },
          {
            "name": "Edit Controls",
            "value": "edit_controls"
          },
          {
            "name": "Entities",
            "value": "entities"
          },
          {
            "name": "Geo",
            "value": "geo"
          },
          {
            "name": "ID",
            "value": "id"
          },
          {
            "name": "In Reply To User ID",
            "value": "in_reply_to_user_id"
          },
          {
            "name": "Lang",
            "value": "lang"
          },
          {
            "name": "Non Public Metrics",
            "value": "non_public_metrics"
          },
          {
            "name": "Public Metrics",
            "value": "public_metrics"
          },
          {
            "name": "Organic Metrics",
            "value": "organic_metrics"
          },
          {
            "name": "Promoted Metrics",
            "value": "promoted_metrics"
          },
          {
            "name": "Possibly Sensitive",
            "value": "possibly_sensitive"
          },
          {
            "name": "Referenced Tweets",
            "value": "referenced_tweets"
          },
          {
            "name": "Reply Settings",
            "value": "reply_settings"
          },
          {
            "name": "Source",
            "value": "source"
          },
          {
            "name": "Text",
            "value": "text"
          },
          {
            "name": "Withheld",
            "value": "withheld"
          }
        ],
        "default": [],
        "description": "The fields to add to each returned tweet object. Default fields are: ID, text, edit_history_tweet_ids."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ],
        "resource": [
          "tweet"
        ]
      }
    }
  },
  {
    "displayName": "Tweet",
    "name": "tweetId",
    "type": "resourceLocator",
    "default": {
      "mode": "id",
      "value": ""
    },
    "description": "The tweet to retweet",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "retweet"
        ],
        "resource": [
          "tweet"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "searchUser",
    "options": [
      {
        "name": "Get",
        "value": "searchUser",
        "description": "Retrieve a user by username",
        "action": "Get User"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "User",
    "name": "user",
    "type": "resourceLocator",
    "default": {
      "mode": "username",
      "value": ""
    },
    "description": "The user you want to search",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "searchUser"
        ],
        "resource": [
          "user"
        ]
      },
      "hide": {
        "me": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Me",
    "name": "me",
    "type": "boolean",
    "default": false,
    "description": "Whether you want to search the authenticated user",
    "displayOptions": {
      "show": {
        "operation": [
          "searchUser"
        ],
        "resource": [
          "user"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Send a direct message to a user"
  }
]', '[
  {
    "name": "twitterOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
