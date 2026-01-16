-- Node Data Import for Cloudflare D1 (Part 203/525)
-- Generated: 2025-10-03T05:06:10.125Z
-- Nodes 203-203 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.koBoToolboxTrigger', 'n8n-nodes-base', 'KoBoToolbox Trigger', 'Process KoBoToolbox submissions', 'trigger', 'programmatic', 0, 0, 'ai_tool', 1, 1, 0, '1', NULL, '[
  {
    "displayName": "Form Name or ID",
    "name": "formId",
    "type": "options",
    "default": "",
    "description": "Form ID (e.g. aSAvYreNzVEkrWg5Gdcvg). Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "typeOptions": {
      "loadOptionsMethod": "loadForms"
    }
  },
  {
    "displayName": "Trigger On",
    "name": "triggerOn",
    "type": "options",
    "default": "formSubmission",
    "options": [
      {
        "name": "On Form Submission",
        "value": "formSubmission"
      }
    ],
    "required": true
  },
  {
    "displayName": "Options",
    "name": "formatOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Download Attachments",
        "name": "download",
        "type": "boolean",
        "default": false,
        "description": "Whether to download submitted attachments"
      },
      {
        "displayName": "Attachments Naming Scheme",
        "name": "binaryNamingScheme",
        "type": "options",
        "default": "sequence",
        "displayOptions": {
          "show": {
            "download": [
              true
            ]
          }
        },
        "options": [
          {
            "name": "Sequence (e.g. attachment_N)",
            "value": "sequence"
          },
          {
            "name": "Use Original Form Question ID",
            "value": "question"
          }
        ]
      },
      {
        "displayName": "Attachments Prefix",
        "name": "dataPropertyAttachmentsPrefixName",
        "type": "string",
        "displayOptions": {
          "show": {
            "download": [
              true
            ],
            "binaryNamingScheme": [
              "sequence"
            ]
          }
        },
        "default": "attachment_",
        "description": "Prefix for name of the binary property to which to write the attachments. An index starting with 0 will be added. So if name is \"attachment_\" the first attachment is saved to \"attachment_0\""
      },
      {
        "displayName": "File Size",
        "name": "version",
        "type": "options",
        "displayOptions": {
          "show": {
            "download": [
              true
            ]
          }
        },
        "default": "download_url",
        "description": "Attachment size to retrieve, if multiple versions are available",
        "options": [
          {
            "name": "Original",
            "value": "download_url"
          },
          {
            "name": "Small",
            "value": "download_small_url"
          },
          {
            "name": "Medium",
            "value": "download_medium_url"
          },
          {
            "name": "Large",
            "value": "download_large_url"
          }
        ]
      },
      {
        "displayName": "Multiselect Mask",
        "name": "selectMask",
        "type": "string",
        "default": "select_*",
        "description": "Comma-separated list of wildcard-style selectors for fields that should be treated as multiselect fields, i.e. parsed as arrays."
      },
      {
        "displayName": "Number Mask",
        "name": "numberMask",
        "type": "string",
        "default": "n_*, f_*",
        "description": "Comma-separated list of wildcard-style selectors for fields that should be treated as numbers"
      },
      {
        "displayName": "Reformat",
        "name": "reformat",
        "type": "boolean",
        "default": false,
        "description": "Whether to apply some reformatting to the submission data, such as parsing GeoJSON coordinates"
      }
    ]
  }
]', '[]', '[
  {
    "name": "koBoToolboxApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383152);
