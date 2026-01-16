-- Node Data Import for Cloudflare D1 (Part 202/525)
-- Generated: 2025-10-03T05:06:10.121Z
-- Nodes 202-202 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.koBoToolbox', 'n8n-nodes-base', 'KoBoToolbox', 'Work with KoBoToolbox forms and submissions', 'transform', 'programmatic', 1, 0, 'ai_tool', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "submission",
    "options": [
      {
        "name": "File",
        "value": "file"
      },
      {
        "name": "Form",
        "value": "form"
      },
      {
        "name": "Hook",
        "value": "hook"
      },
      {
        "name": "Submission",
        "value": "submission"
      }
    ],
    "required": true,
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
        "description": "Get a form",
        "action": "Get a form"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many forms",
        "action": "Get many forms"
      },
      {
        "name": "Redeploy",
        "value": "redeploy",
        "description": "Redeploy Current Form Version",
        "action": "Redeploy Current Form Version"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Form ID (e.g. aSAvYreNzVEkrWg5Gdcvg). Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ],
        "operation": [
          "get",
          "redeploy"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "loadForms"
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "form"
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
    "default": 1000,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "form"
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
      "maxValue": 3000
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Sort",
        "name": "sort",
        "type": "fixedCollection",
        "typeOptions": {
          "multipleValues": false
        },
        "default": {},
        "placeholder": "Add Sort",
        "options": [
          {
            "displayName": "Sort",
            "name": "value",
            "values": [
              {
                "displayName": "Descending",
                "name": "descending",
                "type": "boolean",
                "default": true,
                "description": "Whether to sort by descending order"
              },
              {
                "displayName": "Order By",
                "name": "ordering",
                "type": "options",
                "default": "date_modified",
                "options": [
                  {
                    "name": "Asset Type",
                    "value": "asset_type"
                  },
                  {
                    "name": "Date Modified",
                    "value": "date_modified"
                  },
                  {
                    "name": "Name",
                    "value": "name"
                  },
                  {
                    "name": "Owner Username",
                    "value": "owner__username"
                  },
                  {
                    "name": "Subscribers Count",
                    "value": "subscribers_count"
                  }
                ],
                "description": "Field to order by"
              }
            ]
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "form"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Filter",
        "name": "filter",
        "type": "string",
        "default": "asset_type:survey",
        "description": "A text search query based on form data - e.g. \"owner__username:meg AND name__icontains:quixotic\" - see <a href=\"https://github.com/kobotoolbox/kpi#searching\" target=\"_blank\">docs</a> for more details"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "form"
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
    "default": "getAll",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get a single hook definition",
        "action": "Get a hook"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "List many hooks on a form",
        "action": "Get Many hooks"
      },
      {
        "name": "Logs",
        "value": "getLogs",
        "description": "Get hook logs",
        "action": "Get Logs for a hook"
      },
      {
        "name": "Retry All",
        "value": "retryAll",
        "description": "Retry all failed attempts for a given hook",
        "action": "Retry All hooks"
      },
      {
        "name": "Retry One",
        "value": "retryOne",
        "description": "Retry a specific hook",
        "action": "Retry One hook"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Form ID (e.g. aSAvYreNzVEkrWg5Gdcvg). Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
        ],
        "operation": [
          "get",
          "retryOne",
          "retryAll",
          "getLogs",
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "loadForms"
    }
  },
  {
    "displayName": "Hook ID",
    "name": "hookId",
    "type": "string",
    "default": "",
    "description": "Hook ID (starts with h, e.g. hVehywQ2oXPYGHJHKtqth4)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
        ],
        "operation": [
          "get",
          "retryOne",
          "retryAll",
          "getLogs"
        ]
      }
    }
  },
  {
    "displayName": "Hook Log ID",
    "name": "logId",
    "type": "string",
    "default": "",
    "description": "Hook log ID (starts with hl, e.g. hlSbGKaUKzTVNoWEVMYbLHe)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
        ],
        "operation": [
          "retryOne"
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
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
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
    "default": 1000,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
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
      "maxValue": 3000
    }
  },
  {
    "displayName": "Log Status",
    "name": "status",
    "type": "options",
    "default": "",
    "description": "Only retrieve logs with a specific status",
    "options": [
      {
        "name": "All",
        "value": ""
      },
      {
        "name": "Failed",
        "value": "0"
      },
      {
        "name": "Pending",
        "value": "1"
      },
      {
        "name": "Success",
        "value": "2"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
        ],
        "operation": [
          "getLogs"
        ]
      }
    }
  },
  {
    "displayName": "Start Date",
    "name": "startDate",
    "type": "dateTime",
    "default": "",
    "description": "Minimum date for the hook log to retrieve",
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
        ],
        "operation": [
          "getLogs"
        ]
      }
    }
  },
  {
    "displayName": "End Date",
    "name": "endDate",
    "type": "dateTime",
    "default": "",
    "description": "Maximum date for the hook log to retrieve",
    "displayOptions": {
      "show": {
        "resource": [
          "hook"
        ],
        "operation": [
          "getLogs"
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
        "name": "Delete",
        "value": "delete",
        "description": "Delete a single submission",
        "action": "Delete a submission"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a single submission",
        "action": "Get a submission"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many submissions",
        "action": "Get many submissions"
      },
      {
        "name": "Get Validation Status",
        "value": "getValidation",
        "description": "Get the validation status for the submission",
        "action": "Get the validation status for a submission"
      },
      {
        "name": "Update Validation Status",
        "value": "setValidation",
        "description": "Set the validation status of the submission",
        "action": "Update the validation status for a submission"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Form ID (e.g. aSAvYreNzVEkrWg5Gdcvg). Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ],
        "operation": [
          "get",
          "delete",
          "getValidation",
          "setValidation",
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "loadForms"
    }
  },
  {
    "displayName": "Submission ID",
    "name": "submissionId",
    "type": "string",
    "default": "",
    "description": "Submission ID (number, e.g. 245128)",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ],
        "operation": [
          "get",
          "delete",
          "getValidation",
          "setValidation"
        ]
      }
    }
  },
  {
    "displayName": "Validation Status",
    "name": "validationStatus",
    "type": "options",
    "default": "",
    "description": "Desired Validation Status",
    "options": [
      {
        "name": "Approved",
        "value": "validation_status_approved"
      },
      {
        "name": "Not Approved",
        "value": "validation_status_not_approved"
      },
      {
        "name": "On Hold",
        "value": "validation_status_on_hold"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ],
        "operation": [
          "setValidation"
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
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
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
          "submission"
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
      "maxValue": 3000
    }
  },
  {
    "displayName": "Filter",
    "name": "filterType",
    "type": "options",
    "default": "none",
    "options": [
      {
        "name": "None",
        "value": "none"
      },
      {
        "name": "JSON",
        "value": "json"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "See <a href=\"https://github.com/SEL-Columbia/formhub/wiki/Formhub-Access-Points-(API)#api-parameters\" target=\"_blank\">Formhub API docs</a> to creating filters, using the MongoDB JSON format - e.g. {\"_submission_time\":{\"$lt\":\"2021-10-01T01:02:03\"}}",
    "name": "jsonNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ],
        "operation": [
          "getAll"
        ],
        "filterType": [
          "json"
        ]
      }
    }
  },
  {
    "displayName": "Filters (JSON)",
    "name": "filterJson",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ],
        "operation": [
          "getAll"
        ],
        "filterType": [
          "json"
        ]
      }
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Download Attachments",
        "name": "download",
        "type": "boolean",
        "default": false,
        "description": "Whether to download submitted attachments"
      },
      {
        "displayName": "Attachments Naming Scheme",
        "name": "binaryNamingScheme",
        "type": "options",
        "default": "sequence",
        "displayOptions": {
          "show": {
            "download": [
              true
            ]
          }
        },
        "options": [
          {
            "name": "Sequence (e.g. attachment_N)",
            "value": "sequence"
          },
          {
            "name": "Use Original Form Question ID",
            "value": "question"
          }
        ]
      },
      {
        "displayName": "Attachments Prefix",
        "name": "dataPropertyAttachmentsPrefixName",
        "type": "string",
        "displayOptions": {
          "show": {
            "download": [
              true
            ],
            "binaryNamingScheme": [
              "sequence"
            ]
          }
        },
        "default": "attachment_",
        "description": "Prefix for name of the binary property to which to write the attachments. An index starting with 0 will be added. So if name is \"attachment_\" the first attachment is saved to \"attachment_0\""
      },
      {
        "displayName": "Fields to Retrieve",
        "name": "fields",
        "type": "string",
        "default": "",
        "description": "Comma-separated list of fields to retrieve (e.g. _submission_time,_submitted_by). If left blank, all fields are retrieved."
      },
      {
        "displayName": "File Size",
        "name": "version",
        "type": "options",
        "displayOptions": {
          "show": {
            "download": [
              true
            ]
          }
        },
        "default": "download_url",
        "description": "Attachment size to retrieve, if multiple versions are available",
        "options": [
          {
            "name": "Original",
            "value": "download_url"
          },
          {
            "name": "Small",
            "value": "download_small_url"
          },
          {
            "name": "Medium",
            "value": "download_medium_url"
          },
          {
            "name": "Large",
            "value": "download_large_url"
          }
        ]
      },
      {
        "displayName": "Multiselect Mask",
        "name": "selectMask",
        "type": "string",
        "default": "select_*",
        "description": "Comma-separated list of wildcard-style selectors for fields that should be treated as multiselect fields, i.e. parsed as arrays."
      },
      {
        "displayName": "Number Mask",
        "name": "numberMask",
        "type": "string",
        "default": "n_*, f_*",
        "description": "Comma-separated list of wildcard-style selectors for fields that should be treated as numbers"
      },
      {
        "displayName": "Reformat",
        "name": "reformat",
        "type": "boolean",
        "default": false,
        "description": "Whether to apply some reformatting to the submission data, such as parsing GeoJSON coordinates"
      },
      {
        "displayName": "Sort",
        "name": "sort",
        "type": "json",
        "default": "",
        "description": "Sort predicates, in MongoDB JSON format (e.g. {\"_submission_time\":1})"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "submission"
        ],
        "operation": [
          "get",
          "getAll"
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
        "description": "Create a file",
        "action": "Create a file"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete file",
        "action": "Delete a file"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a file content",
        "action": "Get a file content"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many files",
        "action": "Get many files"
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
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Form ID (e.g. aSAvYreNzVEkrWg5Gdcvg). Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "loadForms"
    }
  },
  {
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "description": "Uid of the file (should start with \"af\" e.g. \"afQoJxA4kmKEXVpkH6SYbhb\"",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "delete",
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Property Name",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary property to write the file into",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Download File Content",
    "name": "download",
    "type": "boolean",
    "default": false,
    "description": "Whether to download the file content into a binary property",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "File Upload Mode",
    "name": "fileMode",
    "type": "options",
    "default": "binary",
    "options": [
      {
        "name": "Binary File",
        "value": "binary"
      },
      {
        "name": "URL",
        "value": "url"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Property Name",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary property containing the file to upload. Supported types: image, audio, video, csv, xml, zip.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "create"
        ],
        "fileMode": [
          "binary"
        ]
      }
    }
  },
  {
    "displayName": "File URL",
    "name": "fileUrl",
    "type": "string",
    "default": "",
    "description": "HTTP(s) link to the file to upload",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ],
        "operation": [
          "create"
        ],
        "fileMode": [
          "url"
        ]
      }
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a form"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many forms"
  },
  {
    "operation": "redeploy",
    "name": "Redeploy",
    "description": "Redeploy Current Form Version"
  }
]', '[
  {
    "name": "koBoToolboxApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
