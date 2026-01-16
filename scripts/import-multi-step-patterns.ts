/**
 * Import Multi-Step Automation Patterns into Database
 * Phase 2.3B - Creates 6+ complete multi-step workflow patterns
 */

import { createDatabaseAdapter } from '../src/database/database-adapter';

const DB_PATH = process.env.NODE_DB_PATH || './data/nodes.db';

interface PatternWorkflow {
  name: string;
  description: string;
  tags: string[];
  complexity: 'simple' | 'moderate' | 'advanced';
  nodes: any[];
  connections: any;
}

const MULTI_STEP_PATTERNS: PatternWorkflow[] = [
  // Pattern 1: Data Fetch → Transform → Store
  {
    name: "Pattern: Fetch-Transform-Store",
    description: "Fetch data from API, transform it, and store in database or spreadsheet. Common pattern for data synchronization and ETL workflows.",
    tags: ["pattern", "fetch", "transform", "store", "etl", "sync"],
    complexity: "moderate",
    nodes: [
      {
        id: "schedule",
        name: "Every Hour",
        type: "n8n-nodes-base.scheduleTrigger",
        typeVersion: 1.1,
        position: [250, 300],
        parameters: {
          rule: {
            interval: [{ field: "hours", hoursInterval: 1 }]
          }
        }
      },
      {
        id: "fetch",
        name: "Fetch from API",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [450, 300],
        parameters: {
          method: "GET",
          url: "https://api.example.com/data",
          sendQuery: true,
          queryParameters: {
            parameters: [
              { name: "updated_since", value: "={{ $now.minus({hours: 1}).toISO() }}" },
              { name: "limit", value: "100" }
            ]
          },
          options: {
            retry: {
              retry: {
                maxRetries: 3,
                waitBetweenRetries: 2000
              }
            }
          }
        },
        retryOnFail: true,
        onError: "continueErrorOutput"
      },
      {
        id: "transform",
        name: "Transform Data",
        type: "n8n-nodes-base.code",
        typeVersion: 2,
        position: [650, 300],
        parameters: {
          mode: "runOnceForAllItems",
          jsCode: `// Transform and validate data
const transformed = $input.all()
  .filter(item => item.json.status === 'active')
  .map(item => ({
    id: item.json.id,
    name: item.json.name,
    email: item.json.email?.toLowerCase(),
    created_at: new Date(item.json.created_at).toISOString(),
    updated_at: new Date().toISOString(),
    source: 'api_sync'
  }));

return transformed.map(item => ({ json: item }));`
        }
      },
      {
        id: "store",
        name: "Store in Google Sheets",
        type: "n8n-nodes-base.googleSheets",
        typeVersion: 4,
        position: [850, 300],
        parameters: {
          operation: "appendOrUpdate",
          sheetId: "={{ $json.sheetId }}",
          range: "A:G",
          dataMode: "autoMapInputData",
          options: {
            useAppend: true
          }
        }
      },
      {
        id: "error-handler",
        name: "Log Error",
        type: "n8n-nodes-base.set",
        typeVersion: 3.3,
        position: [650, 450],
        parameters: {
          mode: "manual",
          assignments: {
            assignments: [
              { name: "error_time", type: "string", value: "={{ $now.toISO() }}" },
              { name: "error_message", type: "string", value: "={{ $json.message }}" },
              { name: "workflow_id", type: "string", value: "={{ $workflow.id }}" }
            ]
          }
        }
      }
    ],
    connections: {
      "Every Hour": {
        main: [[{ node: "Fetch from API", type: "main", index: 0 }]]
      },
      "Fetch from API": {
        main: [[{ node: "Transform Data", type: "main", index: 0 }]],
        error: [[{ node: "Log Error", type: "error", index: 0 }]]
      },
      "Transform Data": {
        main: [[{ node: "Store in Google Sheets", type: "main", index: 0 }]]
      }
    }
  },

  // Pattern 2: Webhook → Process → Notify
  {
    name: "Pattern: Webhook-Process-Notify",
    description: "Receive webhook data, process it, and send notifications. Common for real-time event processing and alerts.",
    tags: ["pattern", "webhook", "process", "notify", "realtime"],
    complexity: "moderate",
    nodes: [
      {
        id: "webhook",
        name: "Webhook Trigger",
        type: "n8n-nodes-base.webhook",
        typeVersion: 1.1,
        position: [250, 300],
        parameters: {
          httpMethod: "POST",
          path: "process-event",
          responseMode: "lastNode"
        }
      },
      {
        id: "validate",
        name: "Validate Input",
        type: "n8n-nodes-base.if",
        typeVersion: 2,
        position: [450, 300],
        parameters: {
          conditions: {
            combinator: "and",
            conditions: [
              {
                id: "1",
                leftValue: "={{ $json.event_type }}",
                rightValue: "",
                operator: { type: "string", operation: "isNotEmpty" }
              },
              {
                id: "2",
                leftValue: "={{ $json.user_id }}",
                rightValue: "",
                operator: { type: "string", operation: "isNotEmpty" }
              }
            ]
          }
        }
      },
      {
        id: "process",
        name: "Process Event",
        type: "n8n-nodes-base.code",
        typeVersion: 2,
        position: [650, 250],
        parameters: {
          mode: "runOnceForEachItem",
          jsCode: `// Process the event
const event = $input.item.json;

// Determine notification priority
let priority = 'normal';
if (event.event_type === 'error' || event.event_type === 'critical') {
  priority = 'high';
} else if (event.event_type === 'warning') {
  priority = 'medium';
}

// Format notification message
const message = {
  title: event.event_type.toUpperCase() + ': ' + event.title,
  body: event.description,
  priority: priority,
  user_id: event.user_id,
  timestamp: new Date().toISOString(),
  metadata: {
    source: event.source || 'webhook',
    event_id: event.id
  }
};

return { json: message };`
        }
      },
      {
        id: "notify-slack",
        name: "Notify Slack",
        type: "n8n-nodes-base.slack",
        typeVersion: 2.1,
        position: [850, 200],
        parameters: {
          resource: "message",
          operation: "post",
          channel: "={{ $json.priority === 'high' ? '#alerts' : '#notifications' }}",
          text: "={{ $json.title }}",
          attachments: [{
            color: "={{ $json.priority === 'high' ? 'danger' : 'good' }}",
            text: "={{ $json.body }}",
            footer: "={{ $json.timestamp }}"
          }]
        }
      },
      {
        id: "notify-email",
        name: "Send Email (High Priority)",
        type: "n8n-nodes-base.emailSend",
        typeVersion: 2.1,
        position: [850, 300],
        parameters: {
          toEmail: "team@example.com",
          subject: "={{ $json.title }}",
          text: "={{ $json.body }}\n\nTime: {{ $json.timestamp }}"
        }
      },
      {
        id: "filter-high",
        name: "If High Priority",
        type: "n8n-nodes-base.if",
        typeVersion: 2,
        position: [650, 350],
        parameters: {
          conditions: {
            conditions: [
              {
                id: "1",
                leftValue: "={{ $json.priority }}",
                rightValue: "high",
                operator: { type: "string", operation: "equals" }
              }
            ]
          }
        }
      },
      {
        id: "invalid-response",
        name: "Invalid Input Response",
        type: "n8n-nodes-base.respondToWebhook",
        typeVersion: 1,
        position: [650, 450],
        parameters: {
          respondWith: "json",
          responseBody: '{"status": "error", "message": "Invalid input: missing required fields"}'
        }
      }
    ],
    connections: {
      "Webhook Trigger": {
        main: [[{ node: "Validate Input", type: "main", index: 0 }]]
      },
      "Validate Input": {
        main: [
          [{ node: "Process Event", type: "main", index: 0 }],
          [{ node: "Invalid Input Response", type: "main", index: 0 }]
        ]
      },
      "Process Event": {
        main: [
          [
            { node: "Notify Slack", type: "main", index: 0 },
            { node: "If High Priority", type: "main", index: 0 }
          ]
        ]
      },
      "If High Priority": {
        main: [[{ node: "Send Email (High Priority)", type: "main", index: 0 }]]
      }
    }
  },

  // Pattern 3: Schedule → Batch Process → Report
  {
    name: "Pattern: Schedule-Batch-Report",
    description: "Scheduled batch processing with reporting. Common for daily/weekly data processing, cleanup, and analytics.",
    tags: ["pattern", "schedule", "batch", "report", "analytics"],
    complexity: "moderate",
    nodes: [
      {
        id: "schedule",
        name: "Daily at 9 AM",
        type: "n8n-nodes-base.scheduleTrigger",
        typeVersion: 1.1,
        position: [250, 300],
        parameters: {
          rule: {
            interval: [{
              field: "cronExpression",
              expression: "0 9 * * *"
            }]
          }
        }
      },
      {
        id: "fetch-items",
        name: "Fetch Items to Process",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [450, 300],
        parameters: {
          method: "GET",
          url: "https://api.example.com/pending-items",
          sendQuery: true,
          queryParameters: {
            parameters: [
              { name: "status", value: "pending" },
              { name: "limit", value: "1000" }
            ]
          }
        }
      },
      {
        id: "loop",
        name: "Process in Batches of 50",
        type: "n8n-nodes-base.splitInBatches",
        typeVersion: 3,
        position: [650, 300],
        parameters: {
          batchSize: 50,
          options: {
            reset: false
          }
        }
      },
      {
        id: "process-batch",
        name: "Process Batch",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [850, 300],
        parameters: {
          method: "POST",
          url: "https://api.example.com/process-batch",
          sendBody: true,
          contentType: "json",
          body: "={{ JSON.stringify($input.all().map(i => i.json)) }}"
        }
      },
      {
        id: "wait",
        name: "Wait 2 seconds",
        type: "n8n-nodes-base.wait",
        typeVersion: 1,
        position: [1050, 300],
        parameters: {
          resume: "after",
          amount: 2,
          unit: "seconds"
        }
      },
      {
        id: "aggregate",
        name: "Aggregate Results",
        type: "n8n-nodes-base.code",
        typeVersion: 2,
        position: [850, 450],
        parameters: {
          mode: "runOnceForAllItems",
          jsCode: `// Aggregate all batch results
const results = $input.all().map(i => i.json);

const summary = {
  total_processed: results.length,
  successful: results.filter(r => r.status === 'success').length,
  failed: results.filter(r => r.status === 'failed').length,
  processing_time: new Date().toISOString(),
  details: results.map(r => ({
    batch_id: r.batch_id,
    status: r.status,
    count: r.processed_count
  }))
};

return [{ json: summary }];`
        }
      },
      {
        id: "report",
        name: "Send Report Email",
        type: "n8n-nodes-base.emailSend",
        typeVersion: 2.1,
        position: [1050, 450],
        parameters: {
          toEmail: "team@example.com",
          subject: "Daily Batch Processing Report - {{ $now.toFormat('yyyy-MM-dd') }}",
          text: `Batch Processing Complete

Total Processed: {{ $json.total_processed }}
Successful: {{ $json.successful }}
Failed: {{ $json.failed }}

Processing Time: {{ $json.processing_time }}

Detailed Results:
{{ $json.details }}`
        }
      }
    ],
    connections: {
      "Daily at 9 AM": {
        main: [[{ node: "Fetch Items to Process", type: "main", index: 0 }]]
      },
      "Fetch Items to Process": {
        main: [[{ node: "Process in Batches of 50", type: "main", index: 0 }]]
      },
      "Process in Batches of 50": {
        main: [[{ node: "Process Batch", type: "main", index: 0 }]]
      },
      "Process Batch": {
        main: [[{ node: "Wait 2 seconds", type: "main", index: 0 }]]
      },
      "Wait 2 seconds": {
        main: [[{ node: "Process in Batches of 50", type: "main", index: 0 }]]
      },
      "Process in Batches of 50": {
        main: [[], [{ node: "Aggregate Results", type: "main", index: 0 }]]
      },
      "Aggregate Results": {
        main: [[{ node: "Send Report Email", type: "main", index: 0 }]]
      }
    }
  },

  // Pattern 4: Form Submit → Validate → Route
  {
    name: "Pattern: Form-Validate-Route",
    description: "Form submission with validation and conditional routing. Common for lead processing, applications, and workflows with approval steps.",
    tags: ["pattern", "form", "validate", "route", "approval"],
    complexity: "moderate",
    nodes: [
      {
        id: "form",
        name: "Form Submitted",
        type: "n8n-nodes-base.webhook",
        typeVersion: 1.1,
        position: [250, 300],
        parameters: {
          httpMethod: "POST",
          path: "form-submit",
          responseMode: "lastNode"
        }
      },
      {
        id: "extract",
        name: "Extract Form Data",
        type: "n8n-nodes-base.set",
        typeVersion: 3.3,
        position: [450, 300],
        parameters: {
          mode: "manual",
          assignments: {
            assignments: [
              { name: "name", type: "string", value: "={{ $json.body.name }}" },
              { name: "email", type: "string", value: "={{ $json.body.email }}" },
              { name: "company", type: "string", value: "={{ $json.body.company }}" },
              { name: "request_type", type: "string", value: "={{ $json.body.request_type }}" },
              { name: "submitted_at", type: "string", value: "={{ $now.toISO() }}" }
            ]
          }
        }
      },
      {
        id: "validate-email",
        name: "Validate Email",
        type: "n8n-nodes-base.if",
        typeVersion: 2,
        position: [650, 300],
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
      {
        id: "route",
        name: "Route by Request Type",
        type: "n8n-nodes-base.switch",
        typeVersion: 3,
        position: [850, 250],
        parameters: {
          mode: "rules",
          rules: {
            rules: [
              {
                output: 0,
                name: "Sales",
                conditions: {
                  conditions: [{
                    leftValue: "={{ $json.request_type }}",
                    rightValue: "sales",
                    operator: { type: "string", operation: "equals" }
                  }]
                }
              },
              {
                output: 1,
                name: "Support",
                conditions: {
                  conditions: [{
                    leftValue: "={{ $json.request_type }}",
                    rightValue: "support",
                    operator: { type: "string", operation: "equals" }
                  }]
                }
              },
              {
                output: 2,
                name: "Partnership",
                conditions: {
                  conditions: [{
                    leftValue: "={{ $json.request_type }}",
                    rightValue: "partnership",
                    operator: { type: "string", operation: "equals" }
                  }]
                }
              }
            ]
          }
        }
      },
      {
        id: "notify-sales",
        name: "Notify Sales Team",
        type: "n8n-nodes-base.slack",
        typeVersion: 2.1,
        position: [1050, 150],
        parameters: {
          resource: "message",
          operation: "post",
          channel: "#sales",
          text: "New Sales Lead: {{ $json.name }} from {{ $json.company }}"
        }
      },
      {
        id: "create-ticket",
        name: "Create Support Ticket",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [1050, 250],
        parameters: {
          method: "POST",
          url: "https://support.example.com/api/tickets",
          sendBody: true,
          contentType: "json",
          body: '={{ JSON.stringify($json) }}'
        }
      },
      {
        id: "email-partnership",
        name: "Email Partnership Team",
        type: "n8n-nodes-base.emailSend",
        typeVersion: 2.1,
        position: [1050, 350],
        parameters: {
          toEmail: "partnerships@example.com",
          subject: "New Partnership Request",
          text: "={{ $json.name }} from {{ $json.company }} submitted a partnership request."
        }
      },
      {
        id: "invalid-response",
        name: "Invalid Email Response",
        type: "n8n-nodes-base.respondToWebhook",
        typeVersion: 1,
        position: [850, 450],
        parameters: {
          respondWith: "json",
          responseBody: '{"status": "error", "message": "Invalid email address"}'
        }
      }
    ],
    connections: {
      "Form Submitted": {
        main: [[{ node: "Extract Form Data", type: "main", index: 0 }]]
      },
      "Extract Form Data": {
        main: [[{ node: "Validate Email", type: "main", index: 0 }]]
      },
      "Validate Email": {
        main: [
          [{ node: "Route by Request Type", type: "main", index: 0 }],
          [{ node: "Invalid Email Response", type: "main", index: 0 }]
        ]
      },
      "Route by Request Type": {
        main: [
          [{ node: "Notify Sales Team", type: "main", index: 0 }],
          [{ node: "Create Support Ticket", type: "main", index: 0 }],
          [{ node: "Email Partnership Team", type: "main", index: 0 }]
        ]
      }
    }
  },

  // Pattern 5: API → Enrich → Multi-destination
  {
    name: "Pattern: Fetch-Enrich-Distribute",
    description: "Fetch data from API, enrich it with additional data, and distribute to multiple destinations. Common for data synchronization across multiple systems.",
    tags: ["pattern", "api", "enrich", "distribute", "sync"],
    complexity: "advanced",
    nodes: [
      {
        id: "trigger",
        name: "On New Record",
        type: "n8n-nodes-base.webhook",
        typeVersion: 1.1,
        position: [250, 300],
        parameters: {
          httpMethod: "POST",
          path: "new-record",
          responseMode: "lastNode"
        }
      },
      {
        id: "get-details",
        name: "Get Full Details",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [450, 300],
        parameters: {
          method: "GET",
          url: "https://api.example.com/records/{{ $json.id }}"
        }
      },
      {
        id: "get-user",
        name: "Get User Info",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [650, 200],
        parameters: {
          method: "GET",
          url: "https://api.example.com/users/{{ $json.user_id }}"
        }
      },
      {
        id: "get-company",
        name: "Get Company Info",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [650, 300],
        parameters: {
          method: "GET",
          url: "https://api.example.com/companies/{{ $json.company_id }}"
        }
      },
      {
        id: "merge",
        name: "Merge All Data",
        type: "n8n-nodes-base.merge",
        typeVersion: 2.1,
        position: [850, 250],
        parameters: {
          mode: "combine",
          combinationMode: "mergeByIndex"
        }
      },
      {
        id: "update-crm",
        name: "Update CRM",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [1050, 150],
        parameters: {
          method: "POST",
          url: "https://crm.example.com/api/contacts",
          sendBody: true,
          contentType: "json",
          body: '={{ JSON.stringify($json) }}'
        }
      },
      {
        id: "update-sheets",
        name: "Update Google Sheets",
        type: "n8n-nodes-base.googleSheets",
        typeVersion: 4,
        position: [1050, 250],
        parameters: {
          operation: "appendOrUpdate",
          sheetId: "={{ $env.GOOGLE_SHEET_ID }}",
          range: "A:Z"
        }
      },
      {
        id: "send-slack",
        name: "Notify Team",
        type: "n8n-nodes-base.slack",
        typeVersion: 2.1,
        position: [1050, 350],
        parameters: {
          resource: "message",
          operation: "post",
          channel: "#updates",
          text: "New record: {{ $json.user_name }} from {{ $json.company_name }}"
        }
      }
    ],
    connections: {
      "On New Record": {
        main: [[{ node: "Get Full Details", type: "main", index: 0 }]]
      },
      "Get Full Details": {
        main: [[
          { node: "Get User Info", type: "main", index: 0 },
          { node: "Get Company Info", type: "main", index: 0 }
        ]]
      },
      "Get User Info": {
        main: [[{ node: "Merge All Data", type: "main", index: 0 }]]
      },
      "Get Company Info": {
        main: [[{ node: "Merge All Data", type: "main", index: 1 }]]
      },
      "Merge All Data": {
        main: [[
          { node: "Update CRM", type: "main", index: 0 },
          { node: "Update Google Sheets", type: "main", index: 0 },
          { node: "Notify Team", type: "main", index: 0 }
        ]]
      }
    }
  },

  // Pattern 6: Monitor → Alert → Remediate
  {
    name: "Pattern: Monitor-Alert-Remediate",
    description: "Monitor system/service health, alert on issues, and attempt automatic remediation. Common for DevOps, SRE, and system reliability.",
    tags: ["pattern", "monitor", "alert", "remediate", "devops", "sre"],
    complexity: "advanced",
    nodes: [
      {
        id: "schedule",
        name: "Every 5 Minutes",
        type: "n8n-nodes-base.scheduleTrigger",
        typeVersion: 1.1,
        position: [250, 300],
        parameters: {
          rule: {
            interval: [{ field: "minutes", minutesInterval: 5 }]
          }
        }
      },
      {
        id: "check-health",
        name: "Check Health Endpoint",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [450, 300],
        parameters: {
          method: "GET",
          url: "https://api.example.com/health",
          options: {
            timeout: 10000,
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
        id: "analyze",
        name: "Analyze Health",
        type: "n8n-nodes-base.code",
        typeVersion: 2,
        position: [650, 300],
        parameters: {
          mode: "runOnceForEachItem",
          jsCode: `// Analyze health check response
const response = $input.item.json;
const statusCode = response.statusCode;
const body = response.body;

let status = 'healthy';
let severity = 'info';
let message = 'Service is healthy';

// Check HTTP status
if (statusCode !== 200) {
  status = 'unhealthy';
  severity = 'critical';
  message = 'Service returned status ' + statusCode;
}
// Check response time
else if (response.responseTime > 5000) {
  status = 'degraded';
  severity = 'warning';
  message = 'Slow response time: ' + response.responseTime + 'ms';
}
// Check health indicators
else if (body?.status === 'degraded') {
  status = 'degraded';
  severity = 'warning';
  message = 'Service reports degraded status';
}

return {
  json: {
    status: status,
    severity: severity,
    message: message,
    timestamp: new Date().toISOString(),
    details: body
  }
};`
        }
      },
      {
        id: "check-status",
        name: "Is Unhealthy?",
        type: "n8n-nodes-base.if",
        typeVersion: 2,
        position: [850, 300],
        parameters: {
          conditions: {
            conditions: [
              {
                id: "1",
                leftValue: "={{ $json.status }}",
                rightValue: "healthy",
                operator: { type: "string", operation: "notEquals" }
              }
            ]
          }
        }
      },
      {
        id: "alert-critical",
        name: "Send Critical Alert",
        type: "n8n-nodes-base.slack",
        typeVersion: 2.1,
        position: [1050, 200],
        parameters: {
          resource: "message",
          operation: "post",
          channel: "#alerts",
          text: "🚨 CRITICAL: {{ $json.message }}",
          attachments: [{
            color: "danger",
            text: "Status: {{ $json.status }}\nSeverity: {{ $json.severity }}\nTime: {{ $json.timestamp }}"
          }]
        }
      },
      {
        id: "check-critical",
        name: "Is Critical?",
        type: "n8n-nodes-base.if",
        typeVersion: 2,
        position: [1050, 350],
        parameters: {
          conditions: {
            conditions: [
              {
                id: "1",
                leftValue: "={{ $json.severity }}",
                rightValue: "critical",
                operator: { type: "string", operation: "equals" }
              }
            ]
          }
        }
      },
      {
        id: "restart",
        name: "Attempt Restart",
        type: "n8n-nodes-base.httpRequest",
        typeVersion: 4.2,
        position: [1250, 350],
        parameters: {
          method: "POST",
          url: "https://api.example.com/admin/restart",
          sendHeaders: true,
          headerParameters: {
            parameters: [
              { name: "Authorization", value: "Bearer {{ $credentials.apiKey }}" }
            ]
          }
        }
      },
      {
        id: "notify-restart",
        name: "Notify Restart Attempted",
        type: "n8n-nodes-base.slack",
        typeVersion: 2.1,
        position: [1450, 350],
        parameters: {
          resource: "message",
          operation: "post",
          channel: "#devops",
          text: "Attempted automatic restart of service due to critical health check failure"
        }
      }
    ],
    connections: {
      "Every 5 Minutes": {
        main: [[{ node: "Check Health Endpoint", type: "main", index: 0 }]]
      },
      "Check Health Endpoint": {
        main: [[{ node: "Analyze Health", type: "main", index: 0 }]]
      },
      "Analyze Health": {
        main: [[{ node: "Is Unhealthy?", type: "main", index: 0 }]]
      },
      "Is Unhealthy?": {
        main: [[
          { node: "Send Critical Alert", type: "main", index: 0 },
          { node: "Is Critical?", type: "main", index: 0 }
        ]]
      },
      "Is Critical?": {
        main: [[{ node: "Attempt Restart", type: "main", index: 0 }]]
      },
      "Attempt Restart": {
        main: [[{ node: "Notify Restart Attempted", type: "main", index: 0 }]]
      }
    }
  }
];

async function importPatterns() {
  console.log('\n🚀 Importing Multi-Step Automation Patterns (Phase 2.3B)\n');
  console.log('═'.repeat(60));

  const db = await createDatabaseAdapter(DB_PATH);

  let imported = 0;
  let skipped = 0;

  for (let i = 0; i < MULTI_STEP_PATTERNS.length; i++) {
    const pattern = MULTI_STEP_PATTERNS[i];

    try {
      const workflow = {
        name: pattern.name,
        nodes: pattern.nodes,
        connections: pattern.connections,
        meta: {
          description: pattern.description,
          tags: pattern.tags,
          complexity: pattern.complexity,
          nodeTypes: pattern.nodes.map(n => n.type)
        }
      };

      const workflowHash = generateHash(workflow);

      // Check if already exists
      const existing = db.prepare(
        'SELECT id FROM templates WHERE workflow_hash = ?'
      ).get(workflowHash);

      if (existing) {
        console.log(`  ⏭️  Skipped: ${pattern.name} (already exists)`);
        skipped++;
        continue;
      }

      // Insert pattern
      db.prepare(`
        INSERT INTO templates (
          workflow_id, source, name, workflow_json, description, node_count,
          created_at, updated_at, workflow_hash, complexity, tags, nodes_used, categories
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `).run(
        2000 + i,
        'training_dataset',
        workflow.name,
        JSON.stringify(workflow),
        workflow.meta.description,
        workflow.nodes.length,
        new Date().toISOString(),
        new Date().toISOString(),
        workflowHash,
        workflow.meta.complexity,
        workflow.meta.tags.join(','),
        workflow.meta.nodeTypes.join(','),
        'patterns'
      );

      console.log(`  ✅ Imported: ${pattern.name}`);
      imported++;

    } catch (error) {
      console.error(`  ❌ Failed: ${pattern.name} - ${error}`);
    }
  }

  console.log('\n' + '═'.repeat(60));
  console.log(`✨ Import Complete!`);
  console.log(`  • Imported: ${imported} patterns`);
  console.log(`  • Skipped: ${skipped} patterns`);
  console.log(`  • Total: ${MULTI_STEP_PATTERNS.length} patterns processed`);
  console.log('═'.repeat(60) + '\n');

  db.close();
}

function generateHash(workflow: any): string {
  const crypto = require('crypto');
  const str = JSON.stringify(workflow);
  return crypto.createHash('sha256').update(str).digest('hex').substring(0, 16);
}

importPatterns().catch(console.error);
