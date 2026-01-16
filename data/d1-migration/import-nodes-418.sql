-- Node Data Import for Cloudflare D1 (Part 418/525)
-- Generated: 2025-10-03T05:06:11.752Z
-- Nodes 418-418 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.xml', 'n8n-nodes-base', 'XML', 'Convert data from and to XML', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "xmlToJson",
    "description": "From and to what format the data should be converted",
    "options": [
      {
        "name": "JSON to XML",
        "value": "jsonToxml",
        "description": "Converts data from JSON to XML"
      },
      {
        "name": "XML to JSON",
        "value": "xmlToJson",
        "description": "Converts data from XML to JSON"
      }
    ]
  },
  {
    "displayName": "If your XML is inside a binary file, use the ''Extract from File'' node to convert it to text first",
    "name": "xmlNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "mode": [
          "xmlToJson"
        ]
      }
    }
  },
  {
    "displayName": "Property Name",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the property to which to contains the converted XML data",
    "required": true,
    "displayOptions": {
      "show": {
        "mode": [
          "jsonToxml"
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
        "displayName": "Allow Surrogate Chars",
        "name": "allowSurrogateChars",
        "type": "boolean",
        "default": false,
        "description": "Whether to allow using characters from the Unicode surrogate blocks"
      },
      {
        "displayName": "Attribute Key",
        "name": "attrkey",
        "type": "string",
        "default": "$",
        "description": "Prefix that is used to access the attributes"
      },
      {
        "displayName": "Cdata",
        "name": "cdata",
        "type": "boolean",
        "default": false,
        "description": "Whether to wrap text nodes in &lt;![CDATA[ ... ]]&gt; instead of escaping when necessary. Does not add &lt;![CDATA[ ... ]]&gt; if it is not required."
      },
      {
        "displayName": "Character Key",
        "name": "charkey",
        "type": "string",
        "default": "_",
        "description": "Prefix that is used to access the character content"
      },
      {
        "displayName": "Headless",
        "name": "headless",
        "type": "boolean",
        "default": false,
        "description": "Whether to omit the XML header"
      },
      {
        "displayName": "Root Name",
        "name": "rootName",
        "type": "string",
        "default": "root",
        "description": "Root element name to be used"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "jsonToxml"
        ]
      }
    }
  },
  {
    "displayName": "Property Name",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the property which contains the XML data to convert",
    "required": true,
    "displayOptions": {
      "show": {
        "mode": [
          "xmlToJson"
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
        "displayName": "Attribute Key",
        "name": "attrkey",
        "type": "string",
        "default": "$",
        "description": "Prefix that is used to access the attributes"
      },
      {
        "displayName": "Character Key",
        "name": "charkey",
        "type": "string",
        "default": "_",
        "description": "Prefix that is used to access the character content"
      },
      {
        "displayName": "Explicit Array",
        "name": "explicitArray",
        "type": "boolean",
        "default": false,
        "description": "Whether to always put child nodes in an array if true; otherwise an array is created only if there is more than one"
      },
      {
        "displayName": "Explicit Root",
        "name": "explicitRoot",
        "type": "boolean",
        "default": true,
        "description": "Whether to set this if you want to get the root node in the resulting object"
      },
      {
        "displayName": "Ignore Attributes",
        "name": "ignoreAttrs",
        "type": "boolean",
        "default": false,
        "description": "Whether to ignore all XML attributes and only create text nodes"
      },
      {
        "displayName": "Merge Attributes",
        "name": "mergeAttrs",
        "type": "boolean",
        "default": true,
        "description": "Whether to merge attributes and child elements as properties of the parent, instead of keying attributes off a child attribute object. This option is ignored if ignoreAttrs is true."
      },
      {
        "displayName": "Normalize",
        "name": "normalize",
        "type": "boolean",
        "default": false,
        "description": "Whether to trim whitespaces inside text nodes"
      },
      {
        "displayName": "Normalize Tags",
        "name": "normalizeTags",
        "type": "boolean",
        "default": false,
        "description": "Whether to normalize all tag names to lowercase"
      },
      {
        "displayName": "Trim",
        "name": "trim",
        "type": "boolean",
        "default": false,
        "description": "Whether to trim the whitespace at the beginning and end of text nodes"
      }
    ],
    "displayOptions": {
      "show": {
        "mode": [
          "xmlToJson"
        ]
      }
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383156);
