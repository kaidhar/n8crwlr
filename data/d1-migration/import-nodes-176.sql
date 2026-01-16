-- Node Data Import for Cloudflare D1 (Part 176/525)
-- Generated: 2025-10-03T05:06:09.961Z
-- Nodes 176-176 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.htmlExtract', 'n8n-nodes-base', 'HTML Extract', 'Extracts data from HTML', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Source Data",
    "name": "sourceData",
    "type": "options",
    "default": "json",
    "description": "If HTML should be read from binary or JSON data",
    "options": [
      {
        "name": "Binary",
        "value": "binary"
      },
      {
        "name": "JSON",
        "value": "json"
      }
    ]
  },
  {
    "displayName": "Input Binary Field",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "sourceData": [
          "binary"
        ]
      }
    }
  },
  {
    "displayName": "JSON Property",
    "name": "dataPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the JSON property in which the HTML to extract the data from can be found. The property can either contain a string or an array of strings.",
    "required": true,
    "displayOptions": {
      "show": {
        "sourceData": [
          "json"
        ]
      }
    }
  },
  {
    "displayName": "Extraction Values",
    "name": "extractionValues",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "name": "values",
        "displayName": "Values",
        "values": [
          {
            "displayName": "Key",
            "name": "key",
            "type": "string",
            "default": "",
            "description": "The key under which the extracted value should be saved"
          },
          {
            "displayName": "CSS Selector",
            "name": "cssSelector",
            "type": "string",
            "default": "",
            "placeholder": ".price",
            "description": "The CSS selector to use"
          },
          {
            "displayName": "Return Value",
            "name": "returnValue",
            "type": "options",
            "options": [
              {
                "name": "Attribute",
                "value": "attribute",
                "description": "Get an attribute value like \"class\" from an element"
              },
              {
                "name": "HTML",
                "value": "html",
                "description": "Get the HTML the element contains"
              },
              {
                "name": "Text",
                "value": "text",
                "description": "Get only the text content of the element"
              },
              {
                "name": "Value",
                "value": "value",
                "description": "Get value of an input, select or textarea"
              }
            ],
            "default": "text",
            "description": "What kind of data should be returned"
          },
          {
            "displayName": "Attribute",
            "name": "attribute",
            "type": "string",
            "displayOptions": {
              "show": {
                "returnValue": [
                  "attribute"
                ]
              }
            },
            "default": "",
            "placeholder": "class",
            "description": "The name of the attribute to return the value off"
          },
          {
            "displayName": "Return Array",
            "name": "returnArray",
            "type": "boolean",
            "default": false,
            "description": "Whether to return the values as an array so if multiple ones get found they also get returned separately. If not set all will be returned as a single string."
          }
        ]
      }
    ],
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Trim Values",
        "name": "trimValues",
        "type": "boolean",
        "default": true,
        "description": "Whether to remove automatically all spaces and newlines from the beginning and end of the values"
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383151);
