-- Node Data Import for Cloudflare D1 (Part 125/525)
-- Generated: 2025-10-03T05:06:09.633Z
-- Nodes 125-125 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.function', 'n8n-nodes-base', 'Function', 'Run custom function code which gets executed once and allows you to add, remove, change and replace items', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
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
    "default": "// Code here will run only once, no matter how many input items there are.\n// More info and help:https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.function/\n// Tip: You can use luxon for dates and $jmespath for querying JSON structures\n\n// Loop over inputs and add a new field called ''myNewField'' to the JSON of each one\nfor (item of items) {\n  item.json.myNewField = 1;\n}\n\n// You can write logs to the browser console\nconsole.log(''Done!'');\n\nreturn items;",
    "description": "The JavaScript code to execute",
    "typeOptions": {
      "alwaysOpenEditWindow": true,
      "codeAutocomplete": "function",
      "editor": "jsEditor",
      "rows": 10
    },
    "noDataExpression": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383151);
