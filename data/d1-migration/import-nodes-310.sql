-- Node Data Import for Cloudflare D1 (Part 310/525)
-- Generated: 2025-10-03T05:06:10.820Z
-- Nodes 310-310 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.quickChart', 'n8n-nodes-base', 'QuickChart', 'Create a chart via QuickChart', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Chart Type",
    "name": "chartType",
    "type": "options",
    "default": "bar",
    "description": "The type of chart to create",
    "options": [
      {
        "name": "Bar Chart",
        "value": "bar"
      },
      {
        "name": "Doughnut Chart",
        "value": "doughnut"
      },
      {
        "name": "Line Chart",
        "value": "line"
      },
      {
        "name": "Pie Chart",
        "value": "pie"
      },
      {
        "name": "Polar Chart",
        "value": "polarArea"
      }
    ]
  },
  {
    "displayName": "Add Labels",
    "name": "labelsMode",
    "type": "options",
    "default": "manually",
    "options": [
      {
        "name": "Manually",
        "value": "manually"
      },
      {
        "name": "From Array",
        "value": "array"
      }
    ]
  },
  {
    "displayName": "Labels",
    "name": "labelsUi",
    "type": "fixedCollection",
    "default": {},
    "description": "Labels to use in the chart",
    "options": [
      {
        "name": "labelsValues",
        "displayName": "Labels",
        "values": [
          {
            "displayName": "Label",
            "name": "label",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "labelsMode": [
          "manually"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true,
      "sortable": true
    }
  },
  {
    "displayName": "Labels Array",
    "name": "labelsArray",
    "type": "string",
    "default": "",
    "description": "The array of labels to be used in the chart",
    "required": true,
    "displayOptions": {
      "show": {
        "labelsMode": [
          "array"
        ]
      }
    }
  },
  {
    "displayName": "Data",
    "name": "data",
    "type": "json",
    "default": "",
    "description": "Data to use for the dataset, documentation and examples <a href=\"https://quickchart.io/documentation/chart-types/\" target=\"_blank\">here</a>",
    "required": true
  },
  {
    "displayName": "Put Output In Field",
    "name": "output",
    "type": "string",
    "default": "data",
    "description": "The binary data will be displayed in the Output panel on the right, under the Binary tab",
    "required": true
  },
  {
    "displayName": "Chart Options",
    "name": "chartOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Background Color",
        "name": "backgroundColor",
        "type": "color",
        "typeOptions": {
          "showAlpha": true
        },
        "default": "",
        "description": "Background color of the chart"
      },
      {
        "displayName": "Device Pixel Ratio",
        "name": "devicePixelRatio",
        "type": "number",
        "default": 2,
        "typeOptions": {
          "minValue": 1,
          "maxValue": 2
        },
        "description": "Pixel ratio of the chart"
      },
      {
        "displayName": "Format",
        "name": "format",
        "type": "options",
        "default": "png",
        "description": "File format of the resulting chart",
        "options": [
          {
            "name": "PNG",
            "value": "png"
          },
          {
            "name": "PDF",
            "value": "pdf"
          },
          {
            "name": "SVG",
            "value": "svg"
          },
          {
            "name": "WebP",
            "value": "webp"
          }
        ]
      },
      {
        "displayName": "Height",
        "name": "height",
        "type": "number",
        "default": 300,
        "description": "Height of the chart"
      },
      {
        "displayName": "Horizontal",
        "name": "horizontal",
        "type": "boolean",
        "default": false,
        "description": "Whether the chart should use its Y axis horizontal",
        "displayOptions": {
          "show": {
            "/chartType": [
              "bar",
              "boxplot",
              "violin"
            ]
          }
        }
      },
      {
        "displayName": "Width",
        "name": "width",
        "type": "number",
        "default": 500,
        "description": "Width of the chart"
      }
    ]
  },
  {
    "displayName": "Dataset Options",
    "name": "datasetOptions",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Background Color",
        "name": "backgroundColor",
        "type": "color",
        "default": "",
        "typeOptions": {
          "showAlpha": true
        },
        "description": "Color used for the background the dataset (area of a line graph, fill of a bar chart, etc.)"
      },
      {
        "displayName": "Border Color",
        "name": "borderColor",
        "type": "color",
        "typeOptions": {
          "showAlpha": true
        },
        "default": "",
        "description": "Color used for lines of the dataset"
      },
      {
        "displayName": "Fill",
        "name": "fill",
        "type": "boolean",
        "default": true,
        "description": "Whether to fill area of the dataset",
        "displayOptions": {
          "show": {
            "/chartType": [
              "line"
            ]
          }
        }
      },
      {
        "displayName": "Label",
        "name": "label",
        "type": "string",
        "default": "",
        "description": "The label of the dataset"
      },
      {
        "displayName": "Point Style",
        "name": "pointStyle",
        "type": "options",
        "default": "circle",
        "description": "Style to use for points of the dataset",
        "options": [
          {
            "name": "Circle",
            "value": "circle"
          },
          {
            "name": "Cross",
            "value": "cross"
          },
          {
            "name": "CrossRot",
            "value": "crossRot"
          },
          {
            "name": "Dash",
            "value": "dash"
          },
          {
            "name": "Line",
            "value": "line"
          },
          {
            "name": "Rect",
            "value": "rect"
          },
          {
            "name": "Rect Rot",
            "value": "rectRot"
          },
          {
            "name": "Rect Rounded",
            "value": "rectRounded"
          },
          {
            "name": "Star",
            "value": "star"
          },
          {
            "name": "Triangle",
            "value": "triangle"
          }
        ],
        "displayOptions": {
          "show": {
            "/chartType": [
              "line"
            ]
          }
        }
      }
    ]
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383154);
