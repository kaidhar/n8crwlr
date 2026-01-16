-- Node Data Import for Cloudflare D1 (Part 251/525)
-- Generated: 2025-10-03T05:06:10.413Z
-- Nodes 251-251 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.mistralAi', 'n8n-nodes-base', 'Mistral AI', 'Consume Mistral AI API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "document",
    "options": [
      {
        "name": "Document",
        "value": "document"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "extractText",
    "options": [
      {
        "name": "Extract Text",
        "value": "extractText",
        "description": "Extract text from document using OCR",
        "action": "Extract text"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Model",
    "name": "model",
    "type": "options",
    "default": "mistral-ocr-latest",
    "description": "The OCR model to use",
    "options": [
      {
        "name": "mistral-ocr-latest",
        "value": "mistral-ocr-latest"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "extractText"
        ]
      }
    }
  },
  {
    "displayName": "Document Type",
    "name": "documentType",
    "type": "options",
    "default": "document_url",
    "description": "The type of document to process",
    "options": [
      {
        "name": "Document",
        "value": "document_url"
      },
      {
        "name": "Image",
        "value": "image_url"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "extractText"
        ]
      }
    }
  },
  {
    "displayName": "Input Type",
    "name": "inputType",
    "type": "options",
    "default": "binary",
    "description": "How the document will be provided",
    "options": [
      {
        "name": "Binary Data",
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
          "document"
        ],
        "operation": [
          "extractText"
        ]
      }
    }
  },
  {
    "displayName": "Input Binary Field",
    "name": "binaryProperty",
    "type": "string",
    "default": "data",
    "description": "Name of the input binary field that contains the file to process",
    "required": true,
    "displayOptions": {
      "show": {
        "inputType": [
          "binary"
        ],
        "resource": [
          "document"
        ],
        "operation": [
          "extractText"
        ]
      }
    }
  },
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "description": "URL of the document or image to process",
    "required": true,
    "displayOptions": {
      "show": {
        "inputType": [
          "url"
        ],
        "resource": [
          "document"
        ],
        "operation": [
          "extractText"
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
        "displayName": "Enable Batch Processing",
        "name": "batch",
        "type": "boolean",
        "description": "Whether to process multiple documents in a single API call (more cost-efficient)",
        "default": false
      },
      {
        "displayName": "Batch Size",
        "name": "batchSize",
        "type": "number",
        "description": "Maximum number of documents to process in a single batch",
        "default": 50,
        "typeOptions": {
          "maxValue": 2048
        },
        "required": true,
        "displayOptions": {
          "show": {
            "batch": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Delete Files After Processing",
        "name": "deleteFiles",
        "type": "boolean",
        "default": true,
        "description": "Whether to delete the files on Mistral Cloud after processing",
        "displayOptions": {
          "show": {
            "batch": [
              true
            ]
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ],
        "operation": [
          "extractText"
        ]
      }
    }
  }
]', '[
  {
    "operation": "extractText",
    "name": "Extract Text",
    "description": "Extract text from document using OCR"
  }
]', '[
  {
    "name": "mistralCloudApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
