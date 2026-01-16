-- Node Data Import for Cloudflare D1 (Part 126/525)
-- Generated: 2025-10-03T05:06:09.641Z
-- Nodes 126-126 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.functionItem', 'n8n-nodes-base', 'Function Item', 'Run custom function code which gets executed once per item', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "A newer version of this node type is available, called the ‘Code’ node",
    "name": "notice",
    "type": "notice",
    "default": ""
  },
  {
    "displayName": "JavaScript Code",
    "name": "functionCode",
    "type": "string",
    "default": "// Code here will run once per input item.\n// More info and help: https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.functionitem/\n// Tip: You can use luxon for dates and $jmespath for querying JSON structures\n\n// Add a new field called ''myNewField'' to the JSON of the item\nitem.myNewField = 1;\n\n// You can write logs to the browser console\nconsole.log(''Done!'');\n\nreturn item;",
    "description": "The JavaScript code to execute for each item",
    "typeOptions": {
      "alwaysOpenEditWindow": true,
      "codeAutocomplete": "functionItem",
      "editor": "jsEditor",
      "rows": 10
    },
    "noDataExpression": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383151);
