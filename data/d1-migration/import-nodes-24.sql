-- Node Data Import for Cloudflare D1 (Part 24/525)
-- Generated: 2025-10-03T05:06:09.040Z
-- Nodes 24-24 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsCertificateManager', 'n8n-nodes-base', 'AWS Certificate Manager', 'Sends data to AWS Certificate Manager', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "certificate",
    "options": [
      {
        "name": "Certificate",
        "value": "certificate"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "renew",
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
        "name": "Get Metadata",
        "value": "getMetadata",
        "description": "Get certificate metadata",
        "action": "Get certificate metadata"
      },
      {
        "name": "Renew",
        "value": "renew",
        "description": "Renew a certificate",
        "action": "Renew a certificate"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "certificate"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Certificate ARN",
    "name": "certificateArn",
    "type": "string",
    "default": "",
    "description": "String that contains the ARN of the ACM certificate to be renewed. This must be of the form: arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "certificate"
        ],
        "operation": [
          "renew",
          "get",
          "delete",
          "getMetadata"
        ]
      }
    }
  },
  {
    "displayName": "Bucket Name",
    "name": "bucketName",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "certificate"
        ],
        "operation": [
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Certificate Key",
    "name": "certificateKey",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "certificate"
        ],
        "operation": [
          "delete"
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
          "getMany"
        ],
        "resource": [
          "certificate"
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
          "getMany"
        ],
        "resource": [
          "certificate"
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Certificate Statuses",
        "name": "certificateStatuses",
        "type": "multiOptions",
        "options": [
          {
            "name": "Expired",
            "value": "EXPIRED"
          },
          {
            "name": "Failed",
            "value": "FAILED"
          },
          {
            "name": "Inactive",
            "value": "INACTIVE"
          },
          {
            "name": "Issued",
            "value": "ISSUED"
          },
          {
            "name": "Pending Validation",
            "value": "PENDING_VALIDATION"
          },
          {
            "name": "Revoked",
            "value": "REVOKED"
          },
          {
            "name": "Validation Timed Out",
            "value": "VALIDATION_TIMED_OUT"
          }
        ],
        "default": [],
        "description": "Filter the certificate list by status value"
      },
      {
        "displayName": "Extended Key Usage",
        "name": "extendedKeyUsage",
        "type": "multiOptions",
        "options": [
          {
            "name": "Any",
            "value": "ANY"
          },
          {
            "name": "Code Signing",
            "value": "CODE_SIGNING"
          },
          {
            "name": "Custom",
            "value": "CUSTOM"
          },
          {
            "name": "Email Protection",
            "value": "EMAIL_PROTECTION"
          },
          {
            "name": "IPSEC End System",
            "value": "IPSEC_END_SYSTEM"
          },
          {
            "name": "IPSEC Tunnel",
            "value": "IPSEC_TUNNEL"
          },
          {
            "name": "IPSEC User",
            "value": "IPSEC_USER"
          },
          {
            "name": "None",
            "value": "NONE"
          },
          {
            "name": "OCSP Signing",
            "value": "OCSP_SIGNING"
          },
          {
            "name": "Time Stamping",
            "value": "TIME_STAMPING"
          },
          {
            "name": "TLS Web Client Authentication",
            "value": "TLS_WEB_CLIENT_AUTHENTICATION"
          },
          {
            "name": "TLS Web Server Authentication",
            "value": "TLS_WEB_SERVER_AUTHENTICATION"
          }
        ],
        "default": [],
        "description": "Specify one or more ExtendedKeyUsage extension values"
      },
      {
        "displayName": "Key Types",
        "name": "keyTypes",
        "type": "multiOptions",
        "options": [
          {
            "name": "EC Prime256v1",
            "value": "EC_prime256v1"
          },
          {
            "name": "EC Secp384r1",
            "value": "EC_secp384r1"
          },
          {
            "name": "EC Secp521r1",
            "value": "EC_secp521r1"
          },
          {
            "name": "RSA 1024",
            "value": "RSA_1024"
          },
          {
            "name": "RSA 2048",
            "value": "RSA_2048"
          },
          {
            "name": "RSA 4096",
            "value": "RSA_4096"
          }
        ],
        "default": [
          "RSA_2048"
        ],
        "description": "Specify one or more algorithms that can be used to generate key pairs"
      },
      {
        "displayName": "Key Usage",
        "name": "keyUsage",
        "type": "multiOptions",
        "options": [
          {
            "name": "Any",
            "value": "ANY"
          },
          {
            "name": "Certificate Signing",
            "value": "CERTIFICATE_SIGNING"
          },
          {
            "name": "CRL Signing",
            "value": "CRL_SIGNING"
          },
          {
            "name": "Custom",
            "value": "CUSTOM"
          },
          {
            "name": "Data Encipherment",
            "value": "DATA_ENCIPHERMENT"
          },
          {
            "name": "Decipher Only",
            "value": "DECIPHER_ONLY"
          },
          {
            "name": "Digital Signature",
            "value": "DIGITAL_SIGNATURE"
          },
          {
            "name": "Encipher Only",
            "value": "ENCIPHER_ONLY"
          },
          {
            "name": "Key Agreement",
            "value": "KEY_AGREEMENT"
          },
          {
            "name": "Key Encipherment",
            "value": "KEY_ENCIPHERMENT"
          },
          {
            "name": "Non Repudiation",
            "value": "NON_REPUDIATION"
          }
        ],
        "default": [],
        "description": "Specify one or more KeyUsage extension values"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "certificate"
        ],
        "operation": [
          "getMany"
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
    "operation": "getMetadata",
    "name": "Get Metadata",
    "description": "Get certificate metadata"
  },
  {
    "operation": "renew",
    "name": "Renew",
    "description": "Renew a certificate"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
