-- Node Data Import for Cloudflare D1 (Part 84/525)
-- Generated: 2025-10-03T05:06:09.358Z
-- Nodes 84-84 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.dhl', 'n8n-nodes-base', 'DHL', 'Consume DHL API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "hidden",
    "default": "shipment",
    "options": [
      {
        "name": "Shipment",
        "value": "shipment"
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
        "name": "Get Tracking Details",
        "value": "get",
        "action": "Get tracking details for a shipment"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "shipment"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Tracking Number",
    "name": "trackingNumber",
    "type": "string",
    "default": "",
    "required": true
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Recipient''s Postal Code",
        "name": "recipientPostalCode",
        "type": "string",
        "default": "",
        "description": "DHL will return more detailed information on the shipment when you provide the Recipient''s Postal Code - it acts as a verification step"
      }
    ]
  }
]', '[
  {
    "operation": "get",
    "name": "Get Tracking Details"
  }
]', '[
  {
    "name": "dhlApi",
    "required": true,
    "testedBy": "dhlApiCredentialTest"
  }
]', '[
  "main"
]', NULL, 1759383150);
