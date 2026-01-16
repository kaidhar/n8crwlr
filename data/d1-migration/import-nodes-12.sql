-- Node Data Import for Cloudflare D1 (Part 12/525)
-- Generated: 2025-10-03T05:06:08.978Z
-- Nodes 12-12 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.aiTransform', 'n8n-nodes-base', 'AI Transform', 'Modify data based on instructions written in plain english', 'transform', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Instructions",
    "name": "instructions",
    "type": "button",
    "default": "",
    "description": "Provide instructions on how you want to transform the data, then click ''Generate code''. Use dot notation to refer to nested fields (e.g. address.street).",
    "typeOptions": {
      "buttonConfig": {
        "label": "Generate code",
        "hasInputField": true,
        "inputFieldMaxLength": 500,
        "action": {
          "type": "askAiCodeGeneration",
          "target": "jsCode"
        }
      }
    }
  },
  {
    "displayName": "Code Generated For Prompt",
    "name": "codeGeneratedForPrompt",
    "type": "hidden",
    "default": ""
  },
  {
    "displayName": "Generated JavaScript",
    "name": "jsCode",
    "type": "string",
    "default": "",
    "typeOptions": {
      "editor": "jsEditor",
      "editorIsReadOnly": true
    },
    "noDataExpression": true
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383149);
