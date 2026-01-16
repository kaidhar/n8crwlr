-- Node Data Import for Cloudflare D1 (Part 433/525)
-- Generated: 2025-10-03T05:06:12.010Z
-- Nodes 433-433 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.googleGemini', '@n8n/n8n-nodes-langchain', 'Google Gemini', 'Interact with Google Gemini AI models', 'transform', 'programmatic', 1, 1, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "text",
    "options": [
      {
        "name": "Audio",
        "value": "audio"
      },
      {
        "name": "Document",
        "value": "document"
      },
      {
        "name": "File",
        "value": "file"
      },
      {
        "name": "Image",
        "value": "image"
      },
      {
        "name": "Text",
        "value": "text"
      },
      {
        "name": "Video",
        "value": "video"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "transcribe",
    "options": [
      {
        "name": "Analyze Audio",
        "value": "analyze",
        "action": "Analyze audio",
        "description": "Take in audio and answer questions about it"
      },
      {
        "name": "Transcribe a Recording",
        "value": "transcribe",
        "action": "Transcribe a recording",
        "description": "Transcribes audio into the text"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "audio"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Text Input",
    "name": "text",
    "type": "string",
    "default": "What''s in this audio?",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "audio"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Input Type",
    "name": "inputType",
    "type": "options",
    "default": "url",
    "options": [
      {
        "name": "Audio URL(s)",
        "value": "url"
      },
      {
        "name": "Binary File(s)",
        "value": "binary"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "URL(s)",
    "name": "audioUrls",
    "type": "string",
    "default": "",
    "description": "URL(s) of the audio(s) to analyze, multiple URLs can be added separated by comma",
    "displayOptions": {
      "show": {
        "inputType": [
          "url"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Input Data Field Name(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary field(s) which contains the audio(s), seperate multiple field names with commas",
    "displayOptions": {
      "show": {
        "inputType": [
          "binary"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Simplify Output",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to simplify the response or not",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "audio"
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
        "displayName": "Length of Description (Max Tokens)",
        "description": "Fewer tokens will result in shorter, less detailed audio description",
        "name": "maxOutputTokens",
        "type": "number",
        "default": 300,
        "typeOptions": {
          "minValue": 1
        }
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "transcribe"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Input Type",
    "name": "inputType",
    "type": "options",
    "default": "url",
    "options": [
      {
        "name": "Audio URL(s)",
        "value": "url"
      },
      {
        "name": "Binary File(s)",
        "value": "binary"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "transcribe"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "URL(s)",
    "name": "audioUrls",
    "type": "string",
    "default": "",
    "description": "URL(s) of the audio(s) to transcribe, multiple URLs can be added separated by comma",
    "displayOptions": {
      "show": {
        "inputType": [
          "url"
        ],
        "operation": [
          "transcribe"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Input Data Field Name(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary field(s) which contains the audio(s), seperate multiple field names with commas",
    "displayOptions": {
      "show": {
        "inputType": [
          "binary"
        ],
        "operation": [
          "transcribe"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Simplify Output",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to simplify the response or not",
    "displayOptions": {
      "show": {
        "operation": [
          "transcribe"
        ],
        "resource": [
          "audio"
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
        "displayName": "Start Time",
        "name": "startTime",
        "type": "string",
        "default": "",
        "description": "The start time of the audio in MM:SS or HH:MM:SS format",
        "placeholder": "e.g. 00:15"
      },
      {
        "displayName": "End Time",
        "name": "endTime",
        "type": "string",
        "default": "",
        "description": "The end time of the audio in MM:SS or HH:MM:SS format",
        "placeholder": "e.g. 02:15"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "transcribe"
        ],
        "resource": [
          "audio"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "analyze",
    "options": [
      {
        "name": "Analyze Document",
        "value": "analyze",
        "action": "Analyze document",
        "description": "Take in documents and answer questions about them"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "document"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Text Input",
    "name": "text",
    "type": "string",
    "default": "What''s in this document?",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "document"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Input Type",
    "name": "inputType",
    "type": "options",
    "default": "url",
    "options": [
      {
        "name": "Document URL(s)",
        "value": "url"
      },
      {
        "name": "Binary File(s)",
        "value": "binary"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "URL(s)",
    "name": "documentUrls",
    "type": "string",
    "default": "",
    "description": "URL(s) of the document(s) to analyze, multiple URLs can be added separated by comma",
    "displayOptions": {
      "show": {
        "inputType": [
          "url"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Input Data Field Name(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary field(s) which contains the document(s), seperate multiple field names with commas",
    "displayOptions": {
      "show": {
        "inputType": [
          "binary"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Simplify Output",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to simplify the response or not",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "document"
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
        "displayName": "Length of Description (Max Tokens)",
        "description": "Fewer tokens will result in shorter, less detailed document description",
        "name": "maxOutputTokens",
        "type": "number",
        "default": 300,
        "typeOptions": {
          "minValue": 1
        }
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "document"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "upload",
    "options": [
      {
        "name": "Upload File",
        "value": "upload",
        "action": "Upload a file",
        "description": "Upload a file to the Google Gemini API for later use"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "file"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Input Type",
    "name": "inputType",
    "type": "options",
    "default": "url",
    "options": [
      {
        "name": "File URL",
        "value": "url"
      },
      {
        "name": "Binary File",
        "value": "binary"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "upload"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "URL",
    "name": "fileUrl",
    "type": "string",
    "default": "",
    "description": "URL of the file to upload",
    "displayOptions": {
      "show": {
        "inputType": [
          "url"
        ],
        "operation": [
          "upload"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Input Data Field Name",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary property which contains the file",
    "displayOptions": {
      "show": {
        "inputType": [
          "binary"
        ],
        "operation": [
          "upload"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "generate",
    "options": [
      {
        "name": "Analyze Image",
        "value": "analyze",
        "action": "Analyze an image",
        "description": "Take in images and answer questions about them"
      },
      {
        "name": "Generate an Image",
        "value": "generate",
        "action": "Generate an image",
        "description": "Creates an image from a text prompt"
      },
      {
        "name": "Edit Image",
        "value": "edit",
        "action": "Edit an image",
        "description": "Upload one or more images and apply edits based on a prompt"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "image"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Text Input",
    "name": "text",
    "type": "string",
    "default": "What''s in this image?",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Input Type",
    "name": "inputType",
    "type": "options",
    "default": "url",
    "options": [
      {
        "name": "Image URL(s)",
        "value": "url"
      },
      {
        "name": "Binary File(s)",
        "value": "binary"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "URL(s)",
    "name": "imageUrls",
    "type": "string",
    "default": "",
    "description": "URL(s) of the image(s) to analyze, multiple URLs can be added separated by comma",
    "displayOptions": {
      "show": {
        "inputType": [
          "url"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Input Data Field Name(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary field(s) which contains the image(s), separate multiple field names with commas",
    "displayOptions": {
      "show": {
        "inputType": [
          "binary"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Simplify Output",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to simplify the response or not",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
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
        "displayName": "Length of Description (Max Tokens)",
        "description": "Fewer tokens will result in shorter, less detailed image description",
        "name": "maxOutputTokens",
        "type": "number",
        "default": 300,
        "typeOptions": {
          "minValue": 1
        }
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Prompt",
    "name": "prompt",
    "type": "string",
    "default": "",
    "description": "Instruction describing how to edit the image",
    "displayOptions": {
      "show": {
        "operation": [
          "edit"
        ],
        "resource": [
          "image"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Images",
    "name": "images",
    "type": "fixedCollection",
    "default": {
      "values": [
        {
          "binaryPropertyName": "data"
        }
      ]
    },
    "description": "Add one or more binary fields to include images with your prompt",
    "options": [
      {
        "displayName": "Image",
        "name": "values",
        "values": [
          {
            "displayName": "Binary Field Name",
            "name": "binaryPropertyName",
            "type": "string",
            "default": "data",
            "placeholder": "e.g. data",
            "description": "The name of the binary field containing the image data"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "edit"
        ],
        "resource": [
          "image"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "multipleValueButtonText": "Add Image"
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Put Output in Field",
        "name": "binaryPropertyOutput",
        "type": "string",
        "default": "edited",
        "hint": "The name of the output field to put the binary file data in"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "edit"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Prompt",
    "name": "prompt",
    "type": "string",
    "default": "",
    "description": "A text description of the desired image(s)",
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "image"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Number of Images",
        "name": "sampleCount",
        "default": 1,
        "description": "Number of images to generate. Not supported by Gemini models, supported by Imagen models.",
        "type": "number",
        "typeOptions": {
          "minValue": 1
        }
      },
      {
        "displayName": "Put Output in Field",
        "name": "binaryPropertyOutput",
        "type": "string",
        "default": "data",
        "hint": "The name of the output field to put the binary file data in"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "image"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "message",
    "options": [
      {
        "name": "Message a Model",
        "value": "message",
        "action": "Message a model",
        "description": "Create a completion with Google Gemini model"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "text"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "message"
        ],
        "resource": [
          "text"
        ]
      }
    }
  },
  {
    "displayName": "Messages",
    "name": "messages",
    "type": "fixedCollection",
    "default": {
      "values": [
        {
          "content": ""
        }
      ]
    },
    "options": [
      {
        "displayName": "Values",
        "name": "values",
        "values": [
          {
            "displayName": "Prompt",
            "name": "content",
            "type": "string",
            "description": "The content of the message to be send",
            "default": "",
            "placeholder": "e.g. Hello, how can you help me?",
            "typeOptions": {
              "rows": 2
            }
          },
          {
            "displayName": "Role",
            "name": "role",
            "type": "options",
            "description": "Role in shaping the model''s response, it tells the model how it should behave and interact with the user",
            "options": [
              {
                "name": "User",
                "value": "user",
                "description": "Send a message as a user and get a response from the model"
              },
              {
                "name": "Model",
                "value": "model",
                "description": "Tell the model to adopt a specific tone or personality"
              }
            ],
            "default": "user"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "message"
        ],
        "resource": [
          "text"
        ]
      }
    },
    "typeOptions": {
      "sortable": true,
      "multipleValues": true
    }
  },
  {
    "displayName": "Simplify Output",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to return a simplified version of the response instead of the raw data",
    "displayOptions": {
      "show": {
        "operation": [
          "message"
        ],
        "resource": [
          "text"
        ]
      }
    }
  },
  {
    "displayName": "Output Content as JSON",
    "name": "jsonOutput",
    "type": "boolean",
    "default": false,
    "description": "Whether to attempt to return the response in JSON format",
    "displayOptions": {
      "show": {
        "operation": [
          "message"
        ],
        "resource": [
          "text"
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
        "displayName": "System Message",
        "name": "systemMessage",
        "type": "string",
        "default": "",
        "placeholder": "e.g. You are a helpful assistant"
      },
      {
        "displayName": "Code Execution",
        "name": "codeExecution",
        "type": "boolean",
        "default": false,
        "description": "Whether to allow the model to execute code it generates to produce a response. Supported only by certain models."
      },
      {
        "displayName": "Frequency Penalty",
        "name": "frequencyPenalty",
        "default": 0,
        "description": "Positive values penalize new tokens based on their existing frequency in the text so far, decreasing the model''s likelihood to repeat the same line verbatim",
        "type": "number",
        "typeOptions": {
          "minValue": -2,
          "maxValue": 2,
          "numberPrecision": 1
        }
      },
      {
        "displayName": "Maximum Number of Tokens",
        "name": "maxOutputTokens",
        "default": 16,
        "description": "The maximum number of tokens to generate in the completion",
        "type": "number",
        "typeOptions": {
          "minValue": 1,
          "numberPrecision": 0
        }
      },
      {
        "displayName": "Number of Completions",
        "name": "candidateCount",
        "default": 1,
        "description": "How many completions to generate for each prompt",
        "type": "number",
        "typeOptions": {
          "minValue": 1,
          "maxValue": 8,
          "numberPrecision": 0
        }
      },
      {
        "displayName": "Presence Penalty",
        "name": "presencePenalty",
        "default": 0,
        "description": "Positive values penalize new tokens based on whether they appear in the text so far, increasing the model''s likelihood to talk about new topics",
        "type": "number",
        "typeOptions": {
          "minValue": -2,
          "maxValue": 2,
          "numberPrecision": 1
        }
      },
      {
        "displayName": "Output Randomness (Temperature)",
        "name": "temperature",
        "default": 1,
        "description": "Controls the randomness of the output. Lowering results in less random completions. As the temperature approaches zero, the model will become deterministic and repetitive",
        "type": "number",
        "typeOptions": {
          "minValue": 0,
          "maxValue": 2,
          "numberPrecision": 1
        }
      },
      {
        "displayName": "Output Randomness (Top P)",
        "name": "topP",
        "default": 1,
        "description": "The maximum cumulative probability of tokens to consider when sampling",
        "type": "number",
        "typeOptions": {
          "minValue": 0,
          "maxValue": 1,
          "numberPrecision": 1
        }
      },
      {
        "displayName": "Output Randomness (Top K)",
        "name": "topK",
        "default": 1,
        "description": "The maximum number of tokens to consider when sampling",
        "type": "number",
        "typeOptions": {
          "minValue": 1,
          "numberPrecision": 0
        }
      },
      {
        "displayName": "Thinking Budget",
        "name": "thinkingBudget",
        "type": "number",
        "description": "Controls reasoning tokens for thinking models. Set to 0 to disable automatic thinking. Set to -1 for dynamic thinking. Leave empty for auto mode.",
        "typeOptions": {
          "minValue": -1,
          "numberPrecision": 0
        }
      },
      {
        "displayName": "Max Tool Calls Iterations",
        "name": "maxToolsIterations",
        "type": "number",
        "default": 15,
        "description": "The maximum number of tool iteration cycles the LLM will run before stopping. A single iteration can contain multiple tool calls. Set to 0 for no limit",
        "typeOptions": {
          "minValue": 0,
          "numberPrecision": 0
        }
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "message"
        ],
        "resource": [
          "text"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "generate",
    "options": [
      {
        "name": "Analyze Video",
        "value": "analyze",
        "action": "Analyze video",
        "description": "Take in videos and answer questions about them"
      },
      {
        "name": "Generate a Video",
        "value": "generate",
        "action": "Generate a video",
        "description": "Creates a video from a text prompt"
      },
      {
        "name": "Download Video",
        "value": "download",
        "action": "Download a video",
        "description": "Download a generated video from the Google Gemini API using a URL"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "video"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "video"
        ]
      }
    }
  },
  {
    "displayName": "Text Input",
    "name": "text",
    "type": "string",
    "default": "What''s in this video?",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "video"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Input Type",
    "name": "inputType",
    "type": "options",
    "default": "url",
    "options": [
      {
        "name": "Video URL(s)",
        "value": "url"
      },
      {
        "name": "Binary File(s)",
        "value": "binary"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "video"
        ]
      }
    }
  },
  {
    "displayName": "URL(s)",
    "name": "videoUrls",
    "type": "string",
    "default": "",
    "description": "URL(s) of the video(s) to analyze, multiple URLs can be added separated by comma",
    "displayOptions": {
      "show": {
        "inputType": [
          "url"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "video"
        ]
      }
    }
  },
  {
    "displayName": "Input Data Field Name(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary field(s) which contains the video(s), seperate multiple field names with commas",
    "displayOptions": {
      "show": {
        "inputType": [
          "binary"
        ],
        "operation": [
          "analyze"
        ],
        "resource": [
          "video"
        ]
      }
    }
  },
  {
    "displayName": "Simplify Output",
    "name": "simplify",
    "type": "boolean",
    "default": true,
    "description": "Whether to simplify the response or not",
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "video"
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
        "displayName": "Length of Description (Max Tokens)",
        "description": "Fewer tokens will result in shorter, less detailed video description",
        "name": "maxOutputTokens",
        "type": "number",
        "default": 300,
        "typeOptions": {
          "minValue": 1
        }
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "video"
        ]
      }
    }
  },
  {
    "displayName": "URL",
    "name": "url",
    "type": "string",
    "default": "",
    "description": "The URL from Google Gemini API to download the video from",
    "displayOptions": {
      "show": {
        "operation": [
          "download"
        ],
        "resource": [
          "video"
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
        "displayName": "Put Output in Field",
        "name": "binaryPropertyOutput",
        "type": "string",
        "default": "data",
        "hint": "The name of the output field to put the binary file data in"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "download"
        ],
        "resource": [
          "video"
        ]
      }
    }
  },
  {
    "displayName": "Model",
    "name": "modelId",
    "type": "resourceLocator",
    "default": {
      "mode": "list",
      "value": ""
    },
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "video"
        ]
      }
    }
  },
  {
    "displayName": "Prompt",
    "name": "prompt",
    "type": "string",
    "default": "",
    "description": "A text description of the desired video",
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "video"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
    }
  },
  {
    "displayName": "Return As",
    "name": "returnAs",
    "type": "options",
    "default": "video",
    "description": "Whether to return the video as a binary file or a URL that can be used to download the video later",
    "options": [
      {
        "name": "Video",
        "value": "video"
      },
      {
        "name": "URL",
        "value": "url"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "video"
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
        "displayName": "Number of Videos",
        "name": "sampleCount",
        "type": "number",
        "default": 1,
        "description": "How many videos to generate",
        "typeOptions": {
          "minValue": 1,
          "maxValue": 4
        }
      },
      {
        "displayName": "Duration (Seconds)",
        "name": "durationSeconds",
        "type": "number",
        "default": 8,
        "description": "Length of the generated video in seconds. Supported only by certain models.",
        "typeOptions": {
          "minValue": 5,
          "maxValue": 8
        }
      },
      {
        "displayName": "Aspect Ratio",
        "name": "aspectRatio",
        "type": "options",
        "options": [
          {
            "name": "Widescreen (16:9)",
            "value": "16:9",
            "description": "Most common aspect ratio for televisions and monitors"
          },
          {
            "name": "Portrait (9:16)",
            "value": "9:16",
            "description": "Popular for short-form videos like YouTube Shorts"
          }
        ],
        "default": "16:9"
      },
      {
        "displayName": "Person Generation",
        "name": "personGeneration",
        "type": "options",
        "options": [
          {
            "name": "Don''t Allow",
            "value": "dont_allow",
            "description": "Prevent generation of people in the video"
          },
          {
            "name": "Allow Adult",
            "value": "allow_adult",
            "description": "Allow generation of adult people in the video"
          },
          {
            "name": "Allow All",
            "value": "allow_all",
            "description": "Allow generation of all people in the video"
          }
        ],
        "default": "dont_allow"
      },
      {
        "displayName": "Put Output in Field",
        "name": "binaryPropertyOutput",
        "type": "string",
        "default": "data",
        "hint": "The name of the output field to put the binary file data in"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "video"
        ]
      }
    }
  }
]', '[
  {
    "operation": "analyze",
    "name": "Analyze Audio",
    "description": "Take in audio and answer questions about it"
  },
  {
    "operation": "transcribe",
    "name": "Transcribe a Recording",
    "description": "Transcribes audio into the text"
  }
]', '[
  {
    "name": "googlePalmApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
