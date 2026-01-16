-- Node Data Import for Cloudflare D1 (Part 282/525)
-- Generated: 2025-10-03T05:06:10.617Z
-- Nodes 282-282 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.openThesaurus', 'n8n-nodes-base', 'OpenThesaurus', 'Get synonmns for German words using the OpenThesaurus API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getSynonyms",
    "options": [
      {
        "name": "Get Synonyms",
        "value": "getSynonyms",
        "description": "Get synonyms for a German word in German",
        "action": "Get synonyms"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Text",
    "name": "text",
    "type": "string",
    "default": "",
    "description": "The word to get synonyms for",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "getSynonyms"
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
        "displayName": "Baseform",
        "name": "baseform",
        "type": "boolean",
        "default": false,
        "description": "Specifies the basic form for the search term if it is not already a basic form"
      },
      {
        "displayName": "Similar",
        "name": "similar",
        "type": "boolean",
        "default": false,
        "description": "This also returns up to five similarly written words for each answer. This is useful to be able to make a suggestion to the user in the event of a possible typing error."
      },
      {
        "displayName": "Starts With",
        "name": "startswith",
        "type": "boolean",
        "default": false,
        "description": "Like substring = true, but only finds words that begin with the specified search term"
      },
      {
        "displayName": "Substring",
        "name": "substring",
        "type": "boolean",
        "default": false,
        "description": "Whether up to ten words are returned for each answer that only contain the search term as a partial word"
      },
      {
        "displayName": "Substring From Results",
        "name": "substringFromResults",
        "type": "number",
        "default": 0,
        "description": "Specifies from which entry the partial word hits are to be returned. Only works together with substring = true."
      },
      {
        "displayName": "Substring Max Results",
        "name": "substringMaxResults",
        "type": "number",
        "typeOptions": {
          "maxValue": 250
        },
        "default": 10,
        "description": "Specifies how many partial word hits should be returned in total. Only works together with substring = true."
      },
      {
        "displayName": "Subsynsets",
        "name": "subsynsets",
        "type": "boolean",
        "default": false,
        "description": "Whether each synonym group has its (optional) sub-terms supplied"
      },
      {
        "displayName": "Supersynsets",
        "name": "supersynsets",
        "type": "boolean",
        "default": false,
        "description": "Whether each synonym group is supplied with its (optional) generic terms"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "getSynonyms"
        ]
      }
    }
  }
]', '[
  {
    "operation": "getSynonyms",
    "name": "Get Synonyms",
    "description": "Get synonyms for a German word in German"
  }
]', '[]', '[
  "main"
]', NULL, 1759383153);
