-- Node Data Import for Cloudflare D1 (Part 28/525)
-- Generated: 2025-10-03T05:06:09.062Z
-- Nodes 28-28 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsElb', 'n8n-nodes-base', 'AWS ELB', 'Sends data to AWS ELB API', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "loadBalancer",
    "options": [
      {
        "name": "Listener Certificate",
        "value": "listenerCertificate"
      },
      {
        "name": "Load Balancer",
        "value": "loadBalancer"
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
        "description": "Create a load balancer",
        "action": "Create a load balancer"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a load balancer",
        "action": "Delete a load balancer"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a load balancer",
        "action": "Get a load balancer"
      },
      {
        "name": "Get Many",
        "value": "getMany",
        "description": "Get many load balancers",
        "action": "Get many load balancers"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "IP Address Type",
    "name": "ipAddressType",
    "type": "options",
    "default": "ipv4",
    "description": "The type of IP addresses used by the subnets for your load balancer",
    "options": [
      {
        "name": "Ipv4",
        "value": "ipv4"
      },
      {
        "name": "Dualstack",
        "value": "dualstack"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "This name must be unique per region per account, can have a maximum of 32 characters",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Schema",
    "name": "schema",
    "type": "options",
    "default": "internet-facing",
    "options": [
      {
        "name": "Internal",
        "value": "internal"
      },
      {
        "name": "Internet Facing",
        "value": "internet-facing"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "application",
    "options": [
      {
        "name": "Application",
        "value": "application"
      },
      {
        "name": "Network",
        "value": "network"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Subnet ID Names or IDs",
    "name": "subnets",
    "type": "multiOptions",
    "default": [],
    "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getSubnets"
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Security Group IDs",
        "name": "securityGroups",
        "type": "multiOptions",
        "description": "Choose from the list, or specify IDs using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
        "typeOptions": {
          "loadOptionsMethod": "getSecurityGroups"
        },
        "default": []
      },
      {
        "displayName": "Tags",
        "name": "tagsUi",
        "placeholder": "Add Tag",
        "type": "fixedCollection",
        "default": {},
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "name": "tagValues",
            "displayName": "Tag",
            "values": [
              {
                "displayName": "Key",
                "name": "key",
                "type": "string",
                "default": "",
                "description": "The key of the tag"
              },
              {
                "displayName": "Value",
                "name": "value",
                "type": "string",
                "default": "",
                "description": "The value of the tag"
              }
            ]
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
          "loadBalancer"
        ]
      }
    }
  },
  {
    "displayName": "Load Balancer ARN",
    "name": "loadBalancerId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ],
        "operation": [
          "get"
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
          "loadBalancer"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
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
      "maxValue": 400,
      "minValue": 1
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Names",
        "name": "names",
        "type": "string",
        "default": "",
        "description": "The names of the load balancers. Multiples can be defined separated by comma."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getMany"
        ],
        "resource": [
          "loadBalancer"
        ],
        "returnAll": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Load Balancer ARN",
    "name": "loadBalancerId",
    "type": "string",
    "default": "",
    "description": "ID of loadBalancer to delete",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "loadBalancer"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "add",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Add the specified SSL server certificate to the certificate list for the specified HTTPS or TLS listener",
        "action": "Add a listener certificate"
      },
      {
        "name": "Get Many",
        "value": "getMany",
        "description": "Get many listener certificates",
        "action": "Get many listener certificates"
      },
      {
        "name": "Remove",
        "value": "remove",
        "description": "Remove the specified certificate from the certificate list for the specified HTTPS or TLS listener",
        "action": "Remove a listener certificate"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Load Balancer ARN Name or ID",
    "name": "loadBalancerId",
    "type": "options",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLoadBalancers"
    }
  },
  {
    "displayName": "Listener ARN Name or ID",
    "name": "listenerId",
    "type": "options",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "add"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLoadBalancerListeners",
      "loadOptionsDependsOn": [
        "loadBalancerId"
      ]
    }
  },
  {
    "displayName": "Certificate ARN",
    "name": "certificateId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "add"
        ]
      }
    }
  },
  {
    "displayName": "Load Balancer ARN Name or ID",
    "name": "loadBalancerId",
    "type": "options",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "getMany"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLoadBalancers"
    }
  },
  {
    "displayName": "Listener ARN Name or ID",
    "name": "listenerId",
    "type": "options",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "getMany"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLoadBalancerListeners",
      "loadOptionsDependsOn": [
        "loadBalancerId"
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
        "resource": [
          "listenerCertificate"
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
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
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
      "maxValue": 400,
      "minValue": 1
    }
  },
  {
    "displayName": "Load Balancer ARN Name or ID",
    "name": "loadBalancerId",
    "type": "options",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "remove"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLoadBalancers"
    }
  },
  {
    "displayName": "Listener ARN Name or ID",
    "name": "listenerId",
    "type": "options",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "remove"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getLoadBalancerListeners",
      "loadOptionsDependsOn": [
        "loadBalancerId"
      ]
    }
  },
  {
    "displayName": "Certificate ARN",
    "name": "certificateId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for a particular loadBalancer",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "listenerCertificate"
        ],
        "operation": [
          "remove"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a load balancer"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a load balancer"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a load balancer"
  },
  {
    "operation": "getMany",
    "name": "Get Many",
    "description": "Get many load balancers"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
