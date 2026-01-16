/**
 * Template Generator for Priority Nodes
 * Generates high-quality workflow templates for Phase 2.2B
 */

interface TemplateDefinition {
  name: string;
  description: string;
  tags: string[];
  complexity: 'simple' | 'medium' | 'advanced';
  nodeType: string;
  parameters: any;
}

const HTTP_REQUEST_TEMPLATES: TemplateDefinition[] = [
  {
    name: "HTTP Request: Simple GET with Query Parameters",
    description: "Demonstrates a simple GET request with query parameters. Perfect for fetching filtered data from REST APIs.",
    tags: ["http", "api", "get", "query-parameters", "rest"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "GET",
      url: "https://api.example.com/users",
      sendQuery: true,
      queryParameters: {
        parameters: [
          { name: "page", value: "1" },
          { name: "limit", value: "10" },
          { name: "status", value: "active" }
        ]
      }
    }
  },
  {
    name: "HTTP Request: POST with JSON Body",
    description: "Demonstrates POST request with JSON body for creating resources. Common pattern for REST API data submission.",
    tags: ["http", "api", "post", "json", "create", "rest"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "POST",
      url: "https://api.example.com/users",
      sendBody: true,
      bodyParameters: {
        parameters: [
          { name: "name", value: "={{ $json.name }}" },
          { name: "email", value: "={{ $json.email }}" },
          { name: "role", value: "user" }
        ]
      }
    }
  },
  {
    name: "HTTP Request: PUT to Update Resource",
    description: "Demonstrates PUT request for updating existing resources. Includes ID in URL path.",
    tags: ["http", "api", "put", "update", "rest"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "PUT",
      url: "https://api.example.com/users/={{ $json.userId }}",
      sendBody: true,
      bodyParameters: {
        parameters: [
          { name: "name", value: "={{ $json.name }}" },
          { name: "email", value: "={{ $json.email }}" }
        ]
      }
    }
  },
  {
    name: "HTTP Request: DELETE Resource",
    description: "Demonstrates DELETE request for removing resources. Includes error handling.",
    tags: ["http", "api", "delete", "rest"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "DELETE",
      url: "https://api.example.com/users/={{ $json.userId }}",
      options: {
        response: {
          response: {
            neverError: false
          }
        }
      }
    }
  },
  {
    name: "HTTP Request: Bearer Token Authentication",
    description: "Demonstrates Bearer token authentication for secured APIs. Token passed in Authorization header.",
    tags: ["http", "api", "auth", "bearer", "token", "security"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "GET",
      url: "https://api.example.com/protected/data",
      authentication: "genericCredentialType",
      genericAuthType: "httpHeaderAuth",
      sendHeaders: true,
      headerParameters: {
        parameters: [
          { name: "Authorization", value: "Bearer {{ $credentials.accessToken }}" }
        ]
      }
    }
  },
  {
    name: "HTTP Request: API Key Authentication",
    description: "Demonstrates API key authentication. Common for many third-party APIs.",
    tags: ["http", "api", "auth", "api-key", "security"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "GET",
      url: "https://api.example.com/data",
      sendHeaders: true,
      headerParameters: {
        parameters: [
          { name: "X-API-Key", value: "={{ $credentials.apiKey }}" }
        ]
      }
    }
  },
  {
    name: "HTTP Request: Paginated API with Loop",
    description: "Demonstrates fetching all pages from a paginated API using Loop node.",
    tags: ["http", "api", "pagination", "loop", "bulk"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "GET",
      url: "https://api.example.com/users",
      sendQuery: true,
      queryParameters: {
        parameters: [
          { name: "page", value: "={{ $json.page }}" },
          { name: "limit", value: "100" }
        ]
      }
    }
  },
  {
    name: "HTTP Request: Rate Limited API with Wait",
    description: "Demonstrates handling rate-limited APIs with wait node between requests.",
    tags: ["http", "api", "rate-limit", "wait", "throttle"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "GET",
      url: "https://api.example.com/data/={{ $json.id }}",
      options: {
        timeout: 30000,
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
    name: "HTTP Request: Error Handling Pattern",
    description: "Demonstrates proper error handling with try-catch pattern using error outputs.",
    tags: ["http", "api", "error-handling", "resilience"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "GET",
      url: "https://api.example.com/data",
      options: {
        response: {
          response: {
            neverError: true
          }
        }
      }
    }
  },
  {
    name: "HTTP Request: Webhook Callback Pattern",
    description: "Demonstrates making a callback request after processing webhook data.",
    tags: ["http", "api", "webhook", "callback"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.httpRequest",
    parameters: {
      method: "POST",
      url: "={{ $json.callback_url }}",
      sendBody: true,
      bodyParameters: {
        parameters: [
          { name: "status", value: "completed" },
          { name: "result", value: "={{ $json.result }}" }
        ]
      }
    }
  }
];

const CODE_NODE_TEMPLATES: TemplateDefinition[] = [
  {
    name: "Code: Data Transformation (Array to Object)",
    description: "Transform array of items into a keyed object for easy lookups.",
    tags: ["code", "transform", "array", "object", "map"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Transform array to object keyed by ID
const result = {};
for (const item of $input.all()) {
  result[item.json.id] = item.json;
}
return [{ json: result }];`
    }
  },
  {
    name: "Code: Filter and Map Combined",
    description: "Filter items based on condition and transform in one step.",
    tags: ["code", "filter", "map", "transform"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Filter active users and extract specific fields
const activeUsers = $input.all()
  .filter(item => item.json.status === 'active')
  .map(item => ({
    id: item.json.id,
    name: item.json.name,
    email: item.json.email
  }));

return activeUsers.map(user => ({ json: user }));`
    }
  },
  {
    name: "Code: Aggregate Data (Sum, Count, Average)",
    description: "Calculate aggregates like sum, count, average from array of items.",
    tags: ["code", "aggregate", "sum", "count", "average", "analytics"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Calculate aggregates
const items = $input.all();
const values = items.map(item => item.json.value);

return [{
  json: {
    count: items.length,
    sum: values.reduce((a, b) => a + b, 0),
    average: values.reduce((a, b) => a + b, 0) / items.length,
    min: Math.min(...values),
    max: Math.max(...values)
  }
}];`
    }
  },
  {
    name: "Code: Date Formatting and Manipulation",
    description: "Parse, format, and manipulate dates using JavaScript Date methods.",
    tags: ["code", "date", "time", "format", "parse"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForEachItem",
      jsCode: `// Format and manipulate dates
const date = new Date($input.item.json.timestamp);

return {
  json: {
    formatted: date.toISOString(),
    readableDate: date.toLocaleDateString('en-US'),
    readableTime: date.toLocaleTimeString('en-US'),
    unix: Math.floor(date.getTime() / 1000),
    dayOfWeek: date.toLocaleDateString('en-US', { weekday: 'long' }),
    relative: 'TODO: Add relative time calculation'
  }
};`
    }
  },
  {
    name: "Code: Deep Object Merge",
    description: "Merge multiple objects deeply, combining nested properties.",
    tags: ["code", "merge", "object", "deep", "combine"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Deep merge objects
function deepMerge(target, source) {
  for (const key in source) {
    if (source[key] && typeof source[key] === 'object' && !Array.isArray(source[key])) {
      target[key] = deepMerge(target[key] || {}, source[key]);
    } else {
      target[key] = source[key];
    }
  }
  return target;
}

const items = $input.all();
const merged = items.reduce((acc, item) => deepMerge(acc, item.json), {});

return [{ json: merged }];`
    }
  },
  {
    name: "Code: Flatten Nested Array",
    description: "Flatten deeply nested arrays into a single-level array.",
    tags: ["code", "flatten", "array", "nested", "transform"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Flatten nested arrays
function flatten(arr, depth = Infinity) {
  return arr.flat(depth);
}

const items = $input.all();
const nestedArray = items.map(item => item.json.data);
const flattened = flatten(nestedArray);

return flattened.map(item => ({ json: item }));`
    }
  },
  {
    name: "Code: Group By Property",
    description: "Group array items by a specific property value.",
    tags: ["code", "group", "aggregate", "categorize"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Group items by property
const items = $input.all();
const grouped = {};

for (const item of items) {
  const key = item.json.category;
  if (!grouped[key]) {
    grouped[key] = [];
  }
  grouped[key].push(item.json);
}

return [{ json: grouped }];`
    }
  },
  {
    name: "Code: Deduplicate Array",
    description: "Remove duplicate items from array based on unique property.",
    tags: ["code", "deduplicate", "unique", "filter"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Remove duplicates by ID
const items = $input.all();
const seen = new Set();
const unique = [];

for (const item of items) {
  const id = item.json.id;
  if (!seen.has(id)) {
    seen.add(id);
    unique.push(item.json);
  }
}

return unique.map(item => ({ json: item }));`
    }
  },
  {
    name: "Code: Sort Array by Multiple Fields",
    description: "Sort items by multiple properties with custom sort logic.",
    tags: ["code", "sort", "order", "multi-field"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForAllItems",
      jsCode: `// Sort by multiple fields
const items = $input.all().map(item => item.json);

items.sort((a, b) => {
  // Sort by priority (descending), then by date (ascending)
  if (a.priority !== b.priority) {
    return b.priority - a.priority;
  }
  return new Date(a.date) - new Date(b.date);
});

return items.map(item => ({ json: item }));`
    }
  },
  {
    name: "Code: Extract and Validate Email Addresses",
    description: "Extract email addresses from text and validate format.",
    tags: ["code", "email", "validation", "regex", "extract"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.code",
    parameters: {
      mode: "runOnceForEachItem",
      jsCode: `// Extract and validate emails
const text = $input.item.json.text;
const emailRegex = /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}/g;
const emails = text.match(emailRegex) || [];

const validEmails = emails.filter(email => {
  const parts = email.split('@');
  return parts.length === 2 && parts[1].includes('.');
});

return {
  json: {
    found: emails,
    valid: validEmails,
    count: validEmails.length
  }
};`
    }
  }
];

const SET_NODE_TEMPLATES: TemplateDefinition[] = [
  {
    name: "Set: Extract Specific Fields",
    description: "Extract only needed fields from incoming data, renaming if necessary.",
    tags: ["set", "extract", "fields", "map", "transform"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    parameters: {
      mode: "manual",
      duplicateItem: false,
      assignments: {
        assignments: [
          { id: "1", name: "userId", type: "string", value: "={{ $json.id }}" },
          { id: "2", name: "userName", type: "string", value: "={{ $json.name }}" },
          { id: "3", name: "userEmail", type: "string", value: "={{ $json.email }}" }
        ]
      }
    }
  },
  {
    name: "Set: Add Timestamp and Metadata",
    description: "Add current timestamp and workflow metadata to items.",
    tags: ["set", "timestamp", "metadata", "enrich"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    parameters: {
      mode: "manual",
      duplicateItem: true,
      assignments: {
        assignments: [
          { id: "1", name: "processedAt", type: "string", value: "={{ $now.toISO() }}" },
          { id: "2", name: "workflowId", type: "string", value: "={{ $workflow.id }}" },
          { id: "3", name: "source", type: "string", value: "n8n-automation" }
        ]
      }
    }
  },
  {
    name: "Set: Combine Multiple Fields",
    description: "Combine multiple fields into a single formatted field.",
    tags: ["set", "combine", "concat", "format"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    parameters: {
      mode: "manual",
      duplicateItem: true,
      assignments: {
        assignments: [
          { id: "1", name: "fullName", type: "string", value: "={{ $json.firstName + ' ' + $json.lastName }}" },
          { id: "2", name: "displayEmail", type: "string", value: "={{ $json.name + ' <' + $json.email + '>' }}" }
        ]
      }
    }
  },
  {
    name: "Set: Type Conversion",
    description: "Convert data types (string to number, parse JSON, etc.).",
    tags: ["set", "convert", "type", "parse", "cast"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    parameters: {
      mode: "manual",
      duplicateItem: true,
      assignments: {
        assignments: [
          { id: "1", name: "amount", type: "number", value: "={{ Number($json.amountString) }}" },
          { id: "2", name: "active", type: "boolean", value: "={{ $json.status === 'active' }}" },
          { id: "3", name: "parsedData", type: "object", value: "={{ JSON.parse($json.jsonString) }}" }
        ]
      }
    }
  },
  {
    name: "Set: Normalize Data Format",
    description: "Standardize data format for consistent downstream processing.",
    tags: ["set", "normalize", "standardize", "format"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.set",
    parameters: {
      mode: "manual",
      duplicateItem: false,
      assignments: {
        assignments: [
          { id: "1", name: "email", type: "string", value: "={{ $json.email.toLowerCase().trim() }}" },
          { id: "2", name: "phone", type: "string", value: "={{ $json.phone.replace(/[^0-9]/g, '') }}" },
          { id: "3", name: "date", type: "string", value: "={{ $json.date.substring(0, 10) }}" }
        ]
      }
    }
  }
];

const IF_NODE_TEMPLATES: TemplateDefinition[] = [
  {
    name: "IF: Simple Value Check",
    description: "Check if a value meets a condition (equals, greater than, contains, etc.).",
    tags: ["if", "condition", "logic", "branch"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    parameters: {
      conditions: {
        string: [
          {
            value1: "={{ $json.status }}",
            operation: "equals",
            value2: "active"
          }
        ]
      }
    }
  },
  {
    name: "IF: Multiple Conditions (AND)",
    description: "Check multiple conditions that all must be true.",
    tags: ["if", "condition", "and", "logic", "multiple"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    parameters: {
      conditions: {
        combineOperation: "all",
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.status }}",
            rightValue: "active",
            operation: "equals"
          },
          {
            id: "2",
            leftValue: "={{ $json.age }}",
            rightValue: 18,
            operation: "largerEqual"
          }
        ]
      }
    }
  },
  {
    name: "IF: Multiple Conditions (OR)",
    description: "Check multiple conditions where any can be true.",
    tags: ["if", "condition", "or", "logic", "multiple"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    parameters: {
      conditions: {
        combineOperation: "any",
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.priority }}",
            rightValue: "high",
            operation: "equals"
          },
          {
            id: "2",
            leftValue: "={{ $json.priority }}",
            rightValue: "urgent",
            operation: "equals"
          }
        ]
      }
    }
  },
  {
    name: "IF: Check if Field Exists",
    description: "Check if a field exists and is not empty.",
    tags: ["if", "condition", "exists", "empty", "validation"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.if",
    parameters: {
      conditions: {
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.email }}",
            rightValue: "",
            operation: "notEmpty"
          }
        ]
      }
    }
  },
  {
    name: "IF: Regex Pattern Match",
    description: "Check if a value matches a regular expression pattern.",
    tags: ["if", "condition", "regex", "pattern", "validation"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.if",
    parameters: {
      conditions: {
        conditions: [
          {
            id: "1",
            leftValue: "={{ $json.email }}",
            rightValue: "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$",
            operation: "regex"
          }
        ]
      }
    }
  }
];

const WEBHOOK_NODE_TEMPLATES: TemplateDefinition[] = [
  {
    name: "Webhook: Simple POST Receiver",
    description: "Receive POST data from external services via webhook.",
    tags: ["webhook", "trigger", "post", "receive"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "webhook-endpoint",
      responseMode: "lastNode",
      options: {}
    }
  },
  {
    name: "Webhook: With Authentication",
    description: "Secure webhook endpoint with header authentication.",
    tags: ["webhook", "trigger", "auth", "security"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "secure-webhook",
      authentication: "headerAuth",
      responseMode: "lastNode",
      options: {
        rawBody: false
      }
    }
  },
  {
    name: "Webhook: GET with Query Parameters",
    description: "Receive GET requests and extract query parameters.",
    tags: ["webhook", "trigger", "get", "query"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "GET",
      path: "data-endpoint",
      responseMode: "lastNode",
      options: {}
    }
  },
  {
    name: "Webhook: Custom Response",
    description: "Return custom JSON response from webhook.",
    tags: ["webhook", "trigger", "response", "custom"],
    complexity: "simple",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "api-endpoint",
      responseMode: "responseNode",
      options: {
        responseHeaders: {
          entries: [
            { name: "Content-Type", value: "application/json" }
          ]
        }
      }
    }
  },
  {
    name: "Webhook: File Upload Handler",
    description: "Receive file uploads via multipart/form-data.",
    tags: ["webhook", "trigger", "file", "upload", "multipart"],
    complexity: "medium",
    nodeType: "n8n-nodes-base.webhook",
    parameters: {
      httpMethod: "POST",
      path: "file-upload",
      responseMode: "lastNode",
      options: {
        rawBody: false,
        responseData: "allEntries"
      }
    }
  }
];

console.log('Template definitions created!');
console.log(`HTTP Request: ${HTTP_REQUEST_TEMPLATES.length} templates`);
console.log(`Code Node: ${CODE_NODE_TEMPLATES.length} templates`);
console.log(`Set Node: ${SET_NODE_TEMPLATES.length} templates`);
console.log(`IF Node: ${IF_NODE_TEMPLATES.length} templates`);
console.log(`Webhook: ${WEBHOOK_NODE_TEMPLATES.length} templates`);
console.log(`Total: ${HTTP_REQUEST_TEMPLATES.length + CODE_NODE_TEMPLATES.length + SET_NODE_TEMPLATES.length + IF_NODE_TEMPLATES.length + WEBHOOK_NODE_TEMPLATES.length} templates`);
