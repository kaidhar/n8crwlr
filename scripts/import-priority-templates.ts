/**
 * Import Priority Node Templates into Database
 * Phase 2.2B - Creates 50+ high-quality templates for priority nodes
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';
import { TemplateRepository } from '../src/templates/template-repository';

const DB_PATH = process.env.NODE_DB_PATH || './data/n8n-nodes.db';

interface WorkflowTemplate {
  name: string;
  description: string;
  tags: string[];
  complexity: 'simple' | 'medium' | 'advanced';
  nodeTypes: string[];
  workflow: any;
}

// Generate complete workflow from template definition
function createWorkflow(def: any, index: number): any {
  const nodeId = `node-${index}`;
  const triggerId = `trigger-${index}`;

  return {
    name: def.name,
    nodes: [
      {
        parameters: {},
        id: triggerId,
        name: "When clicking \"Test workflow\"",
        type: "n8n-nodes-base.manualTrigger",
        typeVersion: 1,
        position: [250, 300]
      },
      {
        parameters: def.parameters,
        id: nodeId,
        name: def.nodeName || def.name.split(':')[0].trim(),
        type: def.nodeType,
        typeVersion: def.typeVersion || 1,
        position: [450, 300]
      }
    ],
    connections: {
      "When clicking \"Test workflow\"": {
        main: [[{ node: def.nodeName || def.name.split(':')[0].trim(), type: "main", index: 0 }]]
      }
    },
    meta: {
      description: def.description,
      tags: def.tags,
      nodeTypes: [def.nodeType],
      complexity: def.complexity
    }
  };
}

const ALL_TEMPLATES = [
  // HTTP REQUEST (10 templates)
  {
    name: "HTTP: GET with Query Parameters",
    nodeName: "GET Request",
    description: "Simple GET request with query parameters for REST APIs",
    tags: ["http", "api", "get", "rest"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "GET",
      url: "https://api.example.com/users",
      sendQuery: true,
      queryParameters: {
        parameters: [
          { name: "page", value: "1" },
          { name: "limit", value: "10" }
        ]
      }
    }
  },
  {
    name: "HTTP: POST with JSON Body",
    nodeName: "POST Request",
    description: "POST request with JSON body for creating resources",
    tags: ["http", "api", "post", "json", "create"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "POST",
      url: "https://api.example.com/users",
      sendBody: true,
      contentType: "json",
      body: '{"name": "John Doe", "email": "john@example.com"}'
    }
  },
  {
    name: "HTTP: PUT to Update Resource",
    nodeName: "PUT Request",
    description: "PUT request for updating existing resources",
    tags: ["http", "api", "put", "update"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "PUT",
      url: "https://api.example.com/users/123",
      sendBody: true,
      contentType: "json",
      body: '{"name": "John Updated"}'
    }
  },
  {
    name: "HTTP: DELETE Resource",
    nodeName: "DELETE Request",
    description: "DELETE request for removing resources",
    tags: ["http", "api", "delete"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "DELETE",
      url: "https://api.example.com/users/123"
    }
  },
  {
    name: "HTTP: Bearer Token Auth",
    nodeName: "Authenticated Request",
    description: "API request with Bearer token authentication",
    tags: ["http", "api", "auth", "bearer", "security"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "GET",
      url: "https://api.example.com/protected",
      authentication: "genericCredentialType",
      genericAuthType: "httpHeaderAuth"
    }
  },
  {
    name: "HTTP: API Key Authentication",
    nodeName: "API Key Request",
    description: "API request with API key in headers",
    tags: ["http", "api", "auth", "api-key"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "GET",
      url: "https://api.example.com/data",
      sendHeaders: true,
      headerParameters: {
        parameters: [
          { name: "X-API-Key", value: "your-api-key" }
        ]
      }
    }
  },
  {
    name: "HTTP: Retry on Failure",
    nodeName: "Resilient Request",
    description: "API request with automatic retry logic",
    tags: ["http", "api", "retry", "resilience"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "GET",
      url: "https://api.example.com/data",
      options: {
        timeout: 10000,
        retry: {
          retry: {
            maxRetries: 3,
            waitBetweenRetries: 1000
          }
        }
      }
    }
  },
  {
    name: "HTTP: Error Handling",
    nodeName: "Safe Request",
    description: "API request that never throws errors",
    tags: ["http", "api", "error-handling"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "GET",
      url: "https://api.example.com/data",
      options: {
        response: {
          response: {
            neverError: true,
            fullResponse: true
          }
        }
      }
    }
  },
  {
    name: "HTTP: Custom Headers",
    nodeName: "Custom Headers Request",
    description: "API request with custom headers",
    tags: ["http", "api", "headers"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "GET",
      url: "https://api.example.com/data",
      sendHeaders: true,
      headerParameters: {
        parameters: [
          { name: "Accept", value: "application/json" },
          { name: "User-Agent", value: "n8n-automation" }
        ]
      }
    }
  },
  {
    name: "HTTP: Download File",
    nodeName: "Download File",
    description: "Download binary file from URL",
    tags: ["http", "api", "file", "download"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    typeVersion: 4.2,
    parameters: {
      method: "GET",
      url: "https://example.com/file.pdf",
      options: {
        response: {
          response: {
            responseFormat: "file"
          }
        }
      }
    }
  },

  // CODE NODE (10 templates)
  {
    name: "Code: Array to Object",
    nodeName: "Transform Data",
    description: "Transform array of items into keyed object",
    tags: ["code", "transform", "array", "object"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Transform array to object
const result = {};
for (const item of $input.all()) {
  result[item.json.id] = item.json;
}
return [{ json: result }];`
    }
  },
  {
    name: "Code: Filter and Map",
    nodeName: "Filter Data",
    description: "Filter and transform items in one step",
    tags: ["code", "filter", "map", "transform"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Filter and map
const filtered = $input.all()
  .filter(item => item.json.active)
  .map(item => ({
    id: item.json.id,
    name: item.json.name
  }));
return filtered.map(item => ({ json: item }));`
    }
  },
  {
    name: "Code: Calculate Aggregates",
    nodeName: "Calculate Stats",
    description: "Calculate sum, count, average, min, max",
    tags: ["code", "aggregate", "statistics", "analytics"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Calculate aggregates
const values = $input.all().map(item => item.json.value);
return [{
  json: {
    count: values.length,
    sum: values.reduce((a, b) => a + b, 0),
    average: values.reduce((a, b) => a + b, 0) / values.length,
    min: Math.min(...values),
    max: Math.max(...values)
  }
}];`
    }
  },
  {
    name: "Code: Date Formatting",
    nodeName: "Format Dates",
    description: "Parse and format dates",
    tags: ["code", "date", "time", "format"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForEachItem",
      jsCode: `// Format dates
const date = new Date($input.item.json.timestamp);
return {
  json: {
    iso: date.toISOString(),
    readable: date.toLocaleDateString(),
    unix: Math.floor(date.getTime() / 1000)
  }
};`
    }
  },
  {
    name: "Code: Deep Merge Objects",
    nodeName: "Merge Objects",
    description: "Deeply merge multiple objects",
    tags: ["code", "merge", "object", "deep"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Deep merge
function deepMerge(target, source) {
  for (const key in source) {
    if (typeof source[key] === 'object' && !Array.isArray(source[key])) {
      target[key] = deepMerge(target[key] || {}, source[key]);
    } else {
      target[key] = source[key];
    }
  }
  return target;
}
const merged = $input.all().reduce((acc, item) => deepMerge(acc, item.json), {});
return [{ json: merged }];`
    }
  },
  {
    name: "Code: Flatten Array",
    nodeName: "Flatten Array",
    description: "Flatten nested arrays",
    tags: ["code", "flatten", "array"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Flatten arrays
const flattened = $input.all()
  .map(item => item.json.data)
  .flat(Infinity);
return flattened.map(item => ({ json: item }));`
    }
  },
  {
    name: "Code: Group By Property",
    nodeName: "Group Data",
    description: "Group items by property value",
    tags: ["code", "group", "aggregate"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Group by category
const grouped = {};
for (const item of $input.all()) {
  const key = item.json.category;
  if (!grouped[key]) grouped[key] = [];
  grouped[key].push(item.json);
}
return [{ json: grouped }];`
    }
  },
  {
    name: "Code: Remove Duplicates",
    nodeName: "Deduplicate",
    description: "Remove duplicate items by property",
    tags: ["code", "deduplicate", "unique"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Remove duplicates
const seen = new Set();
const unique = $input.all().filter(item => {
  if (seen.has(item.json.id)) return false;
  seen.add(item.json.id);
  return true;
});
return unique;`
    }
  },
  {
    name: "Code: Sort by Multiple Fields",
    nodeName: "Sort Data",
    description: "Sort items by multiple properties",
    tags: ["code", "sort", "order"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Multi-field sort
const sorted = $input.all().map(item => item.json).sort((a, b) => {
  if (a.priority !== b.priority) return b.priority - a.priority;
  return new Date(a.date) - new Date(b.date);
});
return sorted.map(item => ({ json: item }));`
    }
  },
  {
    name: "Code: Extract Emails",
    nodeName: "Extract Emails",
    description: "Extract and validate email addresses",
    tags: ["code", "email", "validation", "regex"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForEachItem",
      jsCode: `// Extract emails
const emailRegex = /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}/g;
const emails = ($input.item.json.text.match(emailRegex) || [])
  .filter(e => e.split('@')[1].includes('.'));
return { json: { emails, count: emails.length } };`
    }
  },

  // SET NODE (5 templates)
  {
    name: "Set: Extract Fields",
    nodeName: "Extract Fields",
    description: "Extract only needed fields from data",
    tags: ["set", "extract", "fields", "transform"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    typeVersion: 3.3,
    parameters: {
      mode: "manual",
      duplicateItem: false,
      assignments: {
        assignments: [
          { id: "1", name: "userId", type: "string", value: "={{ $json.id }}" },
          { id: "2", name: "userName", type: "string", value: "={{ $json.name }}" }
        ]
      }
    }
  },
  {
    name: "Set: Add Timestamp",
    nodeName: "Add Metadata",
    description: "Add timestamp and metadata to items",
    tags: ["set", "timestamp", "metadata"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    typeVersion: 3.3,
    parameters: {
      mode: "manual",
      duplicateItem: true,
      assignments: {
        assignments: [
          { id: "1", name: "processedAt", type: "string", value: "={{ $now.toISO() }}" },
          { id: "2", name: "workflowId", type: "string", value: "={{ $workflow.id }}" }
        ]
      }
    }
  },
  {
    name: "Set: Combine Fields",
    nodeName: "Combine Fields",
    description: "Combine multiple fields into one",
    tags: ["set", "combine", "concat"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    typeVersion: 3.3,
    parameters: {
      mode: "manual",
      duplicateItem: true,
      assignments: {
        assignments: [
          { id: "1", name: "fullName", type: "string", value: "={{ $json.firstName + ' ' + $json.lastName }}" }
        ]
      }
    }
  },
  {
    name: "Set: Type Conversion",
    nodeName: "Convert Types",
    description: "Convert data types (string to number, etc.)",
    tags: ["set", "convert", "type", "cast"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    typeVersion: 3.3,
    parameters: {
      mode: "manual",
      duplicateItem: true,
      assignments: {
        assignments: [
          { id: "1", name: "amount", type: "number", value: "={{ Number($json.amountString) }}" },
          { id: "2", name: "active", type: "boolean", value: "={{ $json.status === 'active' }}" }
        ]
      }
    }
  },
  {
    name: "Set: Normalize Data",
    nodeName: "Normalize Data",
    description: "Standardize data format",
    tags: ["set", "normalize", "standardize"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    typeVersion: 3.3,
    parameters: {
      mode: "manual",
      duplicateItem: false,
      assignments: {
        assignments: [
          { id: "1", name: "email", type: "string", value: "={{ $json.email.toLowerCase().trim() }}" },
          { id: "2", name: "phone", type: "string", value: "={{ $json.phone.replace(/[^0-9]/g, '') }}" }
        ]
      }
    }
  },

  // IF NODE (5 templates)
  {
    name: "IF: Value Check",
    nodeName: "Check Value",
    description: "Check if value meets condition",
    tags: ["if", "condition", "logic"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    typeVersion: 2,
    parameters: {
      conditions: {
        options: {
          leftValue: "",
          caseSensitive: true,
          typeValidation: "strict"
        },
        combinator: "and",
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.status }}",
            rightValue: "active",
            operator: {
              type: "string",
              operation: "equals"
            }
          }
        ]
      }
    }
  },
  {
    name: "IF: Multiple Conditions AND",
    nodeName: "Check Multiple (AND)",
    description: "Check multiple conditions (all must be true)",
    tags: ["if", "condition", "and", "multiple"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    typeVersion: 2,
    parameters: {
      conditions: {
        combinator: "and",
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.status }}",
            rightValue: "active",
            operator: { type: "string", operation: "equals" }
          },
          {
            id: "2",
            leftValue: "={{ $json.age }}",
            rightValue: 18,
            operator: { type: "number", operation: "gte" }
          }
        ]
      }
    }
  },
  {
    name: "IF: Multiple Conditions OR",
    nodeName: "Check Multiple (OR)",
    description: "Check multiple conditions (any can be true)",
    tags: ["if", "condition", "or", "multiple"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    typeVersion: 2,
    parameters: {
      conditions: {
        combinator: "or",
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.priority }}",
            rightValue: "high",
            operator: { type: "string", operation: "equals" }
          },
          {
            id: "2",
            leftValue: "={{ $json.priority }}",
            rightValue: "urgent",
            operator: { type: "string", operation: "equals" }
          }
        ]
      }
    }
  },
  {
    name: "IF: Field Exists Check",
    nodeName: "Check Field Exists",
    description: "Check if field exists and is not empty",
    tags: ["if", "condition", "exists", "validation"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    typeVersion: 2,
    parameters: {
      conditions: {
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.email }}",
            rightValue: "",
            operator: { type: "string", operation: "isNotEmpty" }
          }
        ]
      }
    }
  },
  {
    name: "IF: Regex Pattern Match",
    nodeName: "Check Pattern",
    description: "Check if value matches regex pattern",
    tags: ["if", "condition", "regex", "validation"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.if",
    typeVersion: 2,
    parameters: {
      conditions: {
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.email }}",
            rightValue: "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$",
            operator: { type: "string", operation: "regex" }
          }
        ]
      }
    }
  },

  // WEBHOOK (5 templates)
  {
    name: "Webhook: POST Receiver",
    nodeName: "Webhook",
    description: "Receive POST data via webhook",
    tags: ["webhook", "trigger", "post"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "webhook-endpoint",
      responseMode: "lastNode"
    }
  },
  {
    name: "Webhook: GET with Query",
    nodeName: "Webhook",
    description: "Receive GET requests with query parameters",
    tags: ["webhook", "trigger", "get", "query"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "GET",
      path: "data-endpoint",
      responseMode: "lastNode"
    }
  },
  {
    name: "Webhook: Custom Response",
    nodeName: "Webhook",
    description: "Return custom JSON response",
    tags: ["webhook", "trigger", "response", "json"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "api-endpoint",
      responseMode: "responseNode"
    }
  },
  {
    name: "Webhook: With Authentication",
    nodeName: "Webhook",
    description: "Secure webhook with header authentication",
    tags: ["webhook", "trigger", "auth", "security"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "secure-webhook",
      authentication: "headerAuth",
      responseMode: "lastNode"
    }
  },
  {
    name: "Webhook: File Upload",
    nodeName: "Webhook",
    description: "Receive file uploads via webhook",
    tags: ["webhook", "trigger", "file", "upload"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "file-upload",
      responseMode: "lastNode",
      options: {
        rawBody: false
      }
    }
  },

  // SWITCH (3 templates)
  {
    name: "Switch: Route by Status",
    nodeName: "Route by Status",
    description: "Route items based on status field",
    tags: ["switch", "router", "conditional"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.switch",
    typeVersion: 3,
    parameters: {
      mode: "rules",
      rules: {
        rules: [
          { output: 0, name: "Active", conditions: { conditions: [{ leftValue: "={{ $json.status }}", rightValue: "active", operator: { type: "string", operation: "equals" } }] } },
          { output: 1, name: "Pending", conditions: { conditions: [{ leftValue: "={{ $json.status }}", rightValue: "pending", operator: { type: "string", operation: "equals" } }] } },
          { output: 2, name: "Inactive", conditions: { conditions: [{ leftValue: "={{ $json.status }}", rightValue: "inactive", operator: { type: "string", operation: "equals" } }] } }
        ]
      }
    }
  },
  {
    name: "Switch: Route by Priority",
    nodeName: "Route by Priority",
    description: "Route items based on priority level",
    tags: ["switch", "router", "priority"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.switch",
    typeVersion: 3,
    parameters: {
      mode: "rules",
      rules: {
        rules: [
          { output: 0, name: "High", conditions: { conditions: [{ leftValue: "={{ $json.priority }}", rightValue: "high", operator: { type: "string", operation: "equals" } }] } },
          { output: 1, name: "Medium", conditions: { conditions: [{ leftValue: "={{ $json.priority }}", rightValue: "medium", operator: { type: "string", operation: "equals" } }] } },
          { output: 2, name: "Low", conditions: { conditions: [{ leftValue: "={{ $json.priority }}", rightValue: "low", operator: { type: "string", operation: "equals" } }] } }
        ]
      }
    }
  },
  {
    name: "Switch: Route by Type",
    nodeName: "Route by Type",
    description: "Route items based on type field",
    tags: ["switch", "router", "type"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.switch",
    typeVersion: 3,
    parameters: {
      mode: "rules",
      rules: {
        rules: [
          { output: 0, name: "User", conditions: { conditions: [{ leftValue: "={{ $json.type }}", rightValue: "user", operator: { type: "string", operation: "equals" } }] } },
          { output: 1, name: "Admin", conditions: { conditions: [{ leftValue: "={{ $json.type }}", rightValue: "admin", operator: { type: "string", operation: "equals" } }] } },
          { output: 2, name: "Guest", conditions: { conditions: [{ leftValue: "={{ $json.type }}", rightValue: "guest", operator: { type: "string", operation: "equals" } }] } }
        ]
      }
    }
  },

  // LOOP OVER ITEMS (3 templates)
  {
    name: "Loop: Process Items One by One",
    nodeName: "Loop Over Items",
    description: "Process each item individually in a loop",
    tags: ["loop", "iterate", "batch"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.splitInBatches",
    parameters: {
      batchSize: 1,
      options: {}
    }
  },
  {
    name: "Loop: Batch Processing",
    nodeName: "Loop in Batches",
    description: "Process items in batches of 10",
    tags: ["loop", "iterate", "batch", "bulk"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.splitInBatches",
    parameters: {
      batchSize: 10,
      options: {}
    }
  },
  {
    name: "Loop: Rate Limited Processing",
    nodeName: "Loop with Delay",
    description: "Process items with delay between batches",
    tags: ["loop", "iterate", "rate-limit", "throttle"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.splitInBatches",
    parameters: {
      batchSize: 5,
      options: {
        reset: false
      }
    }
  },

  // MERGE (5 templates)
  {
    name: "Merge: Combine All Data",
    nodeName: "Merge Data",
    description: "Combine data from multiple branches",
    tags: ["merge", "combine", "union"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.merge",
    typeVersion: 2.1,
    parameters: {
      mode: "combine",
      options: {}
    }
  },
  {
    name: "Merge: Join by Key",
    nodeName: "Join by Key",
    description: "Join data from two sources by matching key",
    tags: ["merge", "join", "match"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.merge",
    typeVersion: 2.1,
    parameters: {
      mode: "combine",
      mergeByFields: {
        values: [
          { field1: "id", field2: "userId" }
        ]
      },
      options: {
        fuzzyCompare: false
      }
    }
  },
  {
    name: "Merge: Enrich Data",
    nodeName: "Enrich Data",
    description: "Enrich primary data with additional info",
    tags: ["merge", "enrich", "combine"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.merge",
    typeVersion: 2.1,
    parameters: {
      mode: "combine",
      mergeByFields: {
        values: [
          { field1: "id", field2: "id" }
        ]
      },
      options: {
        includeUnpaired: false
      }
    }
  },
  {
    name: "Merge: Append Data",
    nodeName: "Append Data",
    description: "Append data from second input to first",
    tags: ["merge", "append", "concat"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.merge",
    typeVersion: 2.1,
    parameters: {
      mode: "append",
      options: {}
    }
  },
  {
    name: "Merge: Multiplex Data",
    nodeName: "Multiplex",
    description: "Pass data from first input once all inputs received",
    tags: ["merge", "multiplex", "wait"],
    complexity: "moderate",
    nodeType: "n8n-nodes-base.merge",
    typeVersion: 2.1,
    parameters: {
      mode: "multiplex",
      options: {}
    }
  },

  // FILTER/SORT/LIMIT (5 templates)
  {
    name: "Filter: Keep Active Items",
    nodeName: "Filter Active",
    description: "Filter items to keep only active ones",
    tags: ["filter", "condition"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.filter",
    typeVersion: 2,
    parameters: {
      conditions: {
        conditions: [
          {
            leftValue: "={{ $json.status }}",
            rightValue: "active",
            operator: { type: "string", operation: "equals" }
          }
        ]
      }
    }
  },
  {
    name: "Filter: Remove Duplicates",
    nodeName: "Remove Duplicates",
    description: "Filter out duplicate items by field",
    tags: ["filter", "deduplicate", "unique"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.removeDuplicates",
    parameters: {
      compare: "selectedFields",
      fieldsToCompare: {
        fields: [
          { fieldName: "id" }
        ]
      }
    }
  },
  {
    name: "Sort: By Date Descending",
    nodeName: "Sort by Date",
    description: "Sort items by date (newest first)",
    tags: ["sort", "order", "date"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.sort",
    parameters: {
      sortFieldsUi: {
        sortField: [
          {
            fieldName: "date",
            order: "descending"
          }
        ]
      }
    }
  },
  {
    name: "Sort: By Priority and Date",
    nodeName: "Sort Multi-field",
    description: "Sort by priority then by date",
    tags: ["sort", "order", "multi-field"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.sort",
    parameters: {
      sortFieldsUi: {
        sortField: [
          { fieldName: "priority", order: "descending" },
          { fieldName: "date", order: "ascending" }
        ]
      }
    }
  },
  {
    name: "Limit: Top 10 Items",
    nodeName: "Limit Results",
    description: "Keep only first 10 items",
    tags: ["limit", "truncate", "top"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.limit",
    parameters: {
      maxItems: 10,
      keepMissing: false
    }
  }
];

async function importTemplates() {
  console.log('\n🚀 Importing Priority Node Templates (Phase 2.2B)\n');
  console.log('═'.repeat(60));

  const db = await createDatabaseAdapter(DB_PATH);
  const templateRepo = new TemplateRepository(db);

  let imported = 0;
  let skipped = 0;

  for (let i = 0; i < ALL_TEMPLATES.length; i++) {
    const templateDef = ALL_TEMPLATES[i];
    const workflow = createWorkflow(templateDef, i + 1);

    try {
      // Create template metadata
      const template = {
        workflow_id: 1000 + i, // Unique ID for priority templates
        source: 'training_dataset', // Use training_dataset to match schema constraint
        name: workflow.name,
        workflow_json: JSON.stringify(workflow),
        description: workflow.meta.description,
        node_count: workflow.nodes.length,
        created_at: new Date().toISOString(),
        updated_at: new Date().toISOString(),
        workflow_hash: generateHash(workflow),
        complexity: workflow.meta.complexity,
        tags: workflow.meta.tags.join(','),
        nodes_used: workflow.meta.nodeTypes.join(','),
        categories: workflow.meta.tags[0] || 'automation'
      };

      // Check if already exists
      const existing = db.prepare(
        'SELECT id FROM templates WHERE workflow_hash = ?'
      ).get(template.workflow_hash);

      if (existing) {
        console.log(`  ⏭️  Skipped: ${template.name} (already exists)`);
        skipped++;
        continue;
      }

      // Insert template
      db.prepare(`
        INSERT INTO templates (
          workflow_id, source, name, workflow_json, description, node_count,
          created_at, updated_at, workflow_hash, complexity, tags, nodes_used, categories
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `).run(
        template.workflow_id,
        template.source,
        template.name,
        template.workflow_json,
        template.description,
        template.node_count,
        template.created_at,
        template.updated_at,
        template.workflow_hash,
        template.complexity,
        template.tags,
        template.nodes_used,
        template.categories
      );

      console.log(`  ✅ Imported: ${template.name}`);
      imported++;

    } catch (error) {
      console.error(`  ❌ Failed: ${workflow.name} - ${error}`);
    }
  }

  console.log('\n' + '═'.repeat(60));
  console.log(`✨ Import Complete!`);
  console.log(`  • Imported: ${imported} templates`);
  console.log(`  • Skipped: ${skipped} templates`);
  console.log(`  • Total: ${ALL_TEMPLATES.length} templates processed`);
  console.log('═'.repeat(60) + '\n');

  db.close();
}

function generateHash(workflow: any): string {
  const crypto = require('crypto');
  const str = JSON.stringify(workflow);
  return crypto.createHash('sha256').update(str).digest('hex').substring(0, 16);
}

importTemplates().catch(console.error);
