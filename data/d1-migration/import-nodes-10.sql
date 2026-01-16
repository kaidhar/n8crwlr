-- Node Data Import for Cloudflare D1 (Part 10/525)
-- Generated: 2025-10-03T05:06:08.967Z
-- Nodes 10-10 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.airtableTrigger', 'n8n-nodes-base', 'Airtable Trigger', 'Starts the workflow when Airtable events occur', 'trigger', 'programmatic', 0, 0, NULL, 1, 0, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "airtableApi",
    "options": [
      {
        "name": "API Key",
        "value": "airtableApi"
      },
      {
        "name": "Access Token",
        "value": "airtableTokenApi"
      },
      {
        "name": "OAuth2",
        "value": "airtableOAuth2Api"
      }
    ]
  },
  {
    "displayName": "Base",
    "name": "baseId",
    "type": "resourceLocator",
    "default": {
      "mode": "url",
      "value": ""
    },
    "description": "The Airtable Base in which to operate on",
    "required": true
  },
  {
    "displayName": "Table",
    "name": "tableId",
    "type": "resourceLocator",
    "default": {
      "mode": "url",
      "value": ""
    },
    "required": true
  },
  {
    "displayName": "Trigger Field",
    "name": "triggerField",
    "type": "string",
    "default": "",
    "description": "A Created Time or Last Modified Time field that will be used to sort records. If you do not have a Created Time or Last Modified Time field in your schema, please create one, because without this field trigger will not work correctly.",
    "required": true
  },
  {
    "displayName": "Download Attachments",
    "name": "downloadAttachments",
    "type": "boolean",
    "default": false,
    "description": "Whether the attachment fields define in ''Download Fields'' will be downloaded"
  },
  {
    "displayName": "Download Fields",
    "name": "downloadFieldNames",
    "type": "string",
    "default": "",
    "description": "Name of the fields of type ''attachment'' that should be downloaded. Multiple ones can be defined separated by comma. Case sensitive.",
    "required": true,
    "displayOptions": {
      "show": {
        "downloadAttachments": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Fields",
        "name": "fields",
        "type": "string",
        "requiresDataPath": "multiple",
        "default": "",
        "description": "Fields to be included in the response. Multiple ones can be set separated by comma. Example: <code>name, id</code>. By default just the trigger field will be included."
      },
      {
        "displayName": "Formula",
        "name": "formula",
        "type": "string",
        "default": "",
        "description": "Formulas may involve functions, numeric operations, logical operations, and text operations that operate on fields. More info <a href=\"https://support.airtable.com/hc/en-us/articles/203255215-Formula-Field-Reference\">here</a>."
      },
      {
        "displayName": "View ID",
        "name": "viewId",
        "type": "string",
        "default": "",
        "description": "The name or ID of a view in the table. If set, only the records in that view will be returned."
      }
    ]
  }
]', '[]', '[
  {
    "name": "airtableApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "airtableApi"
        ]
      }
    }
  },
  {
    "name": "airtableTokenApi",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "airtableTokenApi"
        ]
      }
    }
  },
  {
    "name": "airtableOAuth2Api",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "airtableOAuth2Api"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383149);
