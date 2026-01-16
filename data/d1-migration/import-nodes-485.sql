-- Node Data Import for Cloudflare D1 (Part 485/525)
-- Generated: 2025-10-03T05:06:12.461Z
-- Nodes 485-485 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.outputParserItemList', '@n8n/n8n-nodes-langchain', 'Item List Output Parser', 'Return the results as separate items', 'transform', 'programmatic', 1, 1, 'ai_output_parser', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "This node must be connected to an AI chain. <a data-action=''openSelectiveNodeCreator'' data-action-parameter-creatorview=''AI''>Insert one</a>",
    "name": "notice",
    "type": "notice",
    "default": "",
    "typeOptions": {
      "containerClass": "ndv-connection-hint-notice"
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Number Of Items",
        "name": "numberOfItems",
        "type": "number",
        "default": -1,
        "description": "Defines how many items should be returned maximally. If set to -1, there is no limit."
      },
      {
        "displayName": "Separator",
        "name": "separator",
        "type": "string",
        "default": "\\n",
        "description": "Defines the separator that should be used to split the results into separate items. Defaults to a new line but can be changed depending on the data that should be returned."
      }
    ]
  }
]', '[]', '[]', '[
  "ai_outputParser"
]', '[
  "Output Parser"
]', 1759383157);
