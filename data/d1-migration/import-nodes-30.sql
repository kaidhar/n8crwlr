-- Node Data Import for Cloudflare D1 (Part 30/525)
-- Generated: 2025-10-03T05:06:09.072Z
-- Nodes 30-30 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.awsRekognition', 'n8n-nodes-base', 'AWS Rekognition', 'Sends data to AWS Rekognition', 'output', 'programmatic', 0, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "image",
    "options": [
      {
        "name": "Image",
        "value": "image"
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
        "name": "Analyze",
        "value": "analyze"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "options",
    "default": "detectFaces",
    "options": [
      {
        "name": "Detect Faces",
        "value": "detectFaces"
      },
      {
        "name": "Detect Labels",
        "value": "detectLabels"
      },
      {
        "name": "Detect Moderation Labels",
        "value": "detectModerationLabels"
      },
      {
        "name": "Detect Text",
        "value": "detectText"
      },
      {
        "name": "Recognize Celebrity",
        "value": "recognizeCelebrity"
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
    "displayName": "Binary File",
    "name": "binaryData",
    "type": "boolean",
    "default": false,
    "description": "Whether the image to analyze should be taken from binary field",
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
    "displayName": "Input Binary Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ],
        "binaryData": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Bucket",
    "name": "bucket",
    "type": "string",
    "default": "",
    "description": "Name of the S3 bucket",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ],
        "binaryData": [
          false
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "S3 object key name",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "analyze"
        ],
        "resource": [
          "image"
        ],
        "binaryData": [
          false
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
        "displayName": "Regions of Interest",
        "name": "regionsOfInterestUi",
        "type": "fixedCollection",
        "default": {},
        "placeholder": "Add Region of Interest",
        "displayOptions": {
          "show": {
            "/type": [
              "detectText"
            ]
          }
        },
        "typeOptions": {
          "multipleValues": true
        },
        "options": [
          {
            "name": "regionsOfInterestValues",
            "displayName": "Region of Interest",
            "values": [
              {
                "displayName": "Height",
                "name": "height",
                "type": "number",
                "description": "Height of the bounding box as a ratio of the overall image height",
                "default": 0
              },
              {
                "displayName": "Left",
                "name": "left",
                "type": "number",
                "description": "Left coordinate of the bounding box as a ratio of overall image width",
                "default": 0
              },
              {
                "displayName": "Top",
                "name": "top",
                "type": "number",
                "description": "Top coordinate of the bounding box as a ratio of overall image height",
                "default": 0
              },
              {
                "displayName": "Width",
                "name": "Width",
                "type": "number",
                "description": "Width of the bounding box as a ratio of the overall image width",
                "default": 0
              }
            ]
          }
        ]
      },
      {
        "displayName": "Version",
        "name": "version",
        "displayOptions": {
          "show": {
            "/binaryData": [
              false
            ]
          }
        },
        "type": "string",
        "default": "",
        "description": "If the bucket is versioning enabled, you can specify the object version"
      },
      {
        "displayName": "Word Filter",
        "name": "wordFilterUi",
        "type": "collection",
        "default": {},
        "placeholder": "Add Word Filter",
        "displayOptions": {
          "show": {
            "/type": [
              "detectText"
            ]
          }
        },
        "typeOptions": {
          "multipleValues": false
        },
        "options": [
          {
            "displayName": "Min Bounding Box Height",
            "name": "MinBoundingBoxHeight",
            "type": "number",
            "description": "Sets the minimum height of the word bounding box. Words with bounding box heights lesser than this value will be excluded from the result. Value is relative to the video frame height.",
            "default": 0
          },
          {
            "displayName": "Min Bounding Box Width",
            "name": "MinBoundingBoxWidth",
            "type": "number",
            "description": "Sets the minimum width of the word bounding box. Words with bounding boxes widths lesser than this value will be excluded from the result. Value is relative to the video frame width.",
            "default": 0
          },
          {
            "displayName": "Min Confidence",
            "name": "MinConfidence",
            "type": "number",
            "description": "Sets the confidence of word detection. Words with detection confidence below this will be excluded from the result. Values should be between 50 and 100 as Text in Video will not return any result below 50.",
            "default": 0
          }
        ]
      },
      {
        "displayName": "Max Labels",
        "name": "maxLabels",
        "type": "number",
        "displayOptions": {
          "show": {
            "/type": [
              "detectModerationLabels",
              "detectLabels"
            ]
          }
        },
        "default": 0,
        "typeOptions": {
          "minValue": 0
        },
        "description": "Maximum number of labels you want the service to return in the response. The service returns the specified number of highest confidence labels."
      },
      {
        "displayName": "Min Confidence",
        "name": "minConfidence",
        "type": "number",
        "displayOptions": {
          "show": {
            "/type": [
              "detectModerationLabels",
              "detectLabels"
            ]
          }
        },
        "default": 0,
        "typeOptions": {
          "minValue": 0,
          "maxValue": 100
        },
        "description": "Specifies the minimum confidence level for the labels to return. Amazon Rekognition doesn''t return any labels with a confidence level lower than this specified value."
      },
      {
        "displayName": "Attributes",
        "name": "attributes",
        "type": "multiOptions",
        "displayOptions": {
          "show": {
            "/type": [
              "detectFaces"
            ]
          }
        },
        "options": [
          {
            "name": "All",
            "value": "all"
          },
          {
            "name": "Default",
            "value": "default"
          }
        ],
        "default": [],
        "description": "An array of facial attributes you want to be returned"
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
  }
]', '[
  {
    "operation": "analyze",
    "name": "Analyze"
  }
]', '[
  {
    "name": "aws",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383149);
