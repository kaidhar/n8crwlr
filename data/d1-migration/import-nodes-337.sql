-- Node Data Import for Cloudflare D1 (Part 337/525)
-- Generated: 2025-10-03T05:06:10.992Z
-- Nodes 337-337 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.sentryIo', 'n8n-nodes-base', 'Sentry.io', 'Consume Sentry.io API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Sentry Version",
    "name": "sentryVersion",
    "type": "options",
    "default": "cloud",
    "options": [
      {
        "name": "Cloud",
        "value": "cloud"
      },
      {
        "name": "Server (Self Hosted)",
        "value": "server"
      }
    ]
  },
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
    ],
    "displayOptions": {
      "show": {
        "sentryVersion": [
          "cloud"
        ]
      }
    }
  },
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "accessToken",
    "options": [
      {
        "name": "Access Token",
        "value": "accessToken"
      }
    ],
    "displayOptions": {
      "show": {
        "sentryVersion": [
          "server"
        ]
      }
    }
  },
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "event",
    "options": [
      {
        "name": "Event",
        "value": "event"
      },
      {
        "name": "Issue",
        "value": "issue"
      },
      {
        "name": "Organization",
        "value": "organization"
      },
      {
        "name": "Project",
        "value": "project"
      },
      {
        "name": "Release",
        "value": "release"
      },
      {
        "name": "Team",
        "value": "team"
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
        "description": "Get event by ID",
        "action": "Get an event"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many events",
        "action": "Get many events"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the events belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Project Slug Name or ID",
    "name": "projectSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the project the events belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getProjects",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  },
  {
    "displayName": "Full",
    "name": "full",
    "type": "boolean",
    "default": true,
    "description": "Whether the event payload will include the full event body, including the stack trace",
    "displayOptions": {
      "show": {
        "resource": [
          "event"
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
        "operation": [
          "getAll"
        ],
        "resource": [
          "event"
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
          "event"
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
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the events belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Project Slug Name or ID",
    "name": "projectSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the project the events belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getProjects"
    }
  },
  {
    "displayName": "Event ID",
    "name": "eventId",
    "type": "string",
    "default": "",
    "description": "The ID of the event to retrieve (either the numeric primary-key or the hexadecimal ID as reported by the raven client)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "event"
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
        "name": "Delete",
        "value": "delete",
        "description": "Delete an issue",
        "action": "Delete an issue"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get issue by ID",
        "action": "Get an issue"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many issues",
        "action": "Get many issues"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an issue",
        "action": "Update an issue"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Issue ID",
    "name": "issueId",
    "type": "string",
    "default": "",
    "description": "ID of issue to get",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "get",
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the issues belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Project Slug Name or ID",
    "name": "projectSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the project the issues belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getProjects",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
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
          "getAll"
        ],
        "resource": [
          "issue"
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
          "issue"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Query",
        "name": "query",
        "type": "string",
        "default": "",
        "description": "An optional Sentry structured search query. If not provided, an implied \"is:unresolved\" is assumed. Info <a href=\"https://docs.sentry.io/product/sentry-basics/search/\">here</a>."
      },
      {
        "displayName": "Stats Period",
        "name": "statsPeriod",
        "type": "options",
        "default": "",
        "description": "Time period of stats",
        "options": [
          {
            "name": "14 Days",
            "value": "14d"
          },
          {
            "name": "24 Hours",
            "value": "24h"
          }
        ]
      },
      {
        "displayName": "Short ID Lookup",
        "name": "shortIdLookUp",
        "type": "boolean",
        "default": true,
        "description": "Whether short IDs are looked up by this function as well. This can cause the return value of the function to return an event issue of a different project which is why this is an opt-in."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Issue ID",
    "name": "issueId",
    "type": "string",
    "default": "",
    "description": "ID of issue to get",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Assigned To",
        "name": "assignedTo",
        "type": "string",
        "default": "",
        "description": "The actor ID (or username) of the user or team that should be assigned to this issue"
      },
      {
        "displayName": "Has Seen",
        "name": "hasSeen",
        "type": "boolean",
        "default": true,
        "description": "Whether this API call is invoked with a user context this allows changing of the flag that indicates if the user has seen the event"
      },
      {
        "displayName": "Is Bookmarked",
        "name": "isBookmarked",
        "type": "boolean",
        "default": true,
        "description": "Whether this API call is invoked with a user context this allows changing of the bookmark flag"
      },
      {
        "displayName": "Is Public",
        "name": "isPublic",
        "type": "boolean",
        "default": true,
        "description": "Whether to set the issue to public or private"
      },
      {
        "displayName": "Is Subscribed",
        "name": "isSubscribed",
        "type": "boolean",
        "default": true
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "default": "",
        "description": "The new status for the issue",
        "options": [
          {
            "name": "Ignored",
            "value": "ignored"
          },
          {
            "name": "Resolved",
            "value": "resolved"
          },
          {
            "name": "Resolved Next Release",
            "value": "resolvedInNextRelease"
          },
          {
            "name": "Unresolved",
            "value": "unresolved"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "issue"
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
        "name": "Create",
        "value": "create",
        "description": "Create an organization",
        "action": "Create an organization"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get organization by slug",
        "action": "Get an organization"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many organizations",
        "action": "Get many organizations"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an organization",
        "action": "Update an organization"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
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
          "organization"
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
          "organization"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Member",
        "name": "member",
        "type": "boolean",
        "default": true,
        "description": "Whether to restrict results to organizations which you have membership"
      },
      {
        "displayName": "Owner",
        "name": "owner",
        "type": "boolean",
        "default": true,
        "description": "Whether to restrict results to organizations which you are the owner"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the team should be created for. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The slug of the organization the team should be created for",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Agree to Terms",
    "name": "agreeTerms",
    "type": "boolean",
    "default": false,
    "description": "Whether you agree to the applicable terms of service and privacy policy of Sentry.io",
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
        ],
        "operation": [
          "create"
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
        "displayName": "Slug",
        "name": "slug",
        "type": "string",
        "default": "",
        "description": "The unique URL slug for this organization. If this is not provided a slug is automatically generated based on the name."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Slug Name or ID",
    "name": "organization_slug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization to update. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The new name of the organization"
      },
      {
        "displayName": "Slug",
        "name": "slug",
        "type": "string",
        "default": "",
        "description": "The new URL slug for this organization"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "organization"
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
        "name": "Create",
        "value": "create",
        "description": "Create a new project",
        "action": "Create a project"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a project",
        "action": "Delete a project"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get project by ID",
        "action": "Get a project"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many projects",
        "action": "Get many projects"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a project",
        "action": "Update a project"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the events belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "create",
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Project Slug Name or ID",
    "name": "projectSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the project to retrieve. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getProjects",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  },
  {
    "displayName": "Team Slug Name or ID",
    "name": "teamSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the team to create a new project for. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The name for the new project",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "create"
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
        "displayName": "Slug",
        "name": "slug",
        "type": "string",
        "default": "",
        "description": "Optionally a slug for the new project. If it’s not provided a slug is generated from the name."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "create"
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
          "getAll"
        ],
        "resource": [
          "project"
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
          "project"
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
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the project belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Project Slug Name or ID",
    "name": "projectSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the project to update. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getProjects",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Bookmarked",
        "name": "isBookmarked",
        "type": "boolean",
        "default": false,
        "description": "The new platform for the updated project"
      },
      {
        "displayName": "Digests Maximum Delay",
        "name": "digestsMaxDelay",
        "type": "number",
        "default": 1800,
        "description": "Maximum interval to digest alerts"
      },
      {
        "displayName": "Digests Minimun Delay",
        "name": "digestsMinDelay",
        "type": "number",
        "default": 60,
        "description": "Minium interval to digest alerts"
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The new name for the updated project"
      },
      {
        "displayName": "Slug",
        "name": "slug",
        "type": "string",
        "default": "",
        "description": "The new slug for the updated project"
      },
      {
        "displayName": "Team",
        "name": "team",
        "type": "string",
        "default": "",
        "description": "The new team name"
      },
      {
        "displayName": "Platform",
        "name": "platform",
        "type": "string",
        "default": "",
        "description": "The new platform for the updated project"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the project belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Project Slug Name or ID",
    "name": "projectSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the project to delete. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "project"
        ],
        "operation": [
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getProjects",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a release",
        "action": "Create a release"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a release",
        "action": "Delete a release"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get release by version identifier",
        "action": "Get a release by version ID"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many releases",
        "action": "Get many releases"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a release",
        "action": "Update a release"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the releases belong to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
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
          "getAll"
        ],
        "resource": [
          "release"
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
          "release"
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
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Query",
        "name": "query",
        "type": "string",
        "default": "",
        "description": "This parameter can be used to create a “starts with” filter for the version"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the release belongs to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "get",
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Version",
    "name": "version",
    "type": "string",
    "default": "",
    "description": "The version identifier of the release",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "get",
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the release belongs to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Version",
    "name": "version",
    "type": "string",
    "default": "",
    "description": "A version identifier for this release. Can be a version number, a commit hash etc.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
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
    "description": "A URL that points to the release. This can be the path to an online interface to the sourcecode for instance.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Project Names or IDs",
    "name": "projects",
    "type": "multiOptions",
    "default": [],
    "description": "A list of project slugs that are involved in this release. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getProjects"
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Date Released",
        "name": "dateReleased",
        "type": "dateTime",
        "default": "",
        "description": "An optional date that indicates when the release went live. If not provided the current time is assumed."
      },
      {
        "displayName": "Commits",
        "name": "commits",
        "description": "An optional list of commit data to be associated with the release",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "commitProperties",
            "displayName": "Commit Properties",
            "values": [
              {
                "displayName": "ID",
                "name": "id",
                "type": "string",
                "default": "",
                "description": "The sha of the commit",
                "required": true
              },
              {
                "displayName": "Author Email",
                "name": "authorEmail",
                "type": "string",
                "default": "",
                "description": "Authors email"
              },
              {
                "displayName": "Author Name",
                "name": "authorName",
                "type": "string",
                "default": "",
                "description": "Name of author"
              },
              {
                "displayName": "Message",
                "name": "message",
                "type": "string",
                "default": "",
                "description": "Message of commit"
              },
              {
                "displayName": "Patch Set",
                "name": "patchSet",
                "description": "A list of the files that have been changed in the commit. Specifying the patch_set is necessary to power suspect commits and suggested assignees.",
                "type": "fixedCollection",
                "typeOptions": {
                  "multipleValues": true
                },
                "default": {},
                "options": [
                  {
                    "name": "patchSetProperties",
                    "displayName": "Patch Set Properties",
                    "values": [
                      {
                        "displayName": "Path",
                        "name": "path",
                        "type": "string",
                        "default": "",
                        "description": "The path to the file. Both forward and backward slashes are supported.",
                        "required": true
                      },
                      {
                        "displayName": "Type",
                        "name": "type",
                        "type": "options",
                        "default": "",
                        "description": "The types of changes that happened in that commit",
                        "options": [
                          {
                            "name": "Add",
                            "value": "add"
                          },
                          {
                            "name": "Modify",
                            "value": "modify"
                          },
                          {
                            "name": "Delete",
                            "value": "delete"
                          }
                        ]
                      }
                    ]
                  }
                ]
              },
              {
                "displayName": "Repository",
                "name": "repository",
                "type": "string",
                "default": "",
                "description": "Repository name"
              },
              {
                "displayName": "Timestamp",
                "name": "timestamp",
                "type": "dateTime",
                "default": "",
                "description": "Timestamp of commit"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Refs",
        "name": "refs",
        "description": "An optional way to indicate the start and end commits for each repository included in a release",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "refProperties",
            "displayName": "Ref Properties",
            "values": [
              {
                "displayName": "Commit",
                "name": "commit",
                "type": "string",
                "default": "",
                "description": "The head sha of the commit",
                "required": true
              },
              {
                "displayName": "Repository",
                "name": "repository",
                "type": "string",
                "default": "",
                "description": "Repository name",
                "required": true
              },
              {
                "displayName": "Previous Commit",
                "name": "previousCommit",
                "type": "string",
                "default": "",
                "description": "The sha of the HEAD of the previous release"
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the release belongs to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Version",
    "name": "version",
    "type": "string",
    "default": "",
    "description": "A version identifier for this release. Can be a version number, a commit hash etc.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "release"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Commits",
        "name": "commits",
        "description": "An optional list of commit data to be associated with the release",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "commitProperties",
            "displayName": "Commit Properties",
            "values": [
              {
                "displayName": "ID",
                "name": "id",
                "type": "string",
                "default": "",
                "description": "The sha of the commit",
                "required": true
              },
              {
                "displayName": "Author Email",
                "name": "authorEmail",
                "type": "string",
                "default": "",
                "description": "Authors email"
              },
              {
                "displayName": "Author Name",
                "name": "authorName",
                "type": "string",
                "default": "",
                "description": "Name of author"
              },
              {
                "displayName": "Message",
                "name": "message",
                "type": "string",
                "default": "",
                "description": "Message of commit"
              },
              {
                "displayName": "Patch Set",
                "name": "patchSet",
                "description": "A list of the files that have been changed in the commit. Specifying the patch_set is necessary to power suspect commits and suggested assignees.",
                "type": "fixedCollection",
                "typeOptions": {
                  "multipleValues": true
                },
                "default": {},
                "options": [
                  {
                    "name": "patchSetProperties",
                    "displayName": "Patch Set Properties",
                    "values": [
                      {
                        "displayName": "Path",
                        "name": "path",
                        "type": "string",
                        "default": "",
                        "description": "The path to the file. Both forward and backward slashes are supported.",
                        "required": true
                      },
                      {
                        "displayName": "Type",
                        "name": "type",
                        "type": "options",
                        "default": "",
                        "description": "The types of changes that happened in that commit",
                        "options": [
                          {
                            "name": "Add",
                            "value": "add"
                          },
                          {
                            "name": "Modify",
                            "value": "modify"
                          },
                          {
                            "name": "Delete",
                            "value": "delete"
                          }
                        ]
                      }
                    ]
                  }
                ]
              },
              {
                "displayName": "Repository",
                "name": "repository",
                "type": "string",
                "default": "",
                "description": "Repository name"
              },
              {
                "displayName": "Timestamp",
                "name": "timestamp",
                "type": "dateTime",
                "default": "",
                "description": "Timestamp of commit"
              }
            ]
          }
        ]
      },
      {
        "displayName": "Date Released",
        "name": "dateReleased",
        "type": "dateTime",
        "default": "",
        "description": "An optional date that indicates when the release went live. If not provided the current time is assumed."
      },
      {
        "displayName": "Ref",
        "name": "ref",
        "type": "string",
        "default": "",
        "description": "A URL that points to the release. This can be the path to an online interface to the sourcecode for instance."
      },
      {
        "displayName": "Refs",
        "name": "refs",
        "description": "An optional way to indicate the start and end commits for each repository included in a release",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": true
        },
        "default": {},
        "options": [
          {
            "name": "refProperties",
            "displayName": "Ref Properties",
            "values": [
              {
                "displayName": "Commit",
                "name": "commit",
                "type": "string",
                "default": "",
                "description": "The head sha of the commit",
                "required": true
              },
              {
                "displayName": "Repository",
                "name": "repository",
                "type": "string",
                "default": "",
                "description": "Repository name",
                "required": true
              },
              {
                "displayName": "Previous Commit",
                "name": "previousCommit",
                "type": "string",
                "default": "",
                "description": "The sha of the HEAD of the previous release"
              }
            ]
          }
        ]
      },
      {
        "displayName": "URL",
        "name": "url",
        "type": "string",
        "default": "",
        "description": "A URL that points to the release. This can be the path to an online interface to the sourcecode for instance."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "release"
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
        "name": "Create",
        "value": "create",
        "description": "Create a new team",
        "action": "Create a team"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a team",
        "action": "Delete a team"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get team by slug",
        "action": "Get a team"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many teams",
        "action": "Get many teams"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a team",
        "action": "Update a team"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization for which the teams should be listed. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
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
          "getAll"
        ],
        "resource": [
          "team"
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
          "team"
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
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the team belongs to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Team Slug Name or ID",
    "name": "teamSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the team to get. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "get"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the team belongs to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The name of the team",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "create"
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
        "displayName": "Slug",
        "name": "slug",
        "type": "string",
        "default": "",
        "description": "The optional slug for this team. If not provided it will be auto generated from the name."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the team belongs to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Team Slug Name or ID",
    "name": "teamSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the team to update. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The new name of the team"
      },
      {
        "displayName": "Slug",
        "name": "slug",
        "type": "string",
        "default": "",
        "description": "The new slug of the team. Must be unique and available."
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Organization Slug Name or ID",
    "name": "organizationSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the organization the team belongs to. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getOrganizations"
    }
  },
  {
    "displayName": "Team Slug Name or ID",
    "name": "teamSlug",
    "type": "options",
    "default": "",
    "description": "The slug of the team to delete. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "team"
        ],
        "operation": [
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTeams",
      "loadOptionsDependsOn": [
        "organizationSlug"
      ]
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get event by ID"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many events"
  }
]', '[
  {
    "name": "sentryIoOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "oAuth2"
        ],
        "sentryVersion": [
          "cloud"
        ]
      }
    }
  },
  {
    "name": "sentryIoApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "accessToken"
        ],
        "sentryVersion": [
          "cloud"
        ]
      }
    }
  },
  {
    "name": "sentryIoServerApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "accessToken"
        ],
        "sentryVersion": [
          "server"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383154);
