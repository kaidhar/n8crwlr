-- Node Data Import for Cloudflare D1 (Part 62/525)
-- Generated: 2025-10-03T05:06:09.249Z
-- Nodes 62-62 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.code', 'n8n-nodes-base', 'Code', 'Run custom JavaScript or Python code', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 1, '2', NULL, '[
  {
    "displayName": "Mode",
    "name": "mode",
    "type": "options",
    "default": "runOnceForAllItems",
    "options": [
      {
        "name": "Run Once for All Items",
        "value": "runOnceForAllItems",
        "description": "Run this code only once, no matter how many input items there are"
      },
      {
        "name": "Run Once for Each Item",
        "value": "runOnceForEachItem",
        "description": "Run this code as many times as there are input items"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Language",
    "name": "language",
    "type": "options",
    "default": "javaScript",
    "options": [
      {
        "name": "JavaScript",
        "value": "javaScript",
        "action": "Code in JavaScript"
      },
      {
        "name": "Python (Beta)",
        "value": "python",
        "action": "Code in Python (Beta)"
      },
      {
        "name": "Python (Native) (Beta)",
        "value": "pythonNative",
        "action": "Code in Python (Native) (Beta)"
      }
    ],
    "displayOptions": {
      "show": {
        "@version": [
          2
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Language",
    "name": "language",
    "type": "hidden",
    "default": "javaScript",
    "displayOptions": {
      "show": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "JavaScript",
    "name": "jsCode",
    "type": "string",
    "default": "",
    "description": "JavaScript code to execute.<br><br>Tip: You can use luxon vars like <code>$today</code> for dates and <code>$jmespath</code> for querying JSON structures. <a href=\"https://docs.n8n.io/nodes/n8n-nodes-base.function\">Learn more</a>.",
    "displayOptions": {
      "show": {
        "@version": [
          1
        ],
        "mode": [
          "runOnceForAllItems"
        ]
      }
    },
    "typeOptions": {
      "editor": "codeNodeEditor",
      "editorLanguage": "javaScript"
    },
    "noDataExpression": true
  },
  {
    "displayName": "JavaScript",
    "name": "jsCode",
    "type": "string",
    "default": "",
    "description": "JavaScript code to execute.<br><br>Tip: You can use luxon vars like <code>$today</code> for dates and <code>$jmespath</code> for querying JSON structures. <a href=\"https://docs.n8n.io/nodes/n8n-nodes-base.function\">Learn more</a>.",
    "displayOptions": {
      "show": {
        "@version": [
          1
        ],
        "mode": [
          "runOnceForEachItem"
        ]
      }
    },
    "typeOptions": {
      "editor": "codeNodeEditor",
      "editorLanguage": "javaScript"
    },
    "noDataExpression": true
  },
  {
    "displayName": "JavaScript",
    "name": "jsCode",
    "type": "string",
    "default": "",
    "description": "JavaScript code to execute.<br><br>Tip: You can use luxon vars like <code>$today</code> for dates and <code>$jmespath</code> for querying JSON structures. <a href=\"https://docs.n8n.io/nodes/n8n-nodes-base.function\">Learn more</a>.",
    "displayOptions": {
      "show": {
        "@version": [
          2
        ],
        "language": [
          "javaScript"
        ],
        "mode": [
          "runOnceForAllItems"
        ]
      }
    },
    "typeOptions": {
      "editor": "codeNodeEditor",
      "editorLanguage": "javaScript"
    },
    "noDataExpression": true
  },
  {
    "displayName": "JavaScript",
    "name": "jsCode",
    "type": "string",
    "default": "",
    "description": "JavaScript code to execute.<br><br>Tip: You can use luxon vars like <code>$today</code> for dates and <code>$jmespath</code> for querying JSON structures. <a href=\"https://docs.n8n.io/nodes/n8n-nodes-base.function\">Learn more</a>.",
    "displayOptions": {
      "show": {
        "@version": [
          2
        ],
        "language": [
          "javaScript"
        ],
        "mode": [
          "runOnceForEachItem"
        ]
      }
    },
    "typeOptions": {
      "editor": "codeNodeEditor",
      "editorLanguage": "javaScript"
    },
    "noDataExpression": true
  },
  {
    "displayName": "Type <code>$</code> for a list of <a target=\"_blank\" href=\"https://docs.n8n.io/code-examples/methods-variables-reference/\">special vars/methods</a>. Debug by using <code>console.log()</code> statements and viewing their output in the browser console.",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "language": [
          "javaScript"
        ]
      }
    }
  },
  {
    "displayName": "Python",
    "name": "pythonCode",
    "type": "string",
    "default": "",
    "description": "Python code to execute.<br><br>Tip: You can use built-in methods and variables like <code>_today</code> for dates and <code>_jmespath</code> for querying JSON structures. <a href=\"https://docs.n8n.io/code/builtin/\">Learn more</a>.",
    "displayOptions": {
      "show": {
        "language": [
          "python",
          "pythonNative"
        ],
        "mode": [
          "runOnceForAllItems"
        ]
      }
    },
    "typeOptions": {
      "editor": "codeNodeEditor",
      "editorLanguage": "python"
    },
    "noDataExpression": true
  },
  {
    "displayName": "Python",
    "name": "pythonCode",
    "type": "string",
    "default": "",
    "description": "Python code to execute.<br><br>Tip: You can use built-in methods and variables like <code>_today</code> for dates and <code>_jmespath</code> for querying JSON structures. <a href=\"https://docs.n8n.io/code/builtin/\">Learn more</a>.",
    "displayOptions": {
      "show": {
        "language": [
          "python",
          "pythonNative"
        ],
        "mode": [
          "runOnceForEachItem"
        ]
      }
    },
    "typeOptions": {
      "editor": "codeNodeEditor",
      "editorLanguage": "python"
    },
    "noDataExpression": true
  },
  {
    "displayName": "Debug by using <code>print()</code> statements and viewing their output in the browser console.",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "language": [
          "python"
        ]
      }
    }
  },
  {
    "displayName": "Debug by using <code>print()</code> statements and viewing their output in the browser console.<br><br>The native Python option does not support <code>_</code> syntax and helpers, except for <code>_items</code> in all-items mode and <code>_item</code> in per-item mode.",
    "name": "notice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "language": [
          "pythonNative"
        ]
      }
    }
  }
]', '[]', '[]', '[
  "main"
]', NULL, 1759383150);
