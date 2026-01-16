-- Node Data Import for Cloudflare D1 (Part 432/525)
-- Generated: 2025-10-03T05:06:11.997Z
-- Nodes 432-432 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-langchain.anthropic', '@n8n/n8n-nodes-langchain', 'Anthropic', 'Interact with Anthropic AI models', 'transform', 'programmatic', 1, 1, 'ai_service_anthropic', 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "text",
    "options": [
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
        "name": "Prompt",
        "value": "prompt"
      },
      {
        "name": "Text",
        "value": "text"
      }
    ],
    "noDataExpression": true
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
        "description": "Fewer tokens will result in shorter, less detailed image description",
        "name": "maxTokens",
        "type": "number",
        "default": 1024,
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
        "description": "Upload a file to the Anthropic API for later use"
      },
      {
        "name": "Get File Metadata",
        "value": "get",
        "action": "Get file metadata",
        "description": "Get metadata for a file from the Anthropic API"
      },
      {
        "name": "List Files",
        "value": "list",
        "action": "List files",
        "description": "List files from the Anthropic API"
      },
      {
        "name": "Delete File",
        "value": "deleteFile",
        "action": "Delete a file",
        "description": "Delete a file from the Anthropic API"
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
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "description": "ID of the file to delete",
    "displayOptions": {
      "show": {
        "operation": [
          "deleteFile"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "File ID",
    "name": "fileId",
    "type": "string",
    "default": "",
    "description": "ID of the file to get metadata for",
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "file"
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
        "operation": [
          "list"
        ],
        "resource": [
          "file"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "returnAll": [
          false
        ],
        "operation": [
          "list"
        ],
        "resource": [
          "file"
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 1000
    }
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
    "description": "Name of the binary field which contains the file",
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "File Name",
        "name": "fileName",
        "type": "string",
        "description": "The file name to use for the uploaded file",
        "default": ""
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "analyze",
    "options": [
      {
        "name": "Analyze Image",
        "value": "analyze",
        "action": "Analyze image",
        "description": "Take in images and answer questions about them"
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
    "description": "Name of the binary field(s) which contains the image(s), seperate multiple field names with commas",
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
        "name": "maxTokens",
        "type": "number",
        "default": 1024,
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
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "generate",
    "options": [
      {
        "name": "Generate Prompt",
        "value": "generate",
        "action": "Generate a prompt",
        "description": "Generate a prompt for a model"
      },
      {
        "name": "Improve Prompt",
        "value": "improve",
        "action": "Improve a prompt",
        "description": "Improve a prompt for a model"
      },
      {
        "name": "Templatize Prompt",
        "value": "templatize",
        "action": "Templatize a prompt",
        "description": "Templatize a prompt for a model"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "prompt"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "The <a href=\"https://docs.anthropic.com/en/api/prompt-tools-generate\">prompt tools APIs</a> are in a closed research preview. Your organization must request access to use them.",
    "name": "experimentalNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "prompt"
        ]
      }
    }
  },
  {
    "displayName": "Task",
    "name": "task",
    "type": "string",
    "default": "",
    "description": "Description of the prompt''s purpose",
    "displayOptions": {
      "show": {
        "operation": [
          "generate"
        ],
        "resource": [
          "prompt"
        ]
      }
    },
    "typeOptions": {
      "rows": 2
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
          "generate"
        ],
        "resource": [
          "prompt"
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
          "content": "",
          "role": "user"
        }
      ]
    },
    "description": "Messages that constitute the prompt to be improved",
    "options": [
      {
        "displayName": "Values",
        "name": "values",
        "values": [
          {
            "displayName": "Prompt",
            "name": "content",
            "type": "string",
            "description": "The content of the message to be sent",
            "default": "",
            "placeholder": "e.g. Concise instructions for a meal prep service",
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
                "name": "Assistant",
                "value": "assistant",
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
          "improve"
        ],
        "resource": [
          "prompt"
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
          "improve"
        ],
        "resource": [
          "prompt"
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
        "name": "system",
        "type": "string",
        "description": "The existing system prompt to incorporate, if any",
        "default": "",
        "placeholder": "e.g. You are a professional meal prep chef"
      },
      {
        "displayName": "Feedback",
        "name": "feedback",
        "type": "string",
        "description": "Feedback for improving the prompt",
        "default": "",
        "placeholder": "e.g. Make it more detailed and include cooking times"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "improve"
        ],
        "resource": [
          "prompt"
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
          "content": "",
          "role": "user"
        }
      ]
    },
    "description": "Messages that constitute the prompt to be templatized",
    "options": [
      {
        "displayName": "Values",
        "name": "values",
        "values": [
          {
            "displayName": "Prompt",
            "name": "content",
            "type": "string",
            "description": "The content of the message to be sent",
            "default": "",
            "placeholder": "e.g. Translate hello to German",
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
                "name": "Assistant",
                "value": "assistant",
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
          "templatize"
        ],
        "resource": [
          "prompt"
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
          "templatize"
        ],
        "resource": [
          "prompt"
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
        "name": "system",
        "type": "string",
        "description": "The existing system prompt to templatize",
        "default": "",
        "placeholder": "e.g. You are a professional English to German translator"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "templatize"
        ],
        "resource": [
          "prompt"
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
        "description": "Create a completion with Anthropic model"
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
          "content": "",
          "role": "user"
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
            "description": "The content of the message to be sent",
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
                "name": "Assistant",
                "value": "assistant",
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
    "displayName": "Add Attachments",
    "name": "addAttachments",
    "type": "boolean",
    "default": false,
    "description": "Whether to add attachments to the message",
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
    "displayName": "Attachments Input Type",
    "name": "attachmentsInputType",
    "type": "options",
    "default": "url",
    "description": "The type of input to use for the attachments",
    "options": [
      {
        "name": "URL(s)",
        "value": "url"
      },
      {
        "name": "Binary File(s)",
        "value": "binary"
      }
    ],
    "displayOptions": {
      "show": {
        "addAttachments": [
          true
        ],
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
    "displayName": "Attachment URL(s)",
    "name": "attachmentsUrls",
    "type": "string",
    "default": "",
    "description": "URL(s) of the file(s) to attach, multiple URLs can be added separated by comma",
    "displayOptions": {
      "show": {
        "addAttachments": [
          true
        ],
        "attachmentsInputType": [
          "url"
        ],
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
    "displayName": "Attachment Input Data Field Name(s)",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "description": "Name of the binary field(s) which contains the file(s) to attach, multiple field names can be added separated by comma",
    "displayOptions": {
      "show": {
        "addAttachments": [
          true
        ],
        "attachmentsInputType": [
          "binary"
        ],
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
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Include Merged Response",
        "name": "includeMergedResponse",
        "type": "boolean",
        "default": false,
        "description": "Whether to include a single output string merging all text parts of the response"
      },
      {
        "displayName": "System Message",
        "name": "system",
        "type": "string",
        "default": "",
        "placeholder": "e.g. You are a helpful assistant"
      },
      {
        "displayName": "Code Execution",
        "name": "codeExecution",
        "type": "boolean",
        "default": false,
        "description": "Whether to enable code execution. Not supported by all models."
      },
      {
        "displayName": "Web Search",
        "name": "webSearch",
        "type": "boolean",
        "default": false,
        "description": "Whether to enable web search"
      },
      {
        "displayName": "Web Search Max Uses",
        "name": "maxUses",
        "type": "number",
        "default": 5,
        "description": "The maximum number of web search uses per request",
        "typeOptions": {
          "minValue": 0,
          "numberPrecision": 0
        }
      },
      {
        "displayName": "Web Search Allowed Domains",
        "name": "allowedDomains",
        "type": "string",
        "default": "",
        "description": "Comma-separated list of domains to search. Only domains in this list will be searched. Conflicts with \"Web Search Blocked Domains\".",
        "placeholder": "e.g. google.com, wikipedia.org"
      },
      {
        "displayName": "Web Search Blocked Domains",
        "name": "blockedDomains",
        "type": "string",
        "default": "",
        "description": "Comma-separated list of domains to block from search. Conflicts with \"Web Search Allowed Domains\".",
        "placeholder": "e.g. google.com, wikipedia.org"
      },
      {
        "displayName": "Maximum Number of Tokens",
        "name": "maxTokens",
        "default": 1024,
        "description": "The maximum number of tokens to generate in the completion",
        "type": "number",
        "typeOptions": {
          "minValue": 1,
          "numberPrecision": 0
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
          "maxValue": 1,
          "numberPrecision": 1
        }
      },
      {
        "displayName": "Output Randomness (Top P)",
        "name": "topP",
        "default": 0.7,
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
        "default": 5,
        "description": "The maximum number of tokens to consider when sampling",
        "type": "number",
        "typeOptions": {
          "minValue": 0,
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
  }
]', '[
  {
    "operation": "analyze",
    "name": "Analyze Document",
    "description": "Take in documents and answer questions about them"
  }
]', '[
  {
    "name": "anthropicApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383156);
