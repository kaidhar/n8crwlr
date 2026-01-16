-- Node Data Import for Cloudflare D1 (Part 191/525)
-- Generated: 2025-10-03T05:06:10.057Z
-- Nodes 191-191 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.jenkins', 'n8n-nodes-base', 'Jenkins', 'Consume Jenkins API', 'output', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "job",
    "options": [
      {
        "name": "Build",
        "value": "build"
      },
      {
        "name": "Instance",
        "value": "instance"
      },
      {
        "name": "Job",
        "value": "job"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "trigger",
    "description": "Possible operations",
    "options": [
      {
        "name": "Copy",
        "value": "copy",
        "description": "Copy a specific job",
        "action": "Copy a job"
      },
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new job",
        "action": "Create a job"
      },
      {
        "name": "Trigger",
        "value": "trigger",
        "description": "Trigger a specific job",
        "action": "Trigger a job"
      },
      {
        "name": "Trigger with Parameters",
        "value": "triggerParams",
        "description": "Trigger a specific job",
        "action": "Trigger a job with parameters"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "job"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Make sure the job is setup to support triggering with parameters. <a href=\"https://wiki.jenkins.io/display/JENKINS/Parameterized+Build\" target=\"_blank\">More info</a>",
    "name": "triggerParamsNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "job"
        ],
        "operation": [
          "triggerParams"
        ]
      }
    }
  },
  {
    "displayName": "Job Name or ID",
    "name": "job",
    "type": "options",
    "default": "",
    "description": "Name of the job. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "job"
        ],
        "operation": [
          "trigger",
          "triggerParams",
          "copy"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getJobs"
    }
  },
  {
    "displayName": "Parameters",
    "name": "param",
    "type": "fixedCollection",
    "default": {},
    "description": "Parameters for Jenkins job",
    "options": [
      {
        "name": "params",
        "displayName": "Parameters",
        "values": [
          {
            "displayName": "Name or ID",
            "name": "name",
            "type": "options",
            "description": "Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>",
            "typeOptions": {
              "loadOptionsMethod": "getJobParameters",
              "loadOptionsDependsOn": [
                "job"
              ]
            },
            "default": ""
          },
          {
            "displayName": "Value",
            "name": "value",
            "type": "string",
            "default": ""
          }
        ]
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "job"
        ],
        "operation": [
          "triggerParams"
        ]
      }
    },
    "typeOptions": {
      "multipleValues": true
    }
  },
  {
    "displayName": "New Job Name",
    "name": "newJob",
    "type": "string",
    "default": "",
    "description": "Name of the new Jenkins job",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "job"
        ],
        "operation": [
          "copy",
          "create"
        ]
      }
    }
  },
  {
    "displayName": "XML",
    "name": "xml",
    "type": "string",
    "default": "",
    "description": "XML of Jenkins config",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "job"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "To get the XML of an existing job, add ‘config.xml’ to the end of the job URL",
    "name": "createNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "job"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "safeRestart",
    "description": "Jenkins instance operations",
    "options": [
      {
        "name": "Cancel Quiet Down",
        "value": "cancelQuietDown",
        "description": "Cancel quiet down state",
        "action": "Cancel Quiet Down an instance"
      },
      {
        "name": "Quiet Down",
        "value": "quietDown",
        "description": "Put Jenkins in quiet mode, no builds can be started, Jenkins is ready for shutdown",
        "action": "Quiet Down an instance"
      },
      {
        "name": "Restart",
        "value": "restart",
        "description": "Restart Jenkins immediately on environments where it is possible",
        "action": "Restart an instance"
      },
      {
        "name": "Safely Restart",
        "value": "safeRestart",
        "description": "Restart Jenkins once no jobs are running on environments where it is possible",
        "action": "Safely Restart an instance"
      },
      {
        "name": "Safely Shutdown",
        "value": "safeExit",
        "description": "Shutdown once no jobs are running",
        "action": "Safely Shutdown an instance"
      },
      {
        "name": "Shutdown",
        "value": "exit",
        "description": "Shutdown Jenkins immediately",
        "action": "Shutdown an instance"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "instance"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Reason",
    "name": "reason",
    "type": "string",
    "default": "",
    "description": "Freeform reason for quiet down mode",
    "displayOptions": {
      "show": {
        "resource": [
          "instance"
        ],
        "operation": [
          "quietDown"
        ]
      }
    }
  },
  {
    "displayName": "Instance operation can shutdown Jenkins instance and make it unresponsive. Some commands may not be available depending on instance implementation.",
    "name": "instanceNotice",
    "type": "notice",
    "default": "",
    "displayOptions": {
      "show": {
        "resource": [
          "instance"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "List Builds",
        "action": "Get many builds"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "build"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Job Name or ID",
    "name": "job",
    "type": "options",
    "default": "",
    "description": "Name of the job. Choose from the list, or specify an ID using an <a href=\"https://docs.n8n.io/code/expressions/\">expression</a>.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "build"
        ],
        "operation": [
          "getAll"
        ]
      }
    },
    "typeOptions": {
      "loadOptionsMethod": "getJobs"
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
          "build"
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "build"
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
  }
]', '[
  {
    "operation": "copy",
    "name": "Copy",
    "description": "Copy a specific job"
  },
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new job"
  },
  {
    "operation": "trigger",
    "name": "Trigger",
    "description": "Trigger a specific job"
  },
  {
    "operation": "triggerParams",
    "name": "Trigger with Parameters",
    "description": "Trigger a specific job"
  }
]', '[
  {
    "name": "jenkinsApi",
    "required": true,
    "testedBy": "jenkinApiCredentialTest"
  }
]', '[
  "main"
]', NULL, 1759383152);
