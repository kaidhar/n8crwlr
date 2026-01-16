-- Node Data Import for Cloudflare D1 (Part 154/525)
-- Generated: 2025-10-03T05:06:09.832Z
-- Nodes 154-154 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googleBusinessProfile', 'n8n-nodes-base', 'Google Business Profile', 'Consume Google Business Profile API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
        "name": "Review",
        "value": "review"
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
        "action": "Create post",
        "description": "Create a new post on Google Business Profile",
        "routing": {
          "send": {
            "preSend": [
              null
            ]
          },
          "request": {
            "method": "POST",
            "url": "=/{{$parameter[\"account\"]}}/{{$parameter[\"location\"]}}/localPosts"
          }
        }
      },
      {
        "name": "Delete",
        "value": "delete",
        "action": "Delete post",
        "description": "Delete an existing post",
        "routing": {
          "request": {
            "method": "DELETE",
            "url": "=/{{$parameter[\"post\"]}}",
            "ignoreHttpStatusErrors": true
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get post",
        "description": "Retrieve details of a specific post",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/{{$parameter[\"post\"]}}",
            "ignoreHttpStatusErrors": true
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many posts",
        "description": "Retrieve multiple posts",
        "routing": {
          "send": {
            "paginate": true
          },
          "operations": {},
          "request": {
            "method": "GET",
            "url": "=/{{$parameter[\"account\"]}}/{{$parameter[\"location\"]}}/localPosts",
            "qs": {
              "pageSize": "={{ $parameter[\"limit\"] ? ($parameter[\"limit\"] < 100 ? $parameter[\"limit\"] : 100) : 100 }}"
            }
          }
        }
      },
      {
        "name": "Update",
        "value": "update",
        "action": "Update a post",
        "description": "Update an existing post",
        "routing": {
          "send": {
            "preSend": [
              null,
              null
            ]
          },
          "request": {
            "method": "PATCH",
            "url": "=/{{$parameter[\"post\"]}}",
            "ignoreHttpStatusErrors": true
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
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
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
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
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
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
    "displayName": "Post Type",
    "name": "postType",
    "type": "options",
    "default": "STANDARD",
    "description": "The type of post to create (standard, event, offer, or alert)",
    "options": [
      {
        "name": "Standard",
        "value": "STANDARD"
      },
      {
        "name": "Event",
        "value": "EVENT"
      },
      {
        "name": "Offer",
        "value": "OFFER"
      },
      {
        "name": "Alert",
        "value": "ALERT"
      }
    ],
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
    "displayName": "Summary",
    "name": "summary",
    "type": "string",
    "default": "",
    "description": "The main text of the post",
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
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "E.g. Sales this week.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "postType": [
          "EVENT"
        ]
      }
    }
  },
  {
    "displayName": "Start Date and Time",
    "name": "startDateTime",
    "type": "dateTime",
    "default": "",
    "description": "The start date and time of the event",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "postType": [
          "EVENT"
        ]
      }
    }
  },
  {
    "displayName": "End Date and Time",
    "name": "endDateTime",
    "type": "dateTime",
    "default": "",
    "description": "The end date and time of the event",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "postType": [
          "EVENT"
        ]
      }
    }
  },
  {
    "displayName": "Title",
    "name": "title",
    "type": "string",
    "default": "",
    "description": "E.g. 20% off in store or online.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "postType": [
          "OFFER"
        ]
      }
    }
  },
  {
    "displayName": "Start Date",
    "name": "startDate",
    "type": "string",
    "default": "",
    "description": "The start date of the offer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "postType": [
          "OFFER"
        ]
      }
    }
  },
  {
    "displayName": "End Date",
    "name": "endDate",
    "type": "string",
    "default": "",
    "description": "The end date of the offer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "postType": [
          "OFFER"
        ]
      }
    }
  },
  {
    "displayName": "Alert Type",
    "name": "alertType",
    "type": "options",
    "default": "COVID_19",
    "description": "The sub-type of the alert",
    "options": [
      {
        "name": "Covid 19",
        "value": "COVID_19",
        "description": "This alert is related to the 2019 Coronavirus Disease pandemic"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "create"
        ],
        "postType": [
          "ALERT"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "additionalOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Language",
        "name": "languageCode",
        "type": "string",
        "default": "",
        "placeholder": "e.g. en",
        "description": "The language code of the post content. <a href=\"https://cloud.google.com/translate/docs/languages\" target=\"_blank\">More info</a>.",
        "routing": {
          "send": {
            "type": "body",
            "property": "languageCode"
          }
        }
      },
      {
        "displayName": "Call to Action Type",
        "name": "callToActionType",
        "type": "options",
        "default": "ACTION_TYPE_UNSPECIFIED",
        "description": "The type of call to action",
        "displayOptions": {
          "show": {
            "/postType": [
              "STANDARD",
              "EVENT",
              "ALERT"
            ]
          }
        },
        "routing": {
          "send": {
            "type": "body",
            "property": "callToAction.actionType"
          }
        },
        "options": [
          {
            "name": "Action Type Unspecified",
            "value": "ACTION_TYPE_UNSPECIFIED",
            "description": "Type unspecified"
          },
          {
            "name": "Book",
            "value": "BOOK",
            "description": "This post wants a user to book an appointment/table/etc"
          },
          {
            "name": "Call",
            "value": "CALL",
            "description": "This post wants a user to call the business"
          },
          {
            "name": "Learn More",
            "value": "LEARN_MORE",
            "description": "This post wants a user to learn more (at their website)"
          },
          {
            "name": "Order",
            "value": "ORDER",
            "description": "This post wants a user to order something"
          },
          {
            "name": "Shop",
            "value": "SHOP",
            "description": "This post wants a user to browse a product catalog"
          },
          {
            "name": "Sign Up",
            "value": "SIGN_UP",
            "description": "This post wants a user to register/sign up/join something"
          }
        ]
      },
      {
        "displayName": "Call to Action Url",
        "name": "url",
        "type": "string",
        "default": "",
        "description": "The URL that users are sent to when clicking through the promotion",
        "displayOptions": {
          "show": {
            "/postType": [
              "STANDARD",
              "EVENT",
              "ALERT"
            ]
          }
        },
        "routing": {
          "send": {
            "type": "body",
            "property": "callToAction.url"
          }
        }
      },
      {
        "displayName": "Coupon Code",
        "name": "couponCode",
        "type": "string",
        "default": "",
        "description": "The coupon code for the offer",
        "displayOptions": {
          "show": {
            "/postType": [
              "OFFER"
            ]
          }
        },
        "routing": {
          "send": {
            "type": "body",
            "property": "offer.couponCode"
          }
        }
      },
      {
        "displayName": "Redeem Online Url",
        "name": "redeemOnlineUrl",
        "type": "string",
        "default": "",
        "description": "Link to redeem the offer",
        "displayOptions": {
          "show": {
            "/postType": [
              "OFFER"
            ]
          }
        },
        "routing": {
          "send": {
            "type": "body",
            "property": "offer.redeemOnlineUrl"
          }
        }
      },
      {
        "displayName": "Terms and Conditions",
        "name": "termsConditions",
        "type": "string",
        "default": "",
        "description": "The terms and conditions of the offer",
        "displayOptions": {
          "show": {
            "/postType": [
              "OFFER"
            ]
          }
        },
        "routing": {
          "send": {
            "type": "body",
            "property": "offer.termsConditions"
          }
        }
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
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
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
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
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
    "displayName": "Post",
    "name": "post",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the post to retrieve its details",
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
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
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
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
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
    "displayName": "Post",
    "name": "post",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the post to retrieve its details",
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
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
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
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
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
    "default": 20,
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
      "minValue": 1
    }
  },
  {
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Post",
    "name": "post",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the post to retrieve its details",
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Make sure that the updated options are supported by the post type. <a target=''_blank'' href=''https://developers.google.com/my-business/reference/rest/v4/accounts.locations.localPosts#resource:-localpost''>More info</a>.",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "additionalOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Summary",
        "name": "summary",
        "type": "string",
        "default": "",
        "description": "The main text of the post",
        "routing": {
          "send": {
            "type": "body",
            "property": "summary"
          }
        }
      },
      {
        "displayName": "Language",
        "name": "languageCode",
        "type": "string",
        "default": "",
        "placeholder": "e.g. en",
        "description": "The language code of the post content. <a href=\"https://cloud.google.com/translate/docs/languages\" target=\"_blank\">More info</a>.",
        "routing": {
          "send": {
            "type": "body",
            "property": "languageCode"
          }
        }
      },
      {
        "displayName": "Call to Action Type",
        "name": "callToActionType",
        "type": "options",
        "default": "ACTION_TYPE_UNSPECIFIED",
        "description": "The type of call to action",
        "routing": {
          "send": {
            "type": "body",
            "property": "callToAction.actionType"
          }
        },
        "options": [
          {
            "name": "Action Type Unspecified",
            "value": "ACTION_TYPE_UNSPECIFIED",
            "description": "Type unspecified"
          },
          {
            "name": "Book",
            "value": "BOOK",
            "description": "This post wants a user to book an appointment/table/etc"
          },
          {
            "name": "Get Offer",
            "value": "GET_OFFER",
            "description": "Deprecated. Use OFFER in LocalPostTopicType to create a post with offer content."
          },
          {
            "name": "Learn More",
            "value": "LEARN_MORE",
            "description": "This post wants a user to learn more (at their website)"
          },
          {
            "name": "Order",
            "value": "ORDER",
            "description": "This post wants a user to order something"
          },
          {
            "name": "Shop",
            "value": "SHOP",
            "description": "This post wants a user to browse a product catalog"
          },
          {
            "name": "Sign Up",
            "value": "SIGN_UP",
            "description": "This post wants a user to register/sign up/join something"
          }
        ]
      },
      {
        "displayName": "Call to Action Url",
        "name": "url",
        "type": "string",
        "default": "",
        "description": "The URL that users are sent to when clicking through the promotion",
        "routing": {
          "send": {
            "type": "body",
            "property": "callToAction.url"
          }
        }
      },
      {
        "displayName": "Start Date and Time",
        "name": "startDateTime",
        "type": "dateTime",
        "default": "",
        "description": "The start date and time of the event"
      },
      {
        "displayName": "End Date and Time",
        "name": "endDateTime",
        "type": "dateTime",
        "default": "",
        "description": "The end date and time of the event"
      },
      {
        "displayName": "Title",
        "name": "title",
        "type": "string",
        "default": "",
        "description": "E.g. 20% off in store or online.",
        "routing": {
          "send": {
            "type": "body",
            "property": "event.title"
          }
        }
      },
      {
        "displayName": "Start Date",
        "name": "startDate",
        "type": "string",
        "default": "",
        "placeholder": "YYYY-MM-DD",
        "description": "The start date of the offer"
      },
      {
        "displayName": "End Date",
        "name": "endDate",
        "type": "string",
        "default": "",
        "placeholder": "YYYY-MM-DD",
        "description": "The end date of the offer"
      },
      {
        "displayName": "Coupon Code",
        "name": "couponCode",
        "type": "string",
        "default": "",
        "description": "The coupon code for the offer",
        "routing": {
          "send": {
            "type": "body",
            "property": "offer.couponCode"
          }
        }
      },
      {
        "displayName": "Redeem Online Url",
        "name": "redeemOnlineUrl",
        "type": "string",
        "default": "",
        "description": "Link to redeem the offer",
        "routing": {
          "send": {
            "type": "body",
            "property": "offer.redeemOnlineUrl"
          }
        }
      },
      {
        "displayName": "Terms and Conditions",
        "name": "termsConditions",
        "type": "string",
        "default": "",
        "description": "The terms and conditions of the offer",
        "routing": {
          "send": {
            "type": "body",
            "property": "offer.termsConditions"
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "post"
        ],
        "operation": [
          "update"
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
        "name": "Delete Reply",
        "value": "delete",
        "action": "Delete a reply to a review",
        "description": "Delete a reply to a review",
        "routing": {
          "request": {
            "method": "DELETE",
            "url": "=/{{$parameter[\"account\"]}}/{{$parameter[\"location\"]}}/reviews/{{$parameter[\"review\"].split(\"reviews/\").pop().split(\"/reply\")[0]}}/reply",
            "ignoreHttpStatusErrors": true
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
      },
      {
        "name": "Get",
        "value": "get",
        "action": "Get review",
        "description": "Retrieve details of a specific review on Google Business Profile",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/{{$parameter[\"account\"]}}/{{$parameter[\"location\"]}}/reviews/{{$parameter[\"review\"].split(\"reviews/\").pop().split(\"/reply\")[0]}}",
            "ignoreHttpStatusErrors": true
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "action": "Get many reviews",
        "description": "Retrieve multiple reviews",
        "routing": {
          "send": {
            "paginate": true
          },
          "operations": {},
          "request": {
            "method": "GET",
            "url": "=/{{$parameter[\"account\"]}}/{{$parameter[\"location\"]}}/reviews",
            "qs": {
              "pageSize": "={{ $parameter[\"limit\"] ? ($parameter[\"limit\"] < 50 ? $parameter[\"limit\"] : 50) : 50 }}"
            }
          }
        }
      },
      {
        "name": "Reply",
        "value": "reply",
        "action": "Reply to review",
        "description": "Reply to a review",
        "routing": {
          "request": {
            "method": "PUT",
            "url": "=/{{$parameter[\"account\"]}}/{{$parameter[\"location\"]}}/reviews/{{$parameter[\"review\"].split(\"reviews/\").pop().split(\"/reply\")[0]}}/reply",
            "ignoreHttpStatusErrors": true
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Review",
    "name": "review",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the review to retrieve its details",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Review",
    "name": "review",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the review to retrieve its details",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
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
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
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
          "review"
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
    "default": 20,
    "description": "Max number of results to return",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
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
    "displayName": "Account",
    "name": "account",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The Google Business Profile account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "reply"
        ]
      }
    }
  },
  {
    "displayName": "Location",
    "name": "location",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "The specific location or business associated with the account",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "reply"
        ]
      }
    }
  },
  {
    "displayName": "Review",
    "name": "review",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the review to retrieve its details",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "reply"
        ]
      }
    }
  },
  {
    "displayName": "Reply",
    "name": "reply",
    "type": "string",
    "default": "",
    "description": "The body of the reply (up to 4096 characters)",
    "displayOptions": {
      "show": {
        "resource": [
          "review"
        ],
        "operation": [
          "reply"
        ]
      }
    },
    "typeOptions": {
      "rows": 5
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new post on Google Business Profile"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete an existing post"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Retrieve details of a specific post"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Retrieve multiple posts"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update an existing post"
  }
]', '[
  {
    "name": "googleBusinessProfileOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
