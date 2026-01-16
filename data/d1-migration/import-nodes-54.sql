-- Node Data Import for Cloudflare D1 (Part 54/525)
-- Generated: 2025-10-03T05:06:09.201Z
-- Nodes 54-54 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.cloudflare', 'n8n-nodes-base', 'Cloudflare', 'Consume Cloudflare API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "zoneCertificate",
    "options": [
      {
        "name": "Zone Certificate",
        "value": "zoneCertificate"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "upload",
    "options": [
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a certificate",
        "action": "Delete a certificate"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a certificate",
        "action": "Get a certificate"
      },
      {
        "name": "Get Many",
        "value": "getMany",
        "description": "Get many certificates",
        "action": "Get many certificates"
      },
      {
        "name": "Upload",
        "value": "upload",
        "description": "Upload a certificate",
        "action": "Upload a certificate"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "zoneCertificate"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Zone Name or ID",
    "name": "zoneId",
    "type": "options",
    "default": "",
    "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "zoneCertificate"
        ],
        "operation": [
          "upload",
          "getMany",
          "get",
          "delete"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getZones"
    }
  },
  {
    "displayName": "Certificate Content",
    "name": "certificate",
    "type": "string",
    "default": "",
    "description": "The zone''s leaf certificate",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "zoneCertificate"
        ],
        "operation": [
          "upload"
        ]
      }
    }
  },
  {
    "displayName": "Private Key",
    "name": "privateKey",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "zoneCertificate"
        ],
        "operation": [
          "upload"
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
          "zoneCertificate"
        ],
        "operation": [
          "getMany"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 25,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "zoneCertificate"
        ],
        "operation": [
          "getMany"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 50
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Active",
            "value": "active"
          },
          {
            "name": "Expired",
            "value": "expired"
          },
          {
            "name": "Deleted",
            "value": "deleted"
          },
          {
            "name": "Pending",
            "value": "pending"
          }
        ],
        "default": "",
        "description": "Status of the zone''s custom SSL"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "zoneCertificate"
        ],
        "operation": [
          "getMany"
        ]
      }
    }
  },
  {
    "displayName": "Certificate ID",
    "name": "certificateId",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "zoneCertificate"
        ],
        "operation": [
          "get",
          "delete"
        ]
      }
    }
  }
]', '[
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a certificate"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a certificate"
  },
  {
    "operation": "getMany",
    "name": "Get Many",
    "description": "Get many certificates"
  },
  {
    "operation": "upload",
    "name": "Upload",
    "description": "Upload a certificate"
  }
]', '[
  {
    "name": "cloudflareApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
