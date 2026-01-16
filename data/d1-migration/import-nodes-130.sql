-- Node Data Import for Cloudflare D1 (Part 130/525)
-- Generated: 2025-10-03T05:06:09.667Z
-- Nodes 130-130 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.git', 'n8n-nodes-base', 'Git', 'Control git.', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Authentication",
    "name": "authentication",
    "type": "options",
    "default": "none",
    "description": "The way to authenticate",
    "options": [
      {
        "name": "Authenticate",
        "value": "gitPassword"
      },
      {
        "name": "None",
        "value": "none"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "clone",
          "push"
        ]
      }
    }
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "log",
    "options": [
      {
        "name": "Add",
        "value": "add",
        "description": "Add a file or folder to commit",
        "action": "Add a file or folder to commit"
      },
      {
        "name": "Add Config",
        "value": "addConfig",
        "description": "Add configuration property",
        "action": "Add configuration property"
      },
      {
        "name": "Clone",
        "value": "clone",
        "description": "Clone a repository",
        "action": "Clone a repository"
      },
      {
        "name": "Commit",
        "value": "commit",
        "description": "Commit files or folders to git",
        "action": "Commit files or folders to git"
      },
      {
        "name": "Fetch",
        "value": "fetch",
        "description": "Fetch from remote repository",
        "action": "Fetch from remote repository"
      },
      {
        "name": "List Config",
        "value": "listConfig",
        "description": "Return current configuration",
        "action": "Return current configuration"
      },
      {
        "name": "Log",
        "value": "log",
        "description": "Return git commit history",
        "action": "Return git commit history"
      },
      {
        "name": "Pull",
        "value": "pull",
        "description": "Pull from remote repository",
        "action": "Pull from remote repository"
      },
      {
        "name": "Push",
        "value": "push",
        "description": "Push to remote repository",
        "action": "Push to remote repository"
      },
      {
        "name": "Push Tags",
        "value": "pushTags",
        "description": "Push Tags to remote repository",
        "action": "Push tags to remote repository"
      },
      {
        "name": "Status",
        "value": "status",
        "description": "Return status of current repository",
        "action": "Return status of current repository"
      },
      {
        "name": "Switch Branch",
        "value": "switchBranch",
        "description": "Switch to a different branch",
        "action": "Switch to a different branch"
      },
      {
        "name": "Tag",
        "value": "tag",
        "description": "Create a new tag",
        "action": "Create a new tag"
      },
      {
        "name": "User Setup",
        "value": "userSetup",
        "description": "Set the user",
        "action": "Set up a user"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Repository Path",
    "name": "repositoryPath",
    "type": "string",
    "default": "",
    "description": "Local path of the git repository to operate on",
    "required": true,
    "displayOptions": {
      "hide": {
        "operation": [
          "clone"
        ]
      }
    }
  },
  {
    "displayName": "New Repository Path",
    "name": "repositoryPath",
    "type": "string",
    "default": "",
    "description": "Local path to which the git repository should be cloned into",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "clone"
        ]
      }
    }
  },
  {
    "displayName": "Paths to Add",
    "name": "pathsToAdd",
    "type": "string",
    "default": "",
    "description": "Comma-separated list of paths (absolute or relative to Repository Path) of files or folders to add",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "add"
        ]
      }
    }
  },
  {
    "displayName": "Key",
    "name": "key",
    "type": "string",
    "default": "",
    "description": "Name of the key to set",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "addConfig"
        ]
      }
    }
  },
  {
    "displayName": "Value",
    "name": "value",
    "type": "string",
    "default": "",
    "description": "Value of the key to set",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "addConfig"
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
        "displayName": "Mode",
        "name": "mode",
        "type": "options",
        "options": [
          {
            "name": "Append",
            "value": "append"
          },
          {
            "name": "Set",
            "value": "set"
          }
        ],
        "default": "set",
        "description": "Append setting rather than set it in the local config"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "addConfig"
        ]
      }
    }
  },
  {
    "displayName": "Source Repository",
    "name": "sourceRepository",
    "type": "string",
    "default": "",
    "description": "The URL or path of the repository to clone",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "clone"
        ]
      }
    }
  },
  {
    "displayName": "Message",
    "name": "message",
    "type": "string",
    "default": "",
    "description": "The commit message to use",
    "displayOptions": {
      "show": {
        "operation": [
          "commit"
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
        "displayName": "Branch",
        "name": "branch",
        "type": "string",
        "default": "",
        "placeholder": "main",
        "description": "The branch to switch to before committing. If empty or not set, will commit to current branch."
      },
      {
        "displayName": "Paths to Add",
        "name": "pathsToAdd",
        "type": "string",
        "default": "",
        "placeholder": "/data/file1.json",
        "description": "Comma-separated list of paths (absolute or relative to Repository Path) of files or folders to commit. If not set will all \"added\" files and folders be committed."
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "commit"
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
          "log"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 100,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "log"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Options",
    "name": "options",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "File",
        "name": "file",
        "type": "string",
        "default": "README.md",
        "description": "The path (absolute or relative to Repository Path) of file or folder to get the history of"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "log"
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
        "displayName": "Branch",
        "name": "branch",
        "type": "string",
        "default": "",
        "placeholder": "main",
        "description": "The branch to switch to before pushing. If empty or not set, will push current branch."
      },
      {
        "displayName": "Target Repository",
        "name": "targetRepository",
        "type": "string",
        "default": "",
        "placeholder": "https://github.com/n8n-io/n8n",
        "description": "The URL or path of the repository to push to"
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "push"
        ]
      }
    }
  },
  {
    "displayName": "Branch Name",
    "name": "branchName",
    "type": "string",
    "default": "",
    "description": "The name of the branch to switch to",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "switchBranch"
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
        "displayName": "Create Branch If Not Exists",
        "name": "createBranch",
        "type": "boolean",
        "default": true,
        "description": "Whether to create the branch if it does not exist"
      },
      {
        "displayName": "Start Point",
        "name": "startPoint",
        "type": "string",
        "default": "",
        "placeholder": "main",
        "description": "The commit/branch/tag to create the new branch from. If not set, creates from current HEAD.",
        "displayOptions": {
          "show": {
            "createBranch": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Force Switch",
        "name": "force",
        "type": "boolean",
        "default": false,
        "description": "Whether to force the branch switch, discarding any local changes"
      },
      {
        "displayName": "Set Upstream",
        "name": "setUpstream",
        "type": "boolean",
        "default": false,
        "description": "Whether to set up tracking to a remote branch when creating a new branch",
        "displayOptions": {
          "show": {
            "createBranch": [
              true
            ]
          }
        }
      },
      {
        "displayName": "Remote Name",
        "name": "remoteName",
        "type": "string",
        "default": "origin",
        "placeholder": "origin",
        "description": "The name of the remote to track",
        "displayOptions": {
          "show": {
            "createBranch": [
              true
            ],
            "setUpstream": [
              true
            ]
          }
        }
      }
    ],
    "displayOptions": {
      "show": {
        "operation": [
          "switchBranch"
        ]
      }
    }
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The name of the tag to create",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "tag"
        ]
      }
    }
  }
]', '[
  {
    "operation": "add",
    "name": "Add",
    "description": "Add a file or folder to commit"
  },
  {
    "operation": "addConfig",
    "name": "Add Config",
    "description": "Add configuration property"
  },
  {
    "operation": "clone",
    "name": "Clone",
    "description": "Clone a repository"
  },
  {
    "operation": "commit",
    "name": "Commit",
    "description": "Commit files or folders to git"
  },
  {
    "operation": "fetch",
    "name": "Fetch",
    "description": "Fetch from remote repository"
  },
  {
    "operation": "listConfig",
    "name": "List Config",
    "description": "Return current configuration"
  },
  {
    "operation": "log",
    "name": "Log",
    "description": "Return git commit history"
  },
  {
    "operation": "pull",
    "name": "Pull",
    "description": "Pull from remote repository"
  },
  {
    "operation": "push",
    "name": "Push",
    "description": "Push to remote repository"
  },
  {
    "operation": "pushTags",
    "name": "Push Tags",
    "description": "Push Tags to remote repository"
  },
  {
    "operation": "status",
    "name": "Status",
    "description": "Return status of current repository"
  },
  {
    "operation": "switchBranch",
    "name": "Switch Branch",
    "description": "Switch to a different branch"
  },
  {
    "operation": "tag",
    "name": "Tag",
    "description": "Create a new tag"
  },
  {
    "operation": "userSetup",
    "name": "User Setup",
    "description": "Set the user"
  }
]', '[
  {
    "name": "gitPassword",
    "required": true,
    "displayOptions": {
      "show": {
        "authentication": [
          "gitPassword"
        ]
      }
    }
  }
]', '[
  "main"
]', NULL, 1759383151);
