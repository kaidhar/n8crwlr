-- Node Data Import for Cloudflare D1 (Part 35/525)
-- Generated: 2025-10-03T05:06:09.093Z
-- Nodes 35-35 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsTranscribe', 'n8n-nodes-base', 'AWS Transcribe', 'Sends data to AWS Transcribe', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "transcriptionJob",
    "options": [
      {
        "name": "Transcription Job",
        "value": "transcriptionJob"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a transcription job",
        "action": "Create a transcription job"
      },
      {
        "name": "Delete",
        "value": "delete",
        "description": "Delete a transcription job",
        "action": "Delete a transcription job"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get a transcription job",
        "action": "Get a transcription job"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many transcription jobs",
        "action": "Get many transcription jobs"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Job Name",
    "name": "transcriptionJobName",
    "type": "string",
    "default": "",
    "description": "The name of the job",
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "create",
          "get",
          "delete"
        ]
      }
    }
  },
  {
    "displayName": "Media File URI",
    "name": "mediaFileUri",
    "type": "string",
    "default": "",
    "description": "The S3 object location of the input media file",
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Detect Language",
    "name": "detectLanguage",
    "type": "boolean",
    "default": false,
    "description": "Whether to set this field to true to enable automatic language identification",
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Language",
    "name": "languageCode",
    "type": "options",
    "default": "en-US",
    "description": "Language used in the input media file",
    "options": [
      {
        "name": "American English",
        "value": "en-US"
      },
      {
        "name": "British English",
        "value": "en-GB"
      },
      {
        "name": "German",
        "value": "de-DE"
      },
      {
        "name": "Indian English",
        "value": "en-IN"
      },
      {
        "name": "Irish English",
        "value": "en-IE"
      },
      {
        "name": "Russian",
        "value": "ru-RU"
      },
      {
        "name": "Spanish",
        "value": "es-ES"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "create"
        ],
        "detectLanguage": [
          false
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
        "displayName": "Channel Identification",
        "name": "channelIdentification",
        "type": "boolean",
        "default": false,
        "description": "Instructs Amazon Transcribe to process each audiochannel separately and then merge the transcription output of each channel into a single transcription. You can''t set both Max Speaker Labels and Channel Identification in the same request. If you set both, your request returns a BadRequestException."
      },
      {
        "displayName": "Max Alternatives",
        "name": "maxAlternatives",
        "type": "number",
        "default": 2,
        "typeOptions": {
          "minValue": 2,
          "maxValue": 10
        },
        "description": "The number of alternative transcriptions that the service should return"
      },
      {
        "displayName": "Max Speaker Labels",
        "name": "maxSpeakerLabels",
        "type": "number",
        "default": 2,
        "typeOptions": {
          "minValue": 2,
          "maxValue": 10
        },
        "description": "The maximum number of speakers to identify in the input audio. If there are more speakers in the audio than this number, multiple speakers are identified as a single speaker."
      },
      {
        "displayName": "Vocabulary Name",
        "name": "vocabularyName",
        "type": "string",
        "default": "",
        "description": "Name of vocabulary to use when processing the transcription job"
      },
      {
        "displayName": "Vocabulary Filter Name",
        "name": "vocabularyFilterName",
        "type": "string",
        "default": "",
        "description": "The name of the vocabulary filter to use when transcribing the audio. The filter that you specify must have the same language code as the transcription job."
      },
      {
        "displayName": "Vocabulary Filter Method",
        "name": "vocabularyFilterMethod",
        "type": "options",
        "options": [
          {
            "name": "Remove",
            "value": "remove"
          },
          {
            "name": "Mask",
            "value": "mask"
          },
          {
            "name": "Tag",
            "value": "tag"
          }
        ],
        "default": "remove",
        "description": "<p>Set to mask to remove filtered text from the transcript and replace it with three asterisks (\"***\") as placeholder text.</p><p>Set to remove to remove filtered text from the transcript without using placeholder text. Set to tag to mark the word in the transcription output that matches the vocabulary filter. When you set the filter method to tag, the words matching your vocabulary filter are not masked or removed.</p>"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Return Transcript",
    "name": "returnTranscript",
    "type": "boolean",
    "default": true,
    "description": "By default, the response only contains metadata about the transcript. Enable this option to retrieve the transcript instead.",
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Simplify",
    "name": "simple",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "get"
        ],
        "returnTranscript": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 20,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  },
  {
    "displayName": "Filters",
    "name": "filters",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Job Name Contains",
        "name": "jobNameContains",
        "type": "string",
        "description": "Return only transcription jobs whose name contains the specified string",
        "default": ""
      },
      {
        "displayName": "Status",
        "name": "status",
        "type": "options",
        "options": [
          {
            "name": "Completed",
            "value": "COMPLETED"
          },
          {
            "name": "Failed",
            "value": "FAILED"
          },
          {
            "name": "In Progress",
            "value": "IN_PROGRESS"
          },
          {
            "name": "Queued",
            "value": "QUEUED"
          }
        ],
        "description": "Return only transcription jobs with the specified status",
        "default": "COMPLETED"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "transcriptionJob"
        ],
        "operation": [
          "getAll"
        ]
      }
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a transcription job"
  },
  {
    "operation": "delete",
    "name": "Delete",
    "description": "Delete a transcription job"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get a transcription job"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many transcription jobs"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
