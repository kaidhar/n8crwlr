-- Node Data Import for Cloudflare D1 (Part 211/525)
-- Generated: 2025-10-03T05:06:10.173Z
-- Nodes 211-211 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.linkedIn', 'n8n-nodes-base', 'LinkedIn', 'Consume LinkedIn API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "standard",
    "options": [
      {
        "name": "Standard",
        "value": "standard"
      },
      {
        "name": "Community Management",
        "value": "communityManagement"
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
        "description": "Create a new post",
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
    "displayName": "Post As",
    "name": "postAs",
    "type": "options",
    "default": "person",
    "description": "If to post on behalf of a user or an organization",
    "options": [
      {
        "name": "Person",
        "value": "person"
      },
      {
        "name": "Organization",
        "value": "organization"
      }
    ]
  },
  {
    "displayName": "Person Name or ID",
    "name": "person",
    "type": "options",
    "default": "",
    "description": "Person as which the post should be posted as. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "postAs": [
          "person"
        ],
        "resource": [
          "post"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getPersonUrn"
    }
  },
  {
    "displayName": "Organization URN",
    "name": "organization",
    "type": "string",
    "default": "",
    "description": "URN of Organization as which the post should be posted as",
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "postAs": [
          "organization"
        ],
        "resource": [
          "post"
        ]
      }
    }
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The primary content of the post",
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
    "displayName": "Media Category",
    "name": "shareMediaCategory",
    "type": "options",
    "default": "NONE",
    "options": [
      {
        "name": "None",
        "value": "NONE",
        "description": "The post does not contain any media, and will only consist of text"
      },
      {
        "name": "Article",
        "value": "ARTICLE",
        "description": "The post contains an article URL"
      },
      {
        "name": "Image",
        "value": "IMAGE",
        "description": "The post contains an image"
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
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ],
        "resource": [
          "post"
        ],
        "shareMediaCategory": [
          "IMAGE"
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
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "Provide a short description for your image or article",
        "displayOptions": {
          "show": {
            "/shareMediaCategory": [
              "ARTICLE"
            ]
          }
        }
      },
      {
        "displayName": "Original URL",
        "name": "originalUrl",
        "type": "string",
        "default": "",
        "description": "Provide the URL of the article you would like to share here",
        "displayOptions": {
          "show": {
            "/shareMediaCategory": [
              "ARTICLE"
            ]
          }
        }
      },
      {
        "displayName": "Input Binary Field",
        "name": "thumbnailBinaryPropertyName",
        "type": "string",
        "default": "data",
        "hint": "The name of the input binary field containing the file for the article thumbnail",
        "displayOptions": {
          "show": {
            "/shareMediaCategory": [
              "ARTICLE"
            ]
          }
        }
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "Customize the title of your image or article",
        "displayOptions": {
          "show": {
            "/shareMediaCategory": [
              "ARTICLE",
              "IMAGE"
            ]
          }
        }
      },
      {
        "displayName": "Visibility",
        "name": "visibility",
        "type": "options",
        "default": "PUBLIC",
        "description": "Dictate if post will be seen by the public or only connections",
        "displayOptions": {
          "show": {
            "/postAs": [
              "person"
            ]
          }
        },
        "options": [
          {
            "name": "Connections",
            "value": "CONNECTIONS"
          },
          {
            "name": "Public",
            "value": "PUBLIC"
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
          "post"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new post"
  }
]', '[
  {
    "name": "linkedInOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "standard"
        ]
      }
    }
  },
  {
    "name": "linkedInCommunityManagementOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "communityManagement"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383152);
