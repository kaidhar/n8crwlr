-- Node Data Import for Cloudflare D1 (Part 204/525)
-- Generated: 2025-10-03T05:06:10.131Z
-- Nodes 204-204 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.ldap', 'n8n-nodes-base', 'Ldap', 'Interact with LDAP servers', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "search",
    "options": [
      {
        "name": "Compare",
        "value": "compare",
        "description": "Compare an attribute",
        "action": "Compare an attribute"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new entry",
        "action": "Create a new entry"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete an entry",
        "action": "Delete an entry"
      },
      {
        "name": "Rename",
        "value": "rename",
        "description": "Rename the DN of an existing entry",
        "action": "Rename the DN of an existing entry"
      },
      {
        "name": "Search",
        "value": "search",
        "description": "Search LDAP",
        "action": "Search LDAP"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update attributes",
        "action": "Update attributes"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Debug",
    "name": "nodeDebug",
    "type": "boolean",
    "default": false,
    "noDataExpression": true
  },
  {
    "displayName": "DN",
    "name": "dn",
    "type": "string",
    "default": "",
    "description": "The distinguished name of the entry to compare",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "compare"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": false
    }
  },
  {
    "displayName": "DN",
    "name": "dn",
    "type": "string",
    "default": "",
    "description": "The distinguished name of the entry to create",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": false
    }
  },
  {
    "displayName": "DN",
    "name": "dn",
    "type": "string",
    "default": "",
    "description": "The distinguished name of the entry to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "delete"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": false
    }
  },
  {
    "displayName": "DN",
    "name": "dn",
    "type": "string",
    "default": "",
    "description": "The distinguished name of the entry to rename",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "rename"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": false
    }
  },
  {
    "displayName": "DN",
    "name": "dn",
    "type": "string",
    "default": "",
    "description": "The distinguished name of the entry to modify",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "modify"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": false
    }
  },
  {
    "displayName": "DN",
    "name": "dn",
    "type": "string",
    "default": "",
    "description": "The distinguished name of the entry to update",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "alwaysOpenEditWindow": false
    }
  },
  {
    "displayName": "Attribute ID",
    "name": "id",
    "type": "options",
    "default": [],
    "description": "The ID of the attribute to compare",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "compare"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getAttributesForDn"
    }
  },
  {
    "displayName": "Value",
    "name": "value",
    "type": "string",
    "default": "",
    "description": "The value to compare",
    "displayOptions": {
      "show": {
        "operation": [
          "compare"
        ]
      }
    }
  },
  {
    "displayName": "New DN",
    "name": "targetDn",
    "type": "string",
    "default": "",
    "description": "The new distinguished name for the entry",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "rename"
        ]
      }
    }
  },
  {
    "displayName": "Attributes",
    "name": "attributes",
    "type": "fixedCollection",
    "default": {},
    "description": "Attributes to add to the entry",
    "options": [
      {
        "name": "attribute",
        "displayName": "Attribute",
        "values": [
          {
            "displayName": "Attribute ID",
            "name": "id",
            "type": "string",
            "default": "",
            "description": "The ID of the attribute to add",
            "required": true
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value of the attribute to set"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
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
    "displayName": "Update Attributes",
    "name": "attributes",
    "type": "fixedCollection",
    "default": {},
    "description": "Update entry attributes",
    "options": [
      {
        "name": "add",
        "displayName": "Add",
        "values": [
          {
            "displayName": "Attribute ID",
            "name": "id",
            "type": "string",
            "default": "",
            "description": "The ID of the attribute to add",
            "required": true
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value of the attribute to set"
          }
        ]
      },
      {
        "name": "replace",
        "displayName": "Replace",
        "values": [
          {
            "displayName": "Attribute ID",
            "name": "id",
            "type": "string",
            "default": "",
            "description": "The ID of the attribute to replace",
            "required": true
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value of the attribute to replace"
          }
        ]
      },
      {
        "name": "delete",
        "displayName": "Remove",
        "values": [
          {
            "displayName": "Attribute ID",
            "name": "id",
            "type": "string",
            "default": "",
            "description": "The ID of the attribute to remove",
            "required": true
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": "",
            "description": "Value of the attribute to remove"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "sortable": true
    }
  },
  {
    "displayName": "Base DN",
    "name": "baseDN",
    "type": "string",
    "default": "",
    "description": "The distinguished name of the subtree to search in",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ]
      }
    }
  },
  {
    "displayName": "Search For",
    "name": "searchFor",
    "type": "options",
    "default": [],
    "description": "Directory object class to search for",
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getObjectClasses"
    }
  },
  {
    "displayName": "Custom Filter",
    "name": "customFilter",
    "type": "string",
    "default": "(objectclass=*)",
    "description": "Custom LDAP filter. Escape these chars * ( ) \\ with a backslash \"\\\".",
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ],
        "searchFor": [
          "custom"
        ]
      }
    }
  },
  {
    "displayName": "Attribute",
    "name": "attribute",
    "type": "options",
    "default": [],
    "description": "Attribute to search for",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ]
      },
      "hide": {
        "searchFor": [
          "custom"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getAttributes"
    }
  },
  {
    "displayName": "Search Text",
    "name": "searchText",
    "type": "string",
    "default": "",
    "description": "Text to search for, Use * for a wildcard",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ]
      },
      "hide": {
        "searchFor": [
          "custom"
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
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Attribute Names or IDs",
        "name": "attributes",
        "type": "multiOptions",
        "typeOptions": {
          "loadOptionsMethod": "getAttributes"
        },
        "default": [],
        "description": "Comma-separated list of attributes to return. Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      },
      {
        "displayName": "Page Size",
        "name": "pageSize",
        "type": "number",
        "default": 1000,
        "typeOptions": {
          "minValue": 0
        },
        "description": "Maximum number of results to request at one time. Set to 0 to disable paging."
      },
      {
        "displayName": "Scope",
        "name": "scope",
        "default": "sub",
        "description": "The set of entries at or below the BaseDN that may be considered potential matches",
        "type": "options",
        "options": [
          {
            "name": "Base Object",
            "value": "base"
          },
          {
            "name": "Single Level",
            "value": "one"
          },
          {
            "name": "Whole Subtree",
            "value": "sub"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "search"
        ]
      }
    }
  }
]', '[
  {
    "operation": "compare",
    "name": "Compare",
    "description": "Compare an attribute"
  },
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new entry"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete an entry"
  },
  {
    "operation": "rename",
    "name": "Rename",
    "description": "Rename the DN of an existing entry"
  },
  {
    "operation": "search",
    "name": "Search",
    "description": "Search LDAP"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update attributes"
  }
]', '[
  {
    "name": "ldap",
    "required": true,
    "testedBy": "ldapConnectionTest"
  }
]', '[
  "main"
]', NULL, 1759383152);
