-- Node Data Import for Cloudflare D1 (Part 37/525)
-- Generated: 2025-10-03T05:06:09.107Z
-- Nodes 37-37 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.bannerbear', 'n8n-nodes-base', 'Bannerbear', 'Consume Bannerbear API', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "image",
    "options": [
      {
        "name": "Image",
        "value": "image"
      },
      {
        "name": "Template",
        "value": "template"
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
        "description": "Create an image",
        "action": "Create an image"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get an image",
        "action": "Get an image"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Template Name or ID",
    "name": "templateId",
    "type": "options",
    "default": "",
    "description": "The template ID you want to use. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getTemplates"
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Metadata",
        "name": "metadata",
        "type": "string",
        "default": "",
        "description": "Metadata that you need to store e.g. ID of a record in your DB"
      },
      {
        "displayName": "Wait for Image",
        "name": "waitForImage",
        "type": "boolean",
        "default": false,
        "description": "Whether to wait for the image to be proccesed before returning. If after three tries the images is not ready, an error will be thrown. Number of tries can be increased by setting \"Wait Max Tries\"."
      },
      {
        "displayName": "Wait Max Tries",
        "name": "waitForImageMaxTries",
        "type": "number",
        "typeOptions": {
          "minValue": 1,
          "maxValue": 10
        },
        "displayOptions": {
          "show": {
            "waitForImage": [
              true
            ]
          }
        },
        "default": 3,
        "description": "How often it should check if the image is available before it fails"
      },
      {
        "displayName": "Webhook URL",
        "name": "webhookUrl",
        "type": "string",
        "default": "",
        "description": "A URL to POST the Image object to upon rendering completed"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Modifications",
    "name": "modificationsUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Modification",
        "name": "modificationsValues",
        "values": [
          {
            "displayName": "Name or ID",
            "name": "name",
            "type": "options",
            "typeOptions": {
              "loadOptionsMethod": "getModificationNames",
              "loadOptionsDependsOn": [
                "templateId"
              ]
            },
            "default": "",
            "description": "The name of the item you want to change. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
          },
          {
            "displayName": "Text",
            "name": "text",
            "type": "string",
            "default": "",
            "description": "Replacement text you want to use"
          },
          {
            "displayName": "Color",
            "name": "color",
            "type": "color",
            "default": "",
            "description": "Color hex of object"
          },
          {
            "displayName": "Background",
            "name": "background",
            "type": "color",
            "default": "",
            "description": "Color hex of text background"
          },
          {
            "displayName": "Image URL",
            "name": "imageUrl",
            "type": "string",
            "default": "",
            "description": "Replacement image URL you want to use (must be publicly viewable)"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ],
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
    "displayName": "Image ID",
    "name": "imageId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for the image",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "image"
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
        "name": "Get",
        "value": "get",
        "description": "Get a template",
        "action": "Get a template"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many templates",
        "action": "Get many templates"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "template"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Template ID",
    "name": "templateId",
    "type": "string",
    "default": "",
    "description": "Unique identifier for the template",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "template"
        ],
        "operation": [
          "get"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create an image"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get an image"
  }
]', '[
  {
    "name": "bannerbearApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
