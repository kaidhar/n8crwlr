-- Node Data Import for Cloudflare D1 (Part 45/525)
-- Generated: 2025-10-03T05:06:09.149Z
-- Nodes 45-45 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.Brandfetch', 'n8n-nodes-base', 'Brandfetch', 'Consume Brandfetch API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "logo",
    "options": [
      {
        "name": "Color",
        "value": "color",
        "description": "Return a company''s colors",
        "action": "Return a company''s colors"
      },
      {
        "name": "Company",
        "value": "company",
        "description": "Return a company''s data",
        "action": "Return a company''s data"
      },
      {
        "name": "Font",
        "value": "font",
        "description": "Return a company''s fonts",
        "action": "Return a company''s fonts"
      },
      {
        "name": "Industry",
        "value": "industry",
        "description": "Return a company''s industry",
        "action": "Return a company''s industry"
      },
      {
        "name": "Logo",
        "value": "logo",
        "description": "Return a company''s logo & icon",
        "action": "Return a company''s logo & icon"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Domain",
    "name": "domain",
    "type": "string",
    "default": "",
    "description": "The domain name of the company",
    "required": true
  },
  {
    "displayName": "Download",
    "name": "download",
    "type": "boolean",
    "default": false,
    "description": "Name of the binary property to which to write the data of the read file",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "logo"
        ]
      }
    }
  },
  {
    "displayName": "Image Type",
    "name": "imageTypes",
    "type": "multiOptions",
    "default": [
      "logo",
      "icon"
    ],
    "options": [
      {
        "name": "Icon",
        "value": "icon"
      },
      {
        "name": "Logo",
        "value": "logo"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "logo"
        ],
        "download": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Image Format",
    "name": "imageFormats",
    "type": "multiOptions",
    "default": [
      "png"
    ],
    "description": "The image format in which the logo should be returned as",
    "options": [
      {
        "name": "PNG",
        "value": "png"
      },
      {
        "name": "SVG",
        "value": "svg"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "logo"
        ],
        "download": [
          true
        ]
      }
    }
  }
]', '[
  {
    "operation": "color",
    "name": "Color",
    "description": "Return a company''s colors"
  },
  {
    "operation": "company",
    "name": "Company",
    "description": "Return a company''s data"
  },
  {
    "operation": "font",
    "name": "Font",
    "description": "Return a company''s fonts"
  },
  {
    "operation": "industry",
    "name": "Industry",
    "description": "Return a company''s industry"
  },
  {
    "operation": "logo",
    "name": "Logo",
    "description": "Return a company''s logo & icon"
  }
]', '[
  {
    "name": "brandfetchApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
