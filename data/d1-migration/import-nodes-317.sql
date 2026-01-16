-- Node Data Import for Cloudflare D1 (Part 317/525)
-- Generated: 2025-10-03T05:06:10.866Z
-- Nodes 317-317 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.reddit', 'n8n-nodes-base', 'Reddit', 'Consume the Reddit API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "post",
    "options": [
      {
        "name": "Post",
        "value": "post"
      },
      {
        "name": "Post Comment",
        "value": "postComment"
      },
      {
        "name": "Profile",
        "value": "profile"
      },
      {
        "name": "Subreddit",
        "value": "subreddit"
      },
      {
        "name": "User",
        "value": "user"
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
        "description": "Create a top-level comment in a post",
        "action": "Create a comment in a post"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve many comments in a post",
        "action": "Get many comments in a post"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Remove a comment from a post",
        "action": "Delete a comment from a post"
      },
      {
        "name": "Reply",
        "value": "reply",
        "description": "Write a reply to a comment in a post",
        "action": "Reply to a comment in a post"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Post ID",
    "name": "postId",
    "type": "string",
    "default": "",
    "description": "ID of the post to write the comment to. Found in the post URL: <code>/r/[subreddit_name]/comments/[post_id]/[post_title]</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Comment Text",
    "name": "commentText",
    "type": "string",
    "default": "",
    "description": "Text of the comment. Markdown supported.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Subreddit",
    "name": "subreddit",
    "type": "string",
    "default": "",
    "description": "The name of subreddit where the post is",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Post ID",
    "name": "postId",
    "type": "string",
    "default": "",
    "description": "ID of the post to get all comments from. Found in the post URL: <code>/r/[subreddit_name]/comments/[post_id]/[post_title]</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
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
          "postComment"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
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
      "maxValue": 100
    }
  },
  {
    "displayName": "Comment ID",
    "name": "commentId",
    "type": "string",
    "default": "",
    "description": "ID of the comment to remove. Found in the comment URL:<code>/r/[subreddit_name]/comments/[post_id]/[post_title]/[comment_id]</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Comment ID",
    "name": "commentId",
    "type": "string",
    "default": "",
    "description": "ID of the comment to reply to. To be found in the comment URL: <code>www.reddit.com/r/[subreddit_name]/comments/[post_id]/[post_title]/[comment_id]</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
        ],
        "operation": [
          "reply"
        ]
      }
    }
  },
  {
    "displayName": "Reply Text",
    "name": "replyText",
    "type": "string",
    "default": "",
    "description": "Text of the reply. Markdown supported.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment"
        ],
        "operation": [
          "reply"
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
        "action": "Get a profile"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "profile"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Details",
    "name": "details",
    "type": "options",
    "default": "identity",
    "description": "Details of my account to retrieve",
    "options": [
      {
        "name": "Blocked Users",
        "value": "blockedUsers",
        "description": "Return the blocked users of the logged-in user"
      },
      {
        "name": "Friends",
        "value": "friends",
        "description": "Return the friends of the logged-in user"
      },
      {
        "name": "Identity",
        "value": "identity",
        "description": "Return the identity of the logged-in user"
      },
      {
        "name": "Karma",
        "value": "karma",
        "description": "Return the subreddit karma for the logged-in user"
      },
      {
        "name": "Preferences",
        "value": "prefs",
        "description": "Return the settings preferences of the logged-in user"
      },
      {
        "name": "Saved",
        "value": "saved",
        "description": "Return the saved posts for the user"
      },
      {
        "name": "Trophies",
        "value": "trophies",
        "description": "Return the trophies of the logged-in user"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "profile"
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
          "profile"
        ],
        "operation": [
          "get"
        ],
        "details": [
          "saved"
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
          "profile"
        ],
        "operation": [
          "get"
        ],
        "details": [
          "saved"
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve background information about a subreddit",
        "action": "Get a subreddit"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve information about many subreddits",
        "action": "Get many subreddits"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "subreddit"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Content",
    "name": "content",
    "type": "options",
    "default": "about",
    "description": "Subreddit content to retrieve",
    "options": [
      {
        "name": "About",
        "value": "about"
      },
      {
        "name": "Rules",
        "value": "rules"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "subreddit"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Subreddit",
    "name": "subreddit",
    "type": "string",
    "default": "",
    "description": "The name of subreddit to retrieve the content from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "subreddit"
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
          "subreddit"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "subreddit"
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
      "maxValue": 100
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Keyword",
        "name": "keyword",
        "type": "string",
        "default": "",
        "description": "The keyword for the subreddit search"
      },
      {
        "displayName": "Trending",
        "name": "trending",
        "type": "boolean",
        "default": false,
        "description": "Whether to fetch currently trending subreddits in all of Reddit"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "subreddit"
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
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Submit a post to a subreddit",
        "action": "Create a post"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a post from a subreddit",
        "action": "Delete a post"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a post from a subreddit",
        "action": "Get a post"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many posts from a subreddit",
        "action": "Get many posts"
      },
      {
        "name": "Search",
        "value": "search",
        "description": "Search posts in a subreddit or in all of Reddit",
        "action": "Search for a post"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Subreddit",
    "name": "subreddit",
    "type": "string",
    "default": "",
    "description": "Subreddit to create the post in",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Kind",
    "name": "kind",
    "type": "options",
    "default": "self",
    "description": "The kind of the post to create",
    "options": [
      {
        "name": "Text Post",
        "value": "self"
      },
      {
        "name": "Link Post",
        "value": "link"
      },
      {
        "name": "Image Post",
        "value": "image"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Title of the post, up to 300 characters long",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "description": "URL of the post",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "kind": [
          "link",
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "Text of the post. Markdown supported.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "kind": [
          "self"
        ]
      }
    }
  },
  {
    "displayName": "Resubmit",
    "name": "resubmit",
    "type": "boolean",
    "default": false,
    "description": "Whether the URL will be posted even if it was already posted to the subreddit before. Otherwise, the re-posting will trigger an error.",
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "kind": [
          "link",
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Post ID",
    "name": "postId",
    "type": "string",
    "default": "",
    "description": "ID of the post to delete. Found in the post URL: <code>/r/[subreddit_name]/comments/[post_id]/[post_title]</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Subreddit",
    "name": "subreddit",
    "type": "string",
    "default": "",
    "description": "The name of subreddit to retrieve the post from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Post ID",
    "name": "postId",
    "type": "string",
    "default": "",
    "description": "ID of the post to retrieve. Found in the post URL: <code>/r/[subreddit_name]/comments/[post_id]/[post_title]</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Subreddit",
    "name": "subreddit",
    "type": "string",
    "default": "",
    "description": "The name of subreddit to retrieve the posts from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
          "post"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
      "maxValue": 100
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Category",
        "name": "category",
        "type": "options",
        "default": "top",
        "description": "Category of the posts to retrieve",
        "options": [
          {
            "name": "Top Posts",
            "value": "top"
          },
          {
            "name": "Hot Posts",
            "value": "hot"
          },
          {
            "name": "New Posts",
            "value": "new"
          },
          {
            "name": "Rising Posts",
            "value": "rising"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Location",
    "name": "location",
    "type": "options",
    "default": "subreddit",
    "description": "Location where to search for posts",
    "options": [
      {
        "name": "All Reddit",
        "value": "allReddit",
        "description": "Search for posts in all of Reddit"
      },
      {
        "name": "Subreddit",
        "value": "subreddit",
        "description": "Search for posts in a specific subreddit"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "search"
        ]
      }
    }
  },
  {
    "displayName": "Subreddit",
    "name": "subreddit",
    "type": "string",
    "default": "",
    "description": "The name of subreddit to search in",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "search"
        ],
        "location": [
          "subreddit"
        ]
      }
    }
  },
  {
    "displayName": "Keyword",
    "name": "keyword",
    "type": "string",
    "default": "",
    "description": "The keyword for the search",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "search"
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
          "post"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "post"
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
        "displayName": "Sort",
        "name": "sort",
        "placeholder": "",
        "type": "options",
        "default": "relevance",
        "description": "The category to sort results by",
        "options": [
          {
            "name": "Comments",
            "value": "comments"
          },
          {
            "name": "Hot",
            "value": "hot"
          },
          {
            "name": "New",
            "value": "new"
          },
          {
            "name": "Relevance",
            "value": "relevance"
          },
          {
            "name": "Top",
            "value": "top"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "search"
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
        "action": "Get a user"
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
    "displayName": "Username",
    "name": "username",
    "type": "string",
    "default": "",
    "description": "Reddit ID of the user to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Details",
    "name": "details",
    "type": "options",
    "default": "about",
    "description": "Details of the user to retrieve",
    "options": [
      {
        "name": "About",
        "value": "about"
      },
      {
        "name": "Comments",
        "value": "comments"
      },
      {
        "name": "Gilded",
        "value": "gilded"
      },
      {
        "name": "Overview",
        "value": "overview"
      },
      {
        "name": "Submitted",
        "value": "submitted"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "user"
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
          "user"
        ],
        "operation": [
          "get"
        ],
        "details": [
          "overview",
          "submitted",
          "comments",
          "gilded"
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
          "user"
        ],
        "operation": [
          "get"
        ],
        "details": [
          "comments",
          "gilded",
          "overview",
          "submitted"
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
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a top-level comment in a post"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Retrieve many comments in a post"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Remove a comment from a post"
  },
  {
    "operation": "reply",
    "name": "Reply",
    "description": "Write a reply to a comment in a post"
  }
]', '[
  {
    "name": "redditOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "postComment",
          "post",
          "profile"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383154);
