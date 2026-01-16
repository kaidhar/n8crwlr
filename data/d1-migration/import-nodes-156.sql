-- Node Data Import for Cloudflare D1 (Part 156/525)
-- Generated: 2025-10-03T05:06:09.841Z
-- Nodes 156-156 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.googlePerspective', 'n8n-nodes-base', 'Google Perspective', 'Consume Google Perspective API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "analyzeComment",
    "options": [
      {
        "name": "Analyze Comment",
        "value": "analyzeComment"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeComment"
        ]
      }
    }
  },
  {
    "displayName": "Attributes to Analyze",
    "name": "requestedAttributesUi",
    "type": "fixedCollection",
    "default": {},
    "options": [
      {
        "displayName": "Properties",
        "name": "requestedAttributesValues",
        "values": [
          {
            "displayName": "Attribute Name",
            "name": "attributeName",
            "type": "options",
            "options": [
              {
                "name": "Flirtation",
                "value": "flirtation"
              },
              {
                "name": "Identity Attack",
                "value": "identity_attack"
              },
              {
                "name": "Insult",
                "value": "insult"
              },
              {
                "name": "Profanity",
                "value": "profanity"
              },
              {
                "name": "Severe Toxicity",
                "value": "severe_toxicity"
              },
              {
                "name": "Sexually Explicit",
                "value": "sexually_explicit"
              },
              {
                "name": "Threat",
                "value": "threat"
              },
              {
                "name": "Toxicity",
                "value": "toxicity"
              }
            ],
            "description": "Attribute to analyze in the text. Details <a href=\"https://developers.perspectiveapi.com/s/about-the-api-attributes-and-languages\">here</a>.",
            "default": "flirtation"
          },
          {
            "displayName": "Score Threshold",
            "name": "scoreThreshold",
            "type": "number",
            "typeOptions": {
              "numberPrecision": 2,
              "minValue": 0,
              "maxValue": 1
            },
            "description": "Score above which to return results. At zero, all scores are returned.",
            "default": 0
          }
        ]
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeComment"
        ]
      }
    },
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
        "displayName": "Language Name or ID",
        "name": "languages",
        "type": "options",
        "typeOptions": {
          "loadOptionsMethod": "getLanguages"
        },
        "default": "",
        "description": "Languages of the text input. If unspecified, the API will auto-detect the comment language. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyzeComment"
        ]
      }
    }
  }
]', '[
  {
    "operation": "analyzeComment",
    "name": "Analyze Comment"
  }
]', '[
  {
    "name": "googlePerspectiveOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383151);
