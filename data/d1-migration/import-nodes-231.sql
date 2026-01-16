-- Node Data Import for Cloudflare D1 (Part 231/525)
-- Generated: 2025-10-03T05:06:10.286Z
-- Nodes 231-231 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.medium', 'n8n-nodes-base', 'Medium', 'Consume Medium API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
        "name": "Publication",
        "value": "publication"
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
        "description": "Create a post",
        "action": "Create a post"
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
    "displayName": "Publication",
    "name": "publication",
    "type": "boolean",
    "default": false,
    "description": "Whether you are posting for a publication",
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
    "displayName": "Publication Name or ID",
    "name": "publicationId",
    "type": "options",
    "default": "",
    "description": "Publication IDs. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "publication": [
          true
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getPublications"
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Title of the post. Max Length : 100 characters.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "post"
        ]
      }
    }
  },
  {
    "displayName": "Content Format",
    "name": "contentFormat",
    "type": "options",
    "default": "",
    "description": "The format of the content to be posted",
    "options": [
      {
        "name": "HTML",
        "value": "html"
      },
      {
        "name": "Markdown",
        "value": "markdown"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "post"
        ]
      }
    }
  },
  {
    "displayName": "Content",
    "name": "content",
    "type": "string",
    "default": "",
    "description": "The body of the post, in a valid semantic HTML fragment, or Markdown",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "post"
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
        "displayName": "Canonical Url",
        "name": "canonicalUrl",
        "type": "string",
        "default": "",
        "description": "The original home of this content, if it was originally published elsewhere"
      },
      {
        "displayName": "License",
        "name": "license",
        "type": "options",
        "default": "all-rights-reserved",
        "options": [
          {
            "name": "all-rights-reserved",
            "value": "all-rights-reserved"
          },
          {
            "name": "cc-40-by",
            "value": "cc-40-by"
          },
          {
            "name": "cc-40-by-nc",
            "value": "cc-40-by-nc"
          },
          {
            "name": "cc-40-by-nc-nd",
            "value": "cc-40-by-nc-nd"
          },
          {
            "name": "cc-40-by-nc-sa",
            "value": "cc-40-by-nc-sa"
          },
          {
            "name": "cc-40-by-nd",
            "value": "cc-40-by-nd"
          },
          {
            "name": "cc-40-by-sa",
            "value": "cc-40-by-sa"
          },
          {
            "name": "cc-40-zero",
            "value": "cc-40-zero"
          },
          {
            "name": "public-domain",
            "value": "public-domain"
          }
        ],
        "description": "License of the post"
      },
      {
        "displayName": "Notify Followers",
        "name": "notifyFollowers",
        "type": "boolean",
        "default": false,
        "description": "Whether to notify followers that the user has published"
      },
      {
        "displayName": "Publish Status",
        "name": "publishStatus",
        "default": "public",
        "type": "options",
        "options": [
          {
            "name": "Public",
            "value": "public"
          },
          {
            "name": "Draft",
            "value": "draft"
          },
          {
            "name": "Unlisted",
            "value": "unlisted"
          }
        ],
        "description": "The status of the post"
      },
      {
        "displayName": "Tags",
        "name": "tags",
        "type": "string",
        "default": "",
        "placeholder": "open-source,mlh,fellowship",
        "description": "Comma-separated strings to be used as tags for post classification. Max allowed tags: 5. Max tag length: 25 characters."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "post"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "publication",
    "options": [
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many publications",
        "action": "Get many publications"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "publication"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "publication"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "publication"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 200
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a post"
  }
]', '[
  {
    "name": "mediumApi",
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
    "name": "mediumOAuth2Api",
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
]', NULL, 1759383152);
