-- Node Data Import for Cloudflare D1 (Part 159/525)
-- Generated: 2025-10-03T05:06:09.860Z
-- Nodes 159-159 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleSlides', 'n8n-nodes-base', 'Google Slides', 'Consume the Google Slides API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "serviceAccount",
    "options": [
      {
        "name": "OAuth2",
        "value": "oAuth2"
      },
      {
        "name": "Service Account",
        "value": "serviceAccount"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "oAuth2",
    "options": [
      {
        "name": "OAuth2 (recommended)",
        "value": "oAuth2"
      },
      {
        "name": "Service Account",
        "value": "serviceAccount"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    }
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "presentation",
    "options": [
      {
        "name": "Page",
        "value": "page"
      },
      {
        "name": "Presentation",
        "value": "presentation"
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
        "description": "Create a presentation",
        "action": "Create a presentation"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a presentation",
        "action": "Get a presentation"
      },
      {
        "name": "Get Slides",
        "value": "getSlides",
        "description": "Get presentation slides",
        "action": "Get slides from a presentation"
      },
      {
        "name": "Replace Text",
        "value": "replaceText",
        "description": "Replace text in a presentation",
        "action": "Replace text in a presentation"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "presentation"
        ]
      }
    },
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
        "description": "Get a page",
        "action": "Get a page"
      },
      {
        "name": "Get Thumbnail",
        "value": "getThumbnail",
        "description": "Get a thumbnail",
        "action": "Get the thumbnail for a page"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "page"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "Title of the presentation to create",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "presentation"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Presentation ID",
    "name": "presentationId",
    "type": "string",
    "default": "",
    "description": "ID of the presentation to retrieve. Found in the presentation URL: <code>https://docs.google.com/presentation/d/PRESENTATION_ID/edit</code>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "presentation",
          "page"
        ],
        "operation": [
          "get",
          "getThumbnail",
          "getSlides",
          "replaceText"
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
        "operation": [
          "getSlides"
        ],
        "resource": [
          "presentation"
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
          "getSlides"
        ],
        "resource": [
          "presentation"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 500
    }
  },
  {
    "displayName": "Page Object ID",
    "name": "pageObjectId",
    "type": "string",
    "default": "",
    "description": "ID of the page object to retrieve",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "page"
        ],
        "operation": [
          "get",
          "getThumbnail"
        ]
      }
    }
  },
  {
    "displayName": "Texts To Replace",
    "name": "textUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "textValues",
        "displayName": "Text",
        "values": [
          {
            "displayName": "Match Case",
            "name": "matchCase",
            "type": "boolean",
            "default": false,
            "description": "Whether the search should respect case. True : the search is case sensitive. False : the search is case insensitive."
          },
          {
            "displayName": "Slide Names or IDs",
            "name": "pageObjectIds",
            "type": "multiOptions",
            "default": [],
            "typeOptions": {
              "loadOptionsMethod": "getPages",
              "loadOptionsDependsOn": [
                "presentationId"
              ]
            },
            "description": "If non-empty, limits the matches to slide elements only on the given slides. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
          },
          {
            "displayName": "Search For",
            "name": "text",
            "type": "string",
            "default": "",
            "description": "The text to search for in the slide"
          },
          {
            "displayName": "Replace With",
            "name": "replaceText",
            "type": "string",
            "default": "",
            "description": "The text that will replace the matched text"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "presentation"
        ],
        "operation": [
          "replaceText"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Revision ID",
        "name": "revisionId",
        "type": "string",
        "default": "",
        "description": "The revision ID of the presentation required for the write request. If specified and the requiredRevisionId doesn''t exactly match the presentation''s current revisionId, the request will not be processed and will return a 400 bad request error."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "replaceText"
        ],
        "resource": [
          "presentation"
        ]
      }
    }
  },
  {
    "displayName": "Download",
    "name": "download",
    "type": "boolean",
    "default": false,
    "description": "Name of the binary property to which to write the data of the read page",
    "displayOptions": {
      "show": {
        "resource": [
          "page"
        ],
        "operation": [
          "getThumbnail"
        ]
      }
    }
  },
  {
    "displayName": "Put Output File in Field",
    "name": "binaryProperty",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "page"
        ],
        "operation": [
          "getThumbnail"
        ],
        "download": [
          true
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a presentation"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a presentation"
  },
  {
    "operation": "getSlides",
    "name": "Get Slides",
    "description": "Get presentation slides"
  },
  {
    "operation": "replaceText",
    "name": "Replace Text",
    "description": "Replace text in a presentation"
  }
]', '[
  {
    "name": "googleApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "serviceAccount"
        ]
      }
    }
  },
  {
    "name": "googleSlidesOAuth2Api",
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
]', NULL, 1759383151);
