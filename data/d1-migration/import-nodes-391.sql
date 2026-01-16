-- Node Data Import for Cloudflare D1 (Part 391/525)
-- Generated: 2025-10-03T05:06:11.369Z
-- Nodes 391-391 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.unleashedSoftware', 'n8n-nodes-base', 'Unleashed Software', 'Consume Unleashed Software API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "salesOrder",
    "options": [
      {
        "name": "Sales Order",
        "value": "salesOrder"
      },
      {
        "name": "Stock On Hand",
        "value": "stockOnHand"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many sales orders",
        "action": "Get many sales orders"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "salesOrder"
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
          "salesOrder"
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
          "salesOrder"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 1000
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Customer ID",
        "name": "customerId",
        "type": "string",
        "default": "",
        "placeholder": "XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX",
        "description": "Only returns orders for a specified Customer GUID. The CustomerId can be specified as a list of comma-separated GUIDs."
      },
      {
        "displayName": "Customer Code",
        "name": "customerCode",
        "type": "string",
        "default": "",
        "description": "Returns orders that start with the specific customer code"
      },
      {
        "displayName": "End Date",
        "name": "endDate",
        "type": "dateTime",
        "default": "",
        "description": "Returns orders with order date before the specified date. UTC."
      },
      {
        "displayName": "Modified Since",
        "name": "modifiedSince",
        "type": "dateTime",
        "default": "",
        "description": "Returns orders created or edited after a specified date, must be UTC format"
      },
      {
        "displayName": "Order Number",
        "name": "orderNumber",
        "type": "string",
        "default": "",
        "description": "Returns a single order with the specified order number. If set, it overrides all other filters."
      },
      {
        "displayName": "Order Status",
        "name": "orderStatus",
        "type": "multiOptions",
        "options": [
          {
            "name": "Backordered",
            "value": "Backordered"
          },
          {
            "name": "Completed",
            "value": "Completed"
          },
          {
            "name": "Deleted",
            "value": "Deleted"
          },
          {
            "name": "Parked",
            "value": "Parked"
          },
          {
            "name": "Placed",
            "value": "Placed"
          }
        ],
        "default": [],
        "description": "Returns orders with the specified status. If no orderStatus filter is specified, then we exclude \"Deleted\" by default."
      },
      {
        "displayName": "Start Date",
        "name": "startDate",
        "type": "dateTime",
        "default": "",
        "description": "Returns orders with order date after the specified date. UTC."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "salesOrder"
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
        "description": "Get a stock on hand",
        "action": "Get a stock on hand"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many stocks on hand",
        "action": "Get many stocks on hand"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "stockOnHand"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Product ID",
    "name": "productId",
    "type": "string",
    "default": "",
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "stockOnHand"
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
          "stockOnHand"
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
          "stockOnHand"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 1000
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "As at Date",
        "name": "asAtDate",
        "type": "dateTime",
        "default": "",
        "description": "Returns the stock on hand for a specific date"
      },
      {
        "displayName": "Is Assembled",
        "name": "IsAssembled",
        "type": "boolean",
        "default": false,
        "description": "Whether the AvailableQty will also include the quantity that can be assembled"
      },
      {
        "displayName": "Modified Since",
        "name": "modifiedSince",
        "type": "dateTime",
        "default": "",
        "description": "Returns stock on hand values modified after a specific date"
      },
      {
        "displayName": "Order By",
        "name": "orderBy",
        "type": "string",
        "default": "",
        "description": "Orders the list by a specific column, by default the list is ordered by productCode"
      },
      {
        "displayName": "Product ID",
        "name": "productId",
        "type": "string",
        "default": "",
        "description": "Returns products with the specific Product Guid. You can enter multiple product IDs separated by commas."
      },
      {
        "displayName": "Warehouse Code",
        "name": "warehouseCode",
        "type": "string",
        "default": "",
        "description": "Returns stock on hand for a specific warehouse code"
      },
      {
        "displayName": "Warehouse Name",
        "name": "warehouseName",
        "type": "string",
        "default": "",
        "description": "Returns stock on hand for a specific warehouse name"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "resource": [
          "stockOnHand"
        ]
      }
    }
  }
]', '[
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many sales orders"
  }
]', '[
  {
    "name": "unleashedSoftwareApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
