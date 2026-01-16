-- Node Data Import for Cloudflare D1 (Part 244/525)
-- Generated: 2025-10-03T05:06:10.366Z
-- Nodes 244-244 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.microsoftSharePoint', 'n8n-nodes-base', 'Microsoft SharePoint', 'Interact with Microsoft SharePoint API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "file",
    "options": [
      {
        "name": "File",
        "value": "file"
      },
      {
        "name": "Item",
        "value": "item"
      },
      {
        "name": "List",
        "value": "list"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "download",
    "options": [
      {
        "name": "Download",
        "value": "download",
        "description": "Download a file",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/sites/{{ $parameter[\"site\"] }}/drive/items/{{ $parameter[\"file\"] }}/content",
            "json": false,
            "encoding": "arraybuffer"
          },
          "output": {
            "postReceive": [
              null,
              null
            ]
          }
        },
        "action": "Download file"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update a file",
        "routing": {
          "request": {
            "method": "PATCH",
            "url": "=/sites/{{ $parameter[\"site\"] }}/drive/items/{{ $parameter[\"file\"] }}"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Update file"
      },
      {
        "name": "Upload",
        "value": "upload",
        "description": "Upload an existing file",
        "routing": {
          "request": {
            "method": "PUT",
            "url": "=/sites/{{ $parameter[\"site\"] }}/drive/items/{{ $parameter[\"folder\"] }}:/{{ $parameter[\"fileName\"] }}:/content"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Upload file"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve folders from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "download"
        ]
      }
    }
  },
  {
    "displayName": "Parent Folder",
    "name": "folder",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the folder to download the file from",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "download"
        ]
      }
    }
  },
  {
    "displayName": "File",
    "name": "file",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the file to download",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "folder": [
          ""
        ]
      },
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "download"
        ]
      }
    }
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve folders from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Parent Folder",
    "name": "folder",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the folder to update the file in",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "File",
    "name": "file",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the file to update",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "folder": [
          ""
        ]
      },
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Updated File Name",
    "name": "fileName",
    "type": "string",
    "default": "",
    "description": "If not specified, the original file name will be used",
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Change File Content",
    "name": "changeFileContent",
    "type": "boolean",
    "default": false,
    "description": "Whether to update the file contents",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Updated File Contents",
    "name": "fileContents",
    "type": "string",
    "default": "",
    "description": "Find the name of input field containing the binary data to update the file with in the Input panel on the left, in the Binary tab",
    "required": true,
    "displayOptions": {
      "show": {
        "changeFileContent": [
          true
        ],
        "resource": [
          "file"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve folders from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "Parent Folder",
    "name": "folder",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the folder to upload the file to",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "File Name",
    "name": "fileName",
    "type": "string",
    "default": "",
    "description": "The name of the file being uploaded",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "File Contents",
    "name": "fileContents",
    "type": "string",
    "default": "",
    "description": "Find the name of input field containing the binary data to upload in the Input panel on the left, in the Binary tab",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create an item in an existing list",
        "routing": {
          "request": {
            "method": "POST",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists/{{ $parameter[\"list\"] }}/items"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Create item in a list"
      },
      {
        "name": "Create or Update",
        "value": "upsert",
        "description": "Create a new item, or update the current one if it already exists (upsert)",
        "routing": {
          "request": {
            "method": "POST",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists/{{ $parameter[\"list\"] }}/items"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Create or update item (upsert)"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete an item from a list",
        "routing": {
          "request": {
            "method": "DELETE",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists/{{ $parameter[\"list\"] }}/items/{{ $parameter[\"item\"] }}"
          },
          "output": {
            "postReceive": [
              null,
              {
                "type": "set",
                "properties": {
                  "value": "={{ { \"deleted\": true } }}"
                }
              }
            ]
          }
        },
        "action": "Delete an item"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve an item from a list",
        "routing": {
          "request": {
            "ignoreHttpStatusErrors": true,
            "method": "GET",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists/{{ $parameter[\"list\"] }}/items/{{ $parameter[\"item\"] }}"
          },
          "output": {
            "postReceive": [
              null,
              null
            ]
          }
        },
        "action": "Get an item"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get specific items in a list or list many items",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists/{{ $parameter[\"list\"] }}/items"
          },
          "output": {
            "postReceive": [
              null,
              {
                "type": "rootProperty",
                "properties": {
                  "property": "value"
                }
              },
              null
            ]
          }
        },
        "action": "Get many items"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an item in an existing list",
        "routing": {
          "request": {
            "method": "PATCH",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists/{{ $parameter[\"list\"] }}/items"
          },
          "output": {
            "postReceive": [
              null
            ]
          }
        },
        "action": "Update item in a list"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the list you want to create an item in",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Due to API restrictions, the following column types cannot be updated: Hyperlink, Location, Metadata",
    "name": "noticeUnsupportedFields",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "site.value",
        "list.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "add",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the list you want to delete an item in",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Item",
    "name": "item",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the item you want to delete",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the list you want to retrieve an item from",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Item",
    "name": "item",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the item you want to get",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the list you want to search for items in",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Filter by Formula",
    "name": "filter",
    "type": "string",
    "default": "",
    "description": "The formula will be evaluated for each record. <a href=\"https://learn.microsoft.com/en-us/graph/filter-query-parameter\">More info</a>.",
    "displayOptions": {
      "show": {
        "resource": [
          "item"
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
          "item"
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "returnAll": [
          false
        ],
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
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
        "displayName": "Fields",
        "name": "fields",
        "default": [],
        "description": "The fields you want to include in the output",
        "displayOptions": {
          "hide": {
            "/simplify": [
              true
            ]
          }
        },
        "options": [
          {
            "name": "Content Type",
            "value": "contentType"
          },
          {
            "name": "Created At",
            "value": "createdDateTime"
          },
          {
            "name": "Created By",
            "value": "createdBy"
          },
          {
            "name": "Fields",
            "value": "fields"
          },
          {
            "name": "ID",
            "value": "id"
          },
          {
            "name": "Last Modified At",
            "value": "lastModifiedDateTime"
          },
          {
            "name": "Last Modified By",
            "value": "lastModifiedBy"
          },
          {
            "name": "Parent Reference",
            "value": "parentReference"
          },
          {
            "name": "Web URL",
            "value": "webUrl"
          }
        ],
        "routing": {
          "send": {
            "preSend": [
              null
            ]
          }
        },
        "type": "multiOptions"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the list you want to update an item in",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Due to API restrictions, the following column types cannot be updated: Hyperlink, Location, Metadata",
    "name": "noticeUnsupportedFields",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "update"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "site.value",
        "list.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "update",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "upsert"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the list you want to create or update an item in",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "upsert"
        ]
      }
    }
  },
  {
    "displayName": "Due to API restrictions, the following column types cannot be updated: Hyperlink, Location, Metadata",
    "name": "noticeUnsupportedFields",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "upsert"
        ]
      }
    }
  },
  {
    "displayName": "Columns",
    "name": "columns",
    "type": "resourceMapper",
    "default": {
      "mappingMode": "defineBelow",
      "value": null
    },
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ],
        "list": [
          ""
        ]
      },
      "show": {
        "resource": [
          "item"
        ],
        "operation": [
          "upsert"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsDependsOn": [
        "site.value",
        "list.value"
      ],
      "resourceMapper": {
        "resourceMapperMethod": "getMappingColumns",
        "mode": "upsert",
        "fieldWords": {
          "singular": "column",
          "plural": "columns"
        },
        "addAllFields": true,
        "multiKeyMatch": false
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve details of a single list",
        "routing": {
          "request": {
            "ignoreHttpStatusErrors": true,
            "method": "GET",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists/{{ $parameter[\"list\"] }}"
          },
          "output": {
            "postReceive": [
              null,
              null
            ]
          }
        },
        "action": "Get list"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Retrieve a list of lists",
        "routing": {
          "request": {
            "method": "GET",
            "url": "=/sites/{{ $parameter[\"site\"] }}/lists"
          },
          "output": {
            "postReceive": [
              null,
              {
                "type": "rootProperty",
                "properties": {
                  "property": "value"
                }
              },
              null
            ]
          }
        },
        "action": "Get many lists"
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
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "list"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "List",
    "name": "list",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the list you want to retrieve",
    "required": true,
    "displayOptions": {
      "hide": {
        "site": [
          ""
        ]
      },
      "show": {
        "resource": [
          "list"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "displayOptions": {
      "show": {
        "resource": [
          "list"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Site",
    "name": "site",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "description": "Select the site to retrieve lists from",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "list"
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
          "list"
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "returnAll": [
          false
        ],
        "resource": [
          "list"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Simplify",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "displayOptions": {
      "show": {
        "resource": [
          "list"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  }
]', '[
  {
    "operation": "download",
    "name": "Download",
    "description": "Download a file"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update a file"
  },
  {
    "operation": "upload",
    "name": "Upload",
    "description": "Upload an existing file"
  }
]', '[
  {
    "name": "microsoftSharePointOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
