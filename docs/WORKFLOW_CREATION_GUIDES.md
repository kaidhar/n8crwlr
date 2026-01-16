# Workflow Creation Guides

Complete step-by-step guides for building common n8n workflows using n8n-mcp.

## Table of Contents

1. [Building Your First n8n Workflow](#1-building-your-first-n8n-workflow)
2. [Webhook to Database Workflow](#2-webhook-to-database-workflow)
3. [Scheduled Data Sync Workflow](#3-scheduled-data-sync-workflow)
4. [API Integration Workflow](#4-api-integration-workflow)
5. [AI Automation Workflow](#5-ai-automation-workflow)
6. [Multi-Step Approval Workflow](#6-multi-step-approval-workflow)
7. [Error Handling and Monitoring](#7-error-handling-and-monitoring)

---

## 1. Building Your First n8n Workflow

### Overview
Create a simple workflow that fetches data from an API and sends it to Slack.

**What You'll Learn**:
- How to use triggers
- How to make HTTP requests
- How to transform data
- How to send notifications

**Time**: 15 minutes
**Difficulty**: Beginner
**Prerequisites**: n8n instance, Slack workspace

### Step 1: Choose a Trigger

Use the Manual Trigger for testing:

```typescript
const trigger = {
  name: "Manual Trigger",
  type: "n8n-nodes-base.manualTrigger",
  parameters: {},
  position: [250, 300]
};
```

**Why Manual Trigger?**
- Easy to test during development
- No external dependencies
- Can be replaced with a real trigger later

### Step 2: Fetch Data from API

Add an HTTP Request node to fetch data:

```typescript
const httpRequest = {
  name: "Fetch Jokes",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "GET",
    url: "https://official-joke-api.appspot.com/random_joke",
    options: {}
  },
  position: [450, 300]
};
```

**What This Does**:
- Makes a GET request to a public API
- Returns a random joke in JSON format
- No authentication required

### Step 3: Transform the Data

Use a Set node to format the data for Slack:

```typescript
const formatData = {
  name: "Format for Slack",
  type: "n8n-nodes-base.set",
  parameters: {
    mode: "manual",
    assignments: {
      assignments: [
        {
          name: "message",
          type: "string",
          value: "={{ $json.setup }}\n\n{{ $json.punchline }} 😄"
        }
      ]
    }
  },
  position: [650, 300]
};
```

**Key Concepts**:
- `$json` accesses data from the previous node
- Expressions use `={{ }}` syntax
- `\n` creates line breaks

### Step 4: Send to Slack

Add a Slack node to send the message:

```typescript
const slack = {
  name: "Send to Slack",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "#general",
    text: "={{ $json.message }}"
  },
  credentials: {
    slackApi: {
      id: "1",
      name: "Slack API"
    }
  },
  position: [850, 300]
};
```

**Setup Requirements**:
- Configure Slack credentials in n8n
- Select a channel to post to
- Use expression to reference formatted message

### Step 5: Connect the Nodes

Create connections between nodes:

```typescript
const connections = {
  "Manual Trigger": {
    main: [[{ node: "Fetch Jokes", type: "main", index: 0 }]]
  },
  "Fetch Jokes": {
    main: [[{ node: "Format for Slack", type: "main", index: 0 }]]
  },
  "Format for Slack": {
    main: [[{ node: "Send to Slack", type: "main", index: 0 }]]
  }
};
```

### Step 6: Test Your Workflow

1. Click "Execute Workflow" in n8n
2. Check each node's output
3. Verify message appears in Slack
4. Adjust formatting if needed

### Step 7: Make It Live

Replace Manual Trigger with a Schedule Trigger:

```typescript
const scheduleTrigger = {
  name: "Every Day at 9 AM",
  type: "n8n-nodes-base.scheduleTrigger",
  parameters: {
    rule: {
      interval: [{
        field: "cronExpression",
        expression: "0 9 * * *"
      }]
    }
  },
  position: [250, 300]
};
```

**Congratulations!** You've created your first workflow that runs automatically.

### Common Issues

**Problem**: "Node has no data"
- **Solution**: Check if previous node executed successfully
- **Solution**: Verify API is responding

**Problem**: Slack message not sending
- **Solution**: Check Slack credentials are valid
- **Solution**: Verify channel name is correct

**Problem**: Expression errors
- **Solution**: Test expressions in Expression Editor
- **Solution**: Check field names match API response

---

## 2. Webhook to Database Workflow

### Overview
Create a webhook endpoint that receives data and stores it in a database.

**What You'll Learn**:
- Setting up webhooks
- Data validation
- Database operations
- Error handling

**Time**: 30 minutes
**Difficulty**: Intermediate
**Prerequisites**: n8n instance, PostgreSQL/MySQL database

### Step 1: Create Webhook Trigger

```typescript
const webhook = {
  name: "Webhook Endpoint",
  type: "n8n-nodes-base.webhook",
  parameters: {
    httpMethod: "POST",
    path: "customer-data",
    responseMode: "responseNode",
    options: {}
  },
  position: [250, 300]
};
```

**Key Configuration**:
- `POST` method for receiving data
- Custom path: `/webhook/customer-data`
- Use responseNode for custom responses

### Step 2: Validate Incoming Data

Add an IF node to validate required fields:

```typescript
const validateData = {
  name: "Validate Required Fields",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      options: {
        combineOperation: "all"
      },
      conditions: [
        {
          leftValue: "={{ $json.body.email }}",
          rightValue: "",
          operator: { type: "string", operation: "isNotEmpty" }
        },
        {
          leftValue: "={{ $json.body.name }}",
          rightValue: "",
          operator: { type: "string", operation: "isNotEmpty" }
        },
        {
          leftValue: "={{ $json.body.email }}",
          rightValue: "^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$",
          operator: { type: "string", operation: "regex" }
        }
      ]
    }
  },
  position: [450, 300]
};
```

**Validation Rules**:
- Email must not be empty
- Name must not be empty
- Email must match email regex pattern

### Step 3: Extract and Format Data

Use a Set node to prepare data for database:

```typescript
const prepareData = {
  name: "Prepare for Database",
  type: "n8n-nodes-base.set",
  parameters: {
    mode: "manual",
    assignments: {
      assignments: [
        {
          name: "email",
          type: "string",
          value: "={{ $json.body.email.toLowerCase().trim() }}"
        },
        {
          name: "name",
          type: "string",
          value: "={{ $json.body.name.trim() }}"
        },
        {
          name: "phone",
          type: "string",
          value: "={{ $json.body.phone || '' }}"
        },
        {
          name: "created_at",
          type: "string",
          value: "={{ $now.toISO() }}"
        },
        {
          name: "source",
          type: "string",
          value: "webhook"
        }
      ]
    }
  },
  position: [650, 250]
};
```

**Data Preparation**:
- Normalize email (lowercase, trim)
- Trim whitespace from name
- Provide default for optional phone
- Add timestamp
- Add source tracking

### Step 4: Check for Duplicates

Add a Postgres node to check existing records:

```typescript
const checkDuplicate = {
  name: "Check for Duplicate Email",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "executeQuery",
    query: "SELECT id FROM customers WHERE email = $1",
    additionalFields: {
      queryParameters: "={{ $json.email }}"
    }
  },
  credentials: {
    postgres: {
      id: "1",
      name: "PostgreSQL"
    }
  },
  position: [850, 250]
};
```

### Step 5: Insert or Update

Add an IF node to route based on duplicate check:

```typescript
const isDuplicate = {
  name: "Is Duplicate?",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      conditions: [{
        leftValue: "={{ $json.id }}",
        rightValue: "",
        operator: { type: "string", operation: "isNotEmpty" }
      }]
    }
  },
  position: [1050, 300]
};
```

### Step 6a: Insert New Record

For new customers:

```typescript
const insertRecord = {
  name: "Insert New Customer",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "customers",
    columns: "email,name,phone,created_at,source",
    additionalFields: {}
  },
  position: [1250, 200]
};
```

### Step 6b: Update Existing Record

For existing customers:

```typescript
const updateRecord = {
  name: "Update Existing Customer",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "update",
    table: "customers",
    updateKey: "email",
    columns: "name,phone,updated_at",
    additionalFields: {}
  },
  position: [1250, 350]
};
```

### Step 7: Send Success Response

Add a Respond to Webhook node:

```typescript
const successResponse = {
  name: "Success Response",
  type: "n8n-nodes-base.respondToWebhook",
  parameters: {
    options: {
      responseCode: 200,
      responseData: JSON.stringify({
        success: true,
        message: "Customer data saved successfully",
        id: "={{ $json.id }}"
      })
    }
  },
  position: [1450, 250]
};
```

### Step 8: Handle Validation Errors

Connect the false branch of validation to error response:

```typescript
const errorResponse = {
  name: "Validation Error Response",
  type: "n8n-nodes-base.respondToWebhook",
  parameters: {
    options: {
      responseCode: 400,
      responseData: JSON.stringify({
        success: false,
        error: "Missing or invalid required fields: email, name"
      })
    }
  },
  position: [650, 400]
};
```

### Step 9: Add Error Logging

Log errors to a separate table:

```typescript
const logError = {
  name: "Log Error",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "webhook_errors",
    columns: "endpoint,error_message,payload,created_at"
  },
  position: [850, 450]
};
```

### Complete Connection Structure

```typescript
const connections = {
  "Webhook Endpoint": {
    main: [[{ node: "Validate Required Fields" }]]
  },
  "Validate Required Fields": {
    main: [
      [{ node: "Prepare for Database" }],  // true branch
      [{ node: "Validation Error Response" }]  // false branch
    ]
  },
  "Prepare for Database": {
    main: [[{ node: "Check for Duplicate Email" }]]
  },
  "Check for Duplicate Email": {
    main: [[{ node: "Is Duplicate?" }]]
  },
  "Is Duplicate?": {
    main: [
      [{ node: "Update Existing Customer" }],  // true branch
      [{ node: "Insert New Customer" }]  // false branch
    ]
  },
  "Update Existing Customer": {
    main: [[{ node: "Success Response" }]]
  },
  "Insert New Customer": {
    main: [[{ node: "Success Response" }]]
  }
};
```

### Testing Your Webhook

Use curl to test:

```bash
curl -X POST https://your-n8n.com/webhook/customer-data \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "name": "John Doe",
    "phone": "+1234567890"
  }'
```

**Expected Response**:
```json
{
  "success": true,
  "message": "Customer data saved successfully",
  "id": "123"
}
```

### Security Enhancements

Add authentication header validation:

```typescript
const validateAuth = {
  name: "Validate API Key",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      conditions: [{
        leftValue: "={{ $json.headers['x-api-key'] }}",
        rightValue: "={{ $env.WEBHOOK_API_KEY }}",
        operator: { type: "string", operation: "equals" }
      }]
    }
  },
  position: [350, 300]
};
```

---

## 3. Scheduled Data Sync Workflow

### Overview
Automatically sync data between two systems on a schedule.

**What You'll Learn**:
- Schedule triggers
- Batch processing
- Data transformation
- Incremental sync strategies

**Time**: 45 minutes
**Difficulty**: Intermediate
**Prerequisites**: Two data sources (APIs, databases, or spreadsheets)

### Step 1: Set Up Schedule Trigger

```typescript
const scheduleTrigger = {
  name: "Every Hour",
  type: "n8n-nodes-base.scheduleTrigger",
  parameters: {
    rule: {
      interval: [{
        field: "hours",
        hoursInterval: 1
      }]
    }
  },
  position: [250, 300]
};
```

**Schedule Options**:
- Every X minutes/hours/days
- Specific time of day (cron)
- Business days only

### Step 2: Get Last Sync Time

Track when the last sync occurred:

```typescript
const getLastSync = {
  name: "Get Last Sync Time",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "executeQuery",
    query: "SELECT last_sync_time FROM sync_status WHERE sync_name = 'customer_sync' ORDER BY last_sync_time DESC LIMIT 1"
  },
  position: [450, 300]
};
```

**Why Track Sync Time?**
- Only sync changed records (incremental)
- Avoid re-processing old data
- Better performance

### Step 3: Fetch Source Data

Get new/updated records from source system:

```typescript
const fetchSource = {
  name: "Fetch Updated Customers",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "GET",
    url: "https://api.source.com/customers",
    sendQuery: true,
    queryParameters: {
      parameters: [
        {
          name: "updated_since",
          value: "={{ $('Get Last Sync Time').item.json.last_sync_time || '2020-01-01' }}"
        },
        {
          name: "limit",
          value: "1000"
        }
      ]
    },
    authentication: "predefinedCredentialType",
    nodeCredentialType: "httpHeaderAuth"
  },
  position: [650, 300]
};
```

**Query Parameters**:
- Filter by update time (incremental)
- Limit batch size (pagination)
- Use last sync time or default

### Step 4: Check if Data Exists

```typescript
const hasData = {
  name: "Has New Data?",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      conditions: [{
        leftValue: "={{ $json.length }}",
        rightValue: 0,
        operator: { type: "number", operation: "larger" }
      }]
    }
  },
  position: [850, 300]
};
```

### Step 5: Transform Data

Map source fields to destination format:

```typescript
const transformData = {
  name: "Transform to Destination Format",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForAllItems",
    jsCode: `
const items = $input.all();

return items.map(item => {
  const source = item.json;

  return {
    json: {
      // Map source fields to destination fields
      customer_id: source.id,
      email: source.email_address,
      full_name: \`\${source.first_name} \${source.last_name}\`,
      phone: source.phone_number || '',
      company: source.company_name,
      status: source.is_active ? 'active' : 'inactive',
      // Add metadata
      synced_at: new Date().toISOString(),
      source_system: 'crm'
    }
  };
});
`
  },
  position: [1050, 250]
};
```

**Transformation Tasks**:
- Rename fields
- Combine fields
- Convert data types
- Add metadata
- Handle missing data

### Step 6: Split into Batches

Process in smaller batches to avoid timeouts:

```typescript
const splitBatches = {
  name: "Split into Batches of 100",
  type: "n8n-nodes-base.splitInBatches",
  parameters: {
    batchSize: 100,
    options: {}
  },
  position: [1250, 250]
};
```

### Step 7: Sync to Destination

```typescript
const syncDestination = {
  name: "Upsert to Destination DB",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "upsert",
    table: "customers",
    mergeKey: "customer_id",
    columns: "customer_id,email,full_name,phone,company,status,synced_at,source_system"
  },
  position: [1450, 250]
};
```

**Upsert Operation**:
- Insert if record doesn't exist
- Update if record exists
- Use customer_id as merge key

### Step 8: Wait Between Batches

Add delay to respect rate limits:

```typescript
const waitBetweenBatches = {
  name: "Wait 2 Seconds",
  type: "n8n-nodes-base.wait",
  parameters: {
    amount: 2,
    unit: "seconds"
  },
  position: [1650, 250]
};
```

### Step 9: Aggregate Results

After all batches, count synced records:

```typescript
const aggregateResults = {
  name: "Count Synced Records",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForAllItems",
    jsCode: `
const items = $input.all();

return [{
  json: {
    total_synced: items.length,
    sync_completed_at: new Date().toISOString(),
    source_count: items.length,
    sync_name: 'customer_sync'
  }
}];
`
  },
  position: [1850, 250]
};
```

### Step 10: Update Sync Status

Record the sync completion:

```typescript
const updateSyncStatus = {
  name: "Update Sync Status",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "sync_status",
    columns: "sync_name,last_sync_time,records_synced,status"
  },
  position: [2050, 250]
};
```

### Step 11: Send Summary Notification

```typescript
const sendSummary = {
  name: "Send Slack Summary",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "#sync-notifications",
    text: `✅ Customer Sync Complete
- Records synced: {{ $json.total_synced }}
- Completed at: {{ $json.sync_completed_at }}
- Status: Success`
  },
  position: [2250, 250]
};
```

### Step 12: Handle No New Data

Send notification when no updates:

```typescript
const noDataNotification = {
  name: "No New Data Notification",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "#sync-notifications",
    text: "ℹ️ Customer Sync: No new data to sync"
  },
  position: [1050, 400]
};
```

### Error Handling

Add error notification:

```typescript
const errorNotification = {
  name: "Sync Error Notification",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "#sync-errors",
    text: `🚨 Customer Sync Failed
- Error: {{ $json.error.message }}
- Time: {{ $now.toISO() }}
- Node: {{ $json.node.name }}`
  },
  position: [1050, 550]
};
```

Connect error outputs from critical nodes to this notification.

### Performance Optimization

**Batch Size Tuning**:
- Start with 100 records per batch
- Increase if no timeout issues
- Decrease if experiencing errors

**Rate Limiting**:
- Add wait nodes between API calls
- Respect destination system limits
- Monitor for 429 errors

**Incremental Sync**:
- Always use updated_since filter
- Store last sync timestamp
- Handle clock skew (subtract 5 minutes buffer)

### Monitoring

Track sync metrics:
- Records synced per run
- Sync duration
- Error frequency
- Data freshness

---

## 4. API Integration Workflow

### Overview
Build a robust API integration with retry logic, error handling, and response validation.

**What You'll Learn**:
- API authentication methods
- Request/response handling
- Retry strategies
- Error recovery

**Time**: 40 minutes
**Difficulty**: Intermediate
**Prerequisites**: API documentation, API credentials

### Step 1: Prepare Request Data

```typescript
const prepareRequest = {
  name: "Prepare API Request",
  type: "n8n-nodes-base.set",
  parameters: {
    mode: "manual",
    assignments: {
      assignments: [
        {
          name: "endpoint",
          type: "string",
          value: "/api/v2/users"
        },
        {
          name: "method",
          type: "string",
          value: "POST"
        },
        {
          name: "payload",
          type: "object",
          value: {
            email: "={{ $json.email }}",
            name: "={{ $json.name }}",
            role: "={{ $json.role || 'user' }}"
          }
        }
      ]
    }
  },
  position: [450, 300]
};
```

### Step 2: Make API Request with Retry

```typescript
const apiRequest = {
  name: "API Request with Retry",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "={{ $json.method }}",
    url: "https://api.example.com{{ $json.endpoint }}",
    authentication: "predefinedCredentialType",
    nodeCredentialType: "httpHeaderAuth",
    sendBody: true,
    bodyParameters: {
      parameters: []
    },
    jsonParameters: true,
    body: "={{ JSON.stringify($json.payload) }}",
    options: {
      timeout: 30000,
      retry: {
        retry: {
          maxRetries: 3,
          waitBetweenRetries: 2000,
          retryOnResponseCodes: [429, 500, 502, 503, 504]
        }
      }
    }
  },
  retryOnFail: true,
  maxTries: 3,
  waitBetweenTries: 2000,
  position: [650, 300]
};
```

**Retry Configuration**:
- 3 retry attempts
- 2 second wait between retries
- Retry on rate limit (429) and server errors (5xx)

### Step 3: Validate Response

```typescript
const validateResponse = {
  name: "Validate API Response",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
const response = $input.item.json;

// Check for required fields
const requiredFields = ['id', 'email', 'created_at'];
const missingFields = requiredFields.filter(field => !response[field]);

if (missingFields.length > 0) {
  throw new Error(\`Missing required fields: \${missingFields.join(', ')}\`);
}

// Validate data types
if (typeof response.id !== 'string' && typeof response.id !== 'number') {
  throw new Error('Invalid id format');
}

if (!response.email.includes('@')) {
  throw new Error('Invalid email format in response');
}

// Return validated response
return {
  json: {
    ...response,
    validated: true,
    validated_at: new Date().toISOString()
  }
};
`
  },
  position: [850, 300]
};
```

### Step 4: Handle Rate Limiting

```typescript
const checkRateLimit = {
  name: "Check Rate Limit Headers",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
const headers = $input.item.json.headers;

const remaining = parseInt(headers['x-ratelimit-remaining'] || '1000', 10);
const limit = parseInt(headers['x-ratelimit-limit'] || '1000', 10);
const resetTime = parseInt(headers['x-ratelimit-reset'] || '0', 10);

const percentUsed = ((limit - remaining) / limit) * 100;

return {
  json: {
    ...$input.item.json,
    rateLimitInfo: {
      remaining,
      limit,
      percentUsed,
      resetTime,
      shouldWait: percentUsed > 80
    }
  }
};
`
  },
  position: [1050, 300]
};
```

### Step 5: Conditional Wait

```typescript
const shouldWait = {
  name: "Should Wait for Rate Limit?",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      conditions: [{
        leftValue: "={{ $json.rateLimitInfo.shouldWait }}",
        rightValue: true,
        operator: { type: "boolean", operation: "equals" }
      }]
    }
  },
  position: [1250, 300]
};
```

```typescript
const waitForReset = {
  name: "Wait for Rate Limit Reset",
  type: "n8n-nodes-base.wait",
  parameters: {
    amount: "={{ Math.max(1, Math.ceil(($json.rateLimitInfo.resetTime - Date.now() / 1000) / 60)) }}",
    unit: "minutes"
  },
  position: [1450, 250]
};
```

### Step 6: Parse and Transform Response

```typescript
const transformResponse = {
  name: "Transform Response Data",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
const response = $input.item.json;

// Extract and transform relevant fields
return {
  json: {
    userId: response.id,
    email: response.email,
    fullName: \`\${response.first_name} \${response.last_name}\`,
    accountStatus: response.status,
    createdDate: new Date(response.created_at).toISOString(),
    metadata: {
      apiVersion: response.api_version || 'v2',
      responseTime: response.headers ? response.headers['x-response-time'] : null
    }
  }
};
`
  },
  position: [1650, 300]
};
```

### Step 7: Handle Different Response Codes

```typescript
const checkResponseCode = {
  name: "Check Status Code",
  type: "n8n-nodes-base.switch",
  parameters: {
    dataPropertyName: "statusCode",
    rules: {
      rules: [
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.statusCode }}",
              rightValue: 200,
              operator: { type: "number", operation: "equal" }
            }]
          },
          outputKey: "success"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.statusCode }}",
              rightValue: 201,
              operator: { type: "number", operation: "equal" }
            }]
          },
          outputKey: "created"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.statusCode }}",
              rightValue: 400,
              operator: { type: "number", operation: "equal" }
            }]
          },
          outputKey: "badRequest"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.statusCode }}",
              rightValue: 401,
              operator: { type: "number", operation: "equal" }
            }]
          },
          outputKey: "unauthorized"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.statusCode }}",
              rightValue: 404,
              operator: { type: "number", operation: "equal" }
            }]
          },
          outputKey: "notFound"
        }
      ]
    },
    fallbackOutput: "serverError"
  },
  position: [850, 500]
};
```

### Step 8: Log API Interactions

```typescript
const logApiCall = {
  name: "Log API Call",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "api_logs",
    columns: "endpoint,method,status_code,response_time,error_message,created_at",
    additionalFields: {}
  },
  position: [1850, 300]
};
```

### Step 9: Handle Authentication Errors

```typescript
const refreshAuth = {
  name: "Refresh Authentication",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "POST",
    url: "https://api.example.com/oauth/refresh",
    sendBody: true,
    jsonParameters: true,
    body: {
      grant_type: "refresh_token",
      refresh_token: "={{ $credentials.refreshToken }}"
    }
  },
  position: [1050, 550]
};
```

### Complete Authentication Flow

```typescript
// Store new access token
const storeNewToken = {
  name: "Store New Access Token",
  type: "n8n-nodes-base.set",
  parameters: {
    mode: "manual",
    assignments: {
      assignments: [{
        name: "accessToken",
        type: "string",
        value: "={{ $json.access_token }}"
      }]
    }
  },
  position: [1250, 550]
};

// Retry original request with new token
const retryWithNewToken = {
  name: "Retry with New Token",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "={{ $('Prepare API Request').item.json.method }}",
    url: "https://api.example.com{{ $('Prepare API Request').item.json.endpoint }}",
    sendHeaders: true,
    headerParameters: {
      parameters: [{
        name: "Authorization",
        value: "Bearer {{ $json.accessToken }}"
      }]
    }
  },
  position: [1450, 550]
};
```

### Best Practices Summary

**Authentication**:
- Use credentials manager (never hardcode)
- Implement token refresh logic
- Handle 401 errors gracefully

**Retry Logic**:
- Max 3 retry attempts
- Exponential backoff
- Only retry on transient errors

**Response Validation**:
- Check required fields exist
- Validate data types
- Verify business logic constraints

**Rate Limiting**:
- Monitor rate limit headers
- Implement preventive waits
- Handle 429 errors

**Error Handling**:
- Log all API interactions
- Differentiate error types
- Provide meaningful error messages

**Performance**:
- Set appropriate timeouts
- Use batch operations when available
- Cache responses when possible

---

## 5. AI Automation Workflow

### Overview
Build an AI-powered workflow using LangChain nodes for document processing and question answering.

**What You'll Learn**:
- LangChain integration
- Document processing
- Vector storage
- AI agent configuration

**Time**: 50 minutes
**Difficulty**: Advanced
**Prerequisites**: OpenAI API key, n8n with LangChain nodes

### Step 1: Trigger and Document Input

```typescript
const manualTrigger = {
  name: "Manual Trigger",
  type: "n8n-nodes-base.manualTrigger",
  parameters: {},
  position: [250, 300]
};

const loadDocument = {
  name: "Load PDF Document",
  type: "@n8n/n8n-nodes-langchain.documentPdfLoader",
  parameters: {
    binaryPropertyName: "data"
  },
  position: [450, 300]
};
```

### Step 2: Split Document into Chunks

```typescript
const splitText = {
  name: "Split Text into Chunks",
  type: "@n8n/n8n-nodes-langchain.textSplitter",
  parameters: {
    chunkSize: 1000,
    chunkOverlap: 200,
    options: {}
  },
  position: [650, 300]
};
```

**Chunking Strategy**:
- 1000 characters per chunk
- 200 character overlap (preserves context)
- Recursive splitting by paragraphs

### Step 3: Generate Embeddings

```typescript
const embeddings = {
  name: "OpenAI Embeddings",
  type: "@n8n/n8n-nodes-langchain.embeddingsOpenAi",
  parameters: {
    model: "text-embedding-3-small",
    options: {}
  },
  credentials: {
    openAiApi: {
      id: "1",
      name: "OpenAI API"
    }
  },
  position: [850, 300]
};
```

### Step 4: Store in Vector Database

```typescript
const vectorStore = {
  name: "Pinecone Vector Store",
  type: "@n8n/n8n-nodes-langchain.vectorStorePinecone",
  parameters: {
    mode: "insert",
    pineconeIndex: "documents",
    options: {}
  },
  credentials: {
    pineconeApi: {
      id: "1",
      name: "Pinecone API"
    }
  },
  position: [1050, 300]
};
```

**Vector Store Options**:
- Pinecone: Managed, scalable
- Qdrant: Self-hosted, fast
- In-Memory: Development only

### Step 5: Set Up Question Interface

```typescript
const questionWebhook = {
  name: "Question Webhook",
  type: "n8n-nodes-base.webhook",
  parameters: {
    httpMethod: "POST",
    path: "ask-question",
    responseMode: "responseNode"
  },
  position: [250, 600]
};

const extractQuestion = {
  name: "Extract Question",
  type: "n8n-nodes-base.set",
  parameters: {
    mode: "manual",
    assignments: {
      assignments: [{
        name: "question",
        type: "string",
        value: "={{ $json.body.question }}"
      }]
    }
  },
  position: [450, 600]
};
```

### Step 6: Retrieve Relevant Context

```typescript
const retrieveContext = {
  name: "Retrieve Relevant Chunks",
  type: "@n8n/n8n-nodes-langchain.vectorStorePinecone",
  parameters: {
    mode: "retrieve",
    pineconeIndex: "documents",
    topK: 5,
    options: {}
  },
  position: [650, 600]
};
```

**Retrieval Parameters**:
- topK: Number of chunks to retrieve (5)
- Similarity threshold: 0.7 (optional)
- Metadata filtering: By document, date, etc.

### Step 7: Configure AI Agent

```typescript
const aiAgent = {
  name: "AI Question Answering Agent",
  type: "@n8n/n8n-nodes-langchain.agent",
  parameters: {
    promptType: "define",
    text: "You are a helpful assistant that answers questions based on the provided context. If you don't know the answer, say so - don't make up information.",
    hasOutputParser: true
  },
  position: [850, 600]
};
```

### Step 8: Connect Chat Model

```typescript
const chatModel = {
  name: "OpenAI Chat Model",
  type: "@n8n/n8n-nodes-langchain.lmChatOpenAi",
  parameters: {
    model: "gpt-4-turbo-preview",
    options: {
      temperature: 0.3,
      maxTokens: 500
    }
  },
  position: [850, 700]
};
```

**Model Configuration**:
- GPT-4 for best accuracy
- Low temperature (0.3) for consistent answers
- Max tokens: 500 (control response length)

### Step 9: Configure Memory

```typescript
const conversationMemory = {
  name: "Conversation Buffer Memory",
  type: "@n8n/n8n-nodes-langchain.memoryBufferWindow",
  parameters: {
    contextWindowLength: 5
  },
  position: [850, 800]
};
```

**Memory Types**:
- Buffer: Store last N messages
- Summary: Summarize long conversations
- Vector Store: Semantic memory

### Step 10: Format Response

```typescript
const formatResponse = {
  name: "Format Response",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
const response = $input.item.json;

return {
  json: {
    answer: response.output,
    sources: response.sourceDocuments?.map(doc => ({
      content: doc.pageContent.substring(0, 200) + '...',
      metadata: doc.metadata
    })) || [],
    confidence: response.confidence || 'medium',
    timestamp: new Date().toISOString()
  }
};
`
  },
  position: [1050, 600]
};
```

### Step 11: Send Response

```typescript
const sendResponse = {
  name: "Send Answer",
  type: "n8n-nodes-base.respondToWebhook",
  parameters: {
    options: {
      responseData: "={{ JSON.stringify($json) }}"
    }
  },
  position: [1250, 600]
};
```

### Step 12: Log Q&A Interactions

```typescript
const logInteraction = {
  name: "Log Q&A",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "qa_logs",
    columns: "question,answer,confidence,sources,created_at"
  },
  position: [1450, 600]
};
```

### Advanced: Add Tools to Agent

Enable the agent to use external tools:

```typescript
const weatherTool = {
  name: "Weather API Tool",
  type: "@n8n/n8n-nodes-langchain.toolHttpRequest",
  parameters: {
    name: "get_weather",
    description: "Get current weather for a location",
    method: "GET",
    url: "https://api.weather.com/v1/current?location={{ $json.location }}"
  },
  position: [850, 900]
};

const calculatorTool = {
  name: "Calculator Tool",
  type: "@n8n/n8n-nodes-langchain.toolCalculator",
  parameters: {
    name: "calculator",
    description: "Perform mathematical calculations"
  },
  position: [1050, 900]
};
```

### Advanced: Implement RAG with Citations

```typescript
const ragWithCitations = {
  name: "RAG with Source Citations",
  type: "@n8n/n8n-nodes-langchain.chainRetrievalQa",
  parameters: {
    promptTemplate: `Use the following pieces of context to answer the question. Always cite your sources by referencing [Source N].

Context:
{context}

Question: {question}

Answer with citations:`,
    options: {
      returnSourceDocuments: true
    }
  },
  position: [1050, 700]
};
```

### Testing Your AI Workflow

Test with curl:

```bash
curl -X POST https://your-n8n.com/webhook/ask-question \
  -H "Content-Type: application/json" \
  -d '{
    "question": "What are the main benefits mentioned in the document?"
  }'
```

**Expected Response**:
```json
{
  "answer": "The main benefits mentioned are: 1) Cost reduction, 2) Increased efficiency, 3) Better customer satisfaction [Source 1, 2]",
  "sources": [
    {
      "content": "Our solution provides significant cost reduction...",
      "metadata": { "page": 3, "document": "product-overview.pdf" }
    }
  ],
  "confidence": "high",
  "timestamp": "2025-10-02T04:00:00.000Z"
}
```

### Cost Optimization

**Embeddings Cost**:
- Use text-embedding-3-small ($0.02/1M tokens)
- Batch document processing
- Cache embeddings in vector store

**LLM Cost**:
- Use GPT-3.5 for simple queries
- Reserve GPT-4 for complex questions
- Set max_tokens to control costs

**Vector Store Cost**:
- Pinecone: Free tier 100K vectors
- Self-host Qdrant for high volume
- Use In-Memory for development

### Performance Tips

**Chunk Size**:
- Smaller chunks: More precise, higher cost
- Larger chunks: More context, less precise
- Sweet spot: 500-1000 characters

**TopK (Retrieval)**:
- More chunks: Better coverage, slower
- Fewer chunks: Faster, may miss context
- Sweet spot: 3-5 chunks

**Temperature**:
- Lower (0.1-0.3): Consistent, factual
- Medium (0.5-0.7): Balanced
- Higher (0.8-1.0): Creative, varied

---

## 6. Multi-Step Approval Workflow

### Overview
Create an approval workflow with multiple stages, notifications, and escalation logic.

**What You'll Learn**:
- Multi-stage approvals
- Conditional routing
- Timeout handling
- Escalation logic

**Time**: 45 minutes
**Difficulty**: Advanced
**Prerequisites**: n8n, Slack/Email, Database

### Step 1: Initiate Approval Request

```typescript
const initiateApproval = {
  name: "New Approval Request",
  type: "n8n-nodes-base.webhook",
  parameters: {
    httpMethod: "POST",
    path: "approval-request",
    responseMode: "responseNode"
  },
  position: [250, 300]
};
```

### Step 2: Validate and Store Request

```typescript
const validateRequest = {
  name: "Validate Request",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
const request = $input.item.json.body;

// Validate required fields
const required = ['requestor_email', 'request_type', 'amount', 'description'];
const missing = required.filter(field => !request[field]);

if (missing.length > 0) {
  throw new Error(\`Missing required fields: \${missing.join(', ')}\`);
}

// Validate amount
const amount = parseFloat(request.amount);
if (isNaN(amount) || amount <= 0) {
  throw new Error('Invalid amount');
}

return {
  json: {
    ...request,
    amount: amount,
    status: 'pending',
    approval_stage: 1,
    created_at: new Date().toISOString(),
    request_id: \`REQ-\${Date.now()}\`
  }
};
`
  },
  position: [450, 300]
};
```

### Step 3: Determine Approval Path

```typescript
const determineApprovalPath = {
  name: "Determine Approval Path",
  type: "n8n-nodes-base.switch",
  parameters: {
    dataPropertyName: "amount",
    rules: {
      rules: [
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.amount }}",
              rightValue: 1000,
              operator: { type: "number", operation: "smallerEqual" }
            }]
          },
          outputKey: "manager_only"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.amount }}",
              rightValue: 5000,
              operator: { type: "number", operation: "smallerEqual" }
            }]
          },
          outputKey: "manager_and_director"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.amount }}",
              rightValue: 5000,
              operator: { type: "number", operation: "larger" }
            }]
          },
          outputKey: "full_approval_chain"
        }
      ]
    }
  },
  position: [650, 300]
};
```

**Approval Paths**:
- ≤ $1,000: Manager approval only
- ≤ $5,000: Manager + Director
- > $5,000: Manager + Director + VP

### Step 4: Store Approval Request

```typescript
const storeRequest = {
  name: "Store in Database",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "approval_requests",
    columns: "request_id,requestor_email,request_type,amount,description,status,approval_stage,created_at"
  },
  position: [850, 300]
};
```

### Step 5: Notify Manager

```typescript
const notifyManager = {
  name: "Notify Manager",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "@manager",
    text: `New approval request requires your attention:

📋 Request ID: {{ $json.request_id }}
👤 Requestor: {{ $json.requestor_email }}
📝 Type: {{ $json.request_type }}
💰 Amount: ${{ $json.amount }}
📄 Description: {{ $json.description }}

Please review and approve/reject: https://approvals.company.com/{{ $json.request_id }}`,
    attachments: [{
      actions: [
        {
          name: "approve",
          text: "Approve",
          type: "button",
          value: "approve",
          style: "primary"
        },
        {
          name: "reject",
          text: "Reject",
          type: "button",
          value: "reject",
          style: "danger"
        }
      ]
    }]
  },
  position: [1050, 300]
};
```

### Step 6: Wait for Manager Response

```typescript
const waitForManagerApproval = {
  name: "Wait for Manager Decision",
  type: "n8n-nodes-base.webhook",
  parameters: {
    httpMethod: "POST",
    path: "approval-decision",
    responseMode: "lastNode"
  },
  position: [1250, 300]
};
```

### Step 7: Check for Timeout

Implement timeout escalation:

```typescript
const checkTimeout = {
  name: "Check if Timed Out",
  type: "n8n-nodes-base.wait",
  parameters: {
    amount: 24,
    unit: "hours",
    resume: "webhook"
  },
  position: [1450, 300]
};
```

### Step 8: Handle Timeout Escalation

```typescript
const escalateTimeout = {
  name: "Escalate to Director",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "@director",
    text: `⏰ ESCALATION: Approval request timed out

The following request has been pending for 24 hours without manager response:

📋 Request ID: {{ $json.request_id }}
👤 Requestor: {{ $json.requestor_email }}
💰 Amount: ${{ $json.amount }}

Original manager: @manager
Please review immediately: https://approvals.company.com/{{ $json.request_id }}`
  },
  position: [1650, 250]
};
```

### Step 9: Process Manager Decision

```typescript
const processManagerDecision = {
  name: "Process Manager Decision",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
const decision = $input.item.json.body;
const originalRequest = $('Store in Database').item.json;

return {
  json: {
    ...originalRequest,
    manager_decision: decision.decision,
    manager_comment: decision.comment || '',
    manager_decided_at: new Date().toISOString(),
    decision_by: decision.approver_email
  }
};
`
  },
  position: [1450, 400]
};
```

### Step 10: Route Based on Decision

```typescript
const routeByDecision = {
  name: "Route by Manager Decision",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      conditions: [{
        leftValue: "={{ $json.manager_decision }}",
        rightValue: "approved",
        operator: { type: "string", operation: "equals" }
      }]
    }
  },
  position: [1650, 400]
};
```

### Step 11: Check if More Approvals Needed

```typescript
const needsMoreApprovals = {
  name: "Needs More Approvals?",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      options: {
        combineOperation: "any"
      },
      conditions: [
        {
          leftValue: "={{ $json.approval_path }}",
          rightValue: "manager_and_director",
          operator: { type: "string", operation: "equals" }
        },
        {
          leftValue: "={{ $json.approval_path }}",
          rightValue: "full_approval_chain",
          operator: { type: "string", operation: "equals" }
        }
      ]
    }
  },
  position: [1850, 350]
};
```

### Step 12: Director Approval Stage

```typescript
const notifyDirector = {
  name: "Notify Director",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "@director",
    text: `Manager approved - Director approval needed:

📋 Request ID: {{ $json.request_id }}
👤 Requestor: {{ $json.requestor_email }}
💰 Amount: ${{ $json.amount }}
✅ Manager: Approved by {{ $json.decision_by }}
💬 Manager comment: {{ $json.manager_comment }}

Please review: https://approvals.company.com/{{ $json.request_id }}`
  },
  position: [2050, 300]
};
```

### Step 13: VP Approval Stage (if needed)

```typescript
const needsVPApproval = {
  name: "Needs VP Approval?",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      conditions: [{
        leftValue: "={{ $json.approval_path }}",
        rightValue: "full_approval_chain",
        operator: { type: "string", operation: "equals" }
      }]
    }
  },
  position: [2250, 300]
};

const notifyVP = {
  name: "Notify VP",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "@vp",
    text: `Final approval needed from VP:

📋 Request ID: {{ $json.request_id }}
💰 Amount: ${{ $json.amount }}
✅ Manager: Approved
✅ Director: Approved

Please provide final approval: https://approvals.company.com/{{ $json.request_id }}`
  },
  position: [2450, 300]
};
```

### Step 14: Mark as Fully Approved

```typescript
const markApproved = {
  name: "Mark as Approved",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "update",
    table: "approval_requests",
    updateKey: "request_id",
    columns: "status,approved_at,approval_chain",
    additionalFields: {}
  },
  position: [2650, 300]
};
```

### Step 15: Handle Rejection

```typescript
const markRejected = {
  name: "Mark as Rejected",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "update",
    table: "approval_requests",
    updateKey: "request_id",
    columns: "status,rejected_at,rejected_by,rejection_reason"
  },
  position: [1850, 550]
};
```

### Step 16: Notify Requestor of Final Decision

```typescript
const notifyRequestorApproved = {
  name: "Notify Requestor - Approved",
  type: "n8n-nodes-base.emailSend",
  parameters: {
    toEmail: "={{ $json.requestor_email }}",
    subject: "✅ Your request {{ $json.request_id }} has been approved",
    text: `Good news! Your request has been fully approved.

Request ID: {{ $json.request_id }}
Type: {{ $json.request_type }}
Amount: ${{ $json.amount }}
Approved at: {{ $json.approved_at }}
Approval chain: {{ $json.approval_chain }}

Next steps: [Your next steps here]`
  },
  position: [2850, 300]
};

const notifyRequestorRejected = {
  name: "Notify Requestor - Rejected",
  type: "n8n-nodes-base.emailSend",
  parameters: {
    toEmail: "={{ $json.requestor_email }}",
    subject: "❌ Your request {{ $json.request_id }} was not approved",
    text: `Unfortunately, your request was not approved.

Request ID: {{ $json.request_id }}
Type: {{ $json.request_type }}
Amount: ${{ $json.amount }}
Rejected by: {{ $json.rejected_by }}
Reason: {{ $json.rejection_reason }}

If you have questions, please contact {{ $json.rejected_by }}.`
  },
  position: [2050, 550]
};
```

### Advanced: Parallel Approvals

For requests requiring multiple approvals simultaneously:

```typescript
const parallelApprovals = {
  name: "Notify All Approvers",
  type: "n8n-nodes-base.splitInBatches",
  parameters: {
    batchSize: 1,
    options: {}
  },
  position: [1050, 150]
};

// Send to multiple approvers in parallel
const connections = {
  "Notify All Approvers": {
    main: [
      [
        { node: "Notify Manager" },
        { node: "Notify Director" },
        { node: "Notify Department Head" }
      ]
    ]
  }
};
```

### Advanced: Approval Delegation

Allow approvers to delegate:

```typescript
const checkDelegation = {
  name: "Check for Delegation",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "executeQuery",
    query: "SELECT delegate_to FROM delegations WHERE approver_email = $1 AND active = true",
    additionalFields: {
      queryParameters: "={{ $json.original_approver }}"
    }
  },
  position: [1250, 150]
};
```

### Monitoring and Reporting

Track approval metrics:

```typescript
const logApprovalMetrics = {
  name: "Log Approval Metrics",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "approval_metrics",
    columns: "request_id,total_time_seconds,stages_completed,final_status,created_at"
  },
  position: [3050, 300]
};
```

---

## 7. Error Handling and Monitoring

### Overview
Implement comprehensive error handling and monitoring for production workflows.

**What You'll Learn**:
- Error catching strategies
- Retry mechanisms
- Error logging
- Alert systems
- Performance monitoring

**Time**: 40 minutes
**Difficulty**: Advanced
**Prerequisites**: Understanding of workflows, monitoring tools

### Pattern 1: Try-Catch with Error Nodes

```typescript
const tryOperation = {
  name: "Try API Call",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "POST",
    url: "https://api.example.com/data",
    options: {}
  },
  continueOnFail: true,
  onError: "continueErrorOutput",
  position: [450, 300]
};
```

**Key Settings**:
- `continueOnFail: true` - Don't stop workflow
- `onError: "continueErrorOutput"` - Route errors to error output

### Pattern 2: Error Classification

```typescript
const classifyError = {
  name: "Classify Error Type",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
const error = $input.item.json.error;

let errorType = 'unknown';
let severity = 'medium';
let retryable = false;

if (error.message) {
  const msg = error.message.toLowerCase();

  // Network errors
  if (msg.includes('timeout') || msg.includes('econnrefused')) {
    errorType = 'network';
    severity = 'high';
    retryable = true;
  }
  // Authentication errors
  else if (msg.includes('401') || msg.includes('unauthorized')) {
    errorType = 'authentication';
    severity = 'high';
    retryable = false;
  }
  // Rate limiting
  else if (msg.includes('429') || msg.includes('rate limit')) {
    errorType = 'rate_limit';
    severity = 'medium';
    retryable = true;
  }
  // Validation errors
  else if (msg.includes('400') || msg.includes('bad request')) {
    errorType = 'validation';
    severity = 'low';
    retryable = false;
  }
  // Server errors
  else if (msg.includes('500') || msg.includes('server error')) {
    errorType = 'server';
    severity = 'high';
    retryable = true;
  }
}

return {
  json: {
    ...error,
    errorType,
    severity,
    retryable,
    timestamp: new Date().toISOString(),
    workflow: $workflow.name,
    execution: $execution.id,
    node: $input.item.json.node?.name || 'unknown'
  }
};
`
  },
  position: [650, 400]
};
```

### Pattern 3: Smart Retry Logic

```typescript
const shouldRetry = {
  name: "Should Retry?",
  type: "n8n-nodes-base.if",
  parameters: {
    conditions: {
      options: {
        combineOperation: "all"
      },
      conditions: [
        {
          leftValue: "={{ $json.retryable }}",
          rightValue: true,
          operator: { type: "boolean", operation: "equals" }
        },
        {
          leftValue: "={{ $json.retry_count || 0 }}",
          rightValue: 3,
          operator: { type: "number", operation: "smaller" }
        }
      ]
    }
  },
  position: [850, 400]
};
```

```typescript
const exponentialBackoff = {
  name: "Wait with Exponential Backoff",
  type: "n8n-nodes-base.wait",
  parameters: {
    amount: "={{ Math.pow(2, $json.retry_count || 0) }}",
    unit: "seconds"
  },
  position: [1050, 350]
};
```

**Backoff Strategy**:
- Retry 1: 2^0 = 1 second
- Retry 2: 2^1 = 2 seconds
- Retry 3: 2^2 = 4 seconds

### Pattern 4: Comprehensive Error Logging

```typescript
const logError = {
  name: "Log Error to Database",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "insert",
    table: "error_logs",
    columns: "workflow_name,execution_id,node_name,error_type,severity,error_message,stack_trace,retry_count,retryable,created_at"
  },
  position: [1050, 500]
};
```

**Error Log Schema**:
```sql
CREATE TABLE error_logs (
  id SERIAL PRIMARY KEY,
  workflow_name VARCHAR(255),
  execution_id VARCHAR(255),
  node_name VARCHAR(255),
  error_type VARCHAR(50),
  severity VARCHAR(20),
  error_message TEXT,
  stack_trace TEXT,
  retry_count INTEGER,
  retryable BOOLEAN,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Pattern 5: Alert Routing by Severity

```typescript
const routeBySeverity = {
  name: "Route by Severity",
  type: "n8n-nodes-base.switch",
  parameters: {
    dataPropertyName: "severity",
    rules: {
      rules: [
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.severity }}",
              rightValue: "critical",
              operator: { type: "string", operation: "equals" }
            }]
          },
          outputKey: "critical"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.severity }}",
              rightValue: "high",
              operator: { type: "string", operation: "equals" }
            }]
          },
          outputKey: "high"
        },
        {
          conditions: {
            conditions: [{
              leftValue: "={{ $json.severity }}",
              rightValue: "medium",
              operator: { type: "string", operation: "equals" }
            }]
          },
          outputKey: "medium"
        }
      ]
    },
    fallbackOutput: "low"
  },
  position: [1250, 400]
};
```

### Pattern 6: Multi-Channel Alerting

**Critical Errors** - PagerDuty + Slack + Email:

```typescript
const pagerDutyAlert = {
  name: "Alert PagerDuty",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "POST",
    url: "https://events.pagerduty.com/v2/enqueue",
    sendBody: true,
    jsonParameters: true,
    body: {
      routing_key: "={{ $env.PAGERDUTY_KEY }}",
      event_action: "trigger",
      payload: {
        summary: "Critical workflow error in {{ $json.workflow }}",
        severity: "critical",
        source: "n8n",
        custom_details: {
          workflow: "={{ $json.workflow }}",
          node: "={{ $json.node }}",
          error: "={{ $json.error_message }}"
        }
      }
    }
  },
  position: [1450, 250]
};
```

**High Priority** - Slack + Email:

```typescript
const slackAlert = {
  name: "Alert Slack",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "#alerts",
    text: `🚨 High Priority Error

*Workflow*: {{ $json.workflow }}
*Node*: {{ $json.node }}
*Error Type*: {{ $json.errorType }}
*Message*: {{ $json.error_message }}
*Execution*: {{ $json.execution }}
*Time*: {{ $json.timestamp }}`,
    attachments: [{
      color: "danger",
      fields: [
        { title: "Retryable", value: "={{ $json.retryable }}", short: true },
        { title: "Retry Count", value: "={{ $json.retry_count }}", short: true }
      ]
    }]
  },
  position: [1450, 350]
};
```

**Medium Priority** - Slack only:

```typescript
const slackNotification = {
  name: "Notify Slack",
  type: "n8n-nodes-base.slack",
  parameters: {
    resource: "message",
    operation: "post",
    channel: "#workflow-errors",
    text: "⚠️ Workflow error occurred - see error log for details"
  },
  position: [1450, 450]
};
```

### Pattern 7: Performance Monitoring

```typescript
const measurePerformance = {
  name: "Measure Node Performance",
  type: "n8n-nodes-base.code",
  parameters: {
    mode: "runOnceForEachItem",
    jsCode: `
// Get execution metadata
const executionData = $execution;
const startTime = executionData.startedAt;
const currentTime = new Date();
const durationMs = currentTime - new Date(startTime);

// Get node execution times
const nodeExecutions = executionData.data?.resultData?.runData || {};
const nodeTimes = {};

for (const [nodeName, runs] of Object.entries(nodeExecutions)) {
  const lastRun = runs[runs.length - 1];
  if (lastRun?.startTime && lastRun?.executionTime) {
    nodeTimes[nodeName] = lastRun.executionTime;
  }
}

// Find slowest nodes
const sortedNodes = Object.entries(nodeTimes)
  .sort(([,a], [,b]) => b - a)
  .slice(0, 5);

return {
  json: {
    workflow: $workflow.name,
    execution_id: $execution.id,
    total_duration_ms: durationMs,
    node_count: Object.keys(nodeExecutions).length,
    slowest_nodes: sortedNodes.map(([name, time]) => ({ name, time_ms: time })),
    timestamp: currentTime.toISOString()
  }
};
`
  },
  position: [1650, 300]
};
```

### Pattern 8: Health Check Endpoint

```typescript
const healthCheckWebhook = {
  name: "Health Check Endpoint",
  type: "n8n-nodes-base.webhook",
  parameters: {
    httpMethod: "GET",
    path: "health",
    responseMode: "responseNode"
  },
  position: [250, 700]
};

const checkWorkflowHealth = {
  name: "Check Workflow Health",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "executeQuery",
    query: `
      SELECT
        workflow_name,
        COUNT(*) as error_count,
        MAX(created_at) as last_error
      FROM error_logs
      WHERE created_at > NOW() - INTERVAL '1 hour'
      GROUP BY workflow_name
      HAVING COUNT(*) > 10
    `
  },
  position: [450, 700]
};

const healthResponse = {
  name: "Health Check Response",
  type: "n8n-nodes-base.respondToWebhook",
  parameters: {
    options: {
      responseCode: "={{ $json.length > 0 ? 503 : 200 }}",
      responseData: JSON.stringify({
        status: "={{ $json.length > 0 ? 'unhealthy' : 'healthy' }}",
        timestamp: "={{ $now.toISO() }}",
        high_error_workflows: "={{ $json }}",
        message: "={{ $json.length > 0 ? 'Some workflows experiencing high error rates' : 'All systems operational' }}"
      })
    }
  },
  position: [650, 700]
};
```

### Pattern 9: Error Recovery Workflow

Create a separate workflow to monitor and recover from errors:

```typescript
const monitorErrors = {
  name: "Check for Stuck Workflows",
  type: "n8n-nodes-base.scheduleTrigger",
  parameters: {
    rule: {
      interval: [{
        field: "minutes",
        minutesInterval: 15
      }]
    }
  },
  position: [250, 900]
};

const findStuckExecutions = {
  name: "Find Stuck Executions",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "executeQuery",
    query: `
      SELECT
        workflow_name,
        execution_id,
        node_name,
        created_at
      FROM error_logs
      WHERE
        error_type IN ('network', 'timeout')
        AND retryable = true
        AND retry_count < 3
        AND created_at > NOW() - INTERVAL '1 hour'
    `
  },
  position: [450, 900]
};

const retriggerWorkflow = {
  name: "Retrigger Workflow",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "POST",
    url: "={{ $env.N8N_URL }}/api/v1/workflows/{{ $json.workflow_id }}/activate",
    authentication: "predefinedCredentialType",
    nodeCredentialType: "n8nApi"
  },
  position: [650, 900]
};
```

### Pattern 10: Metrics Dashboard Data

```typescript
const generateMetrics = {
  name: "Generate Error Metrics",
  type: "n8n-nodes-base.postgres",
  parameters: {
    operation: "executeQuery",
    query: `
      SELECT
        DATE_TRUNC('hour', created_at) as hour,
        error_type,
        severity,
        COUNT(*) as error_count,
        AVG(retry_count) as avg_retries
      FROM error_logs
      WHERE created_at > NOW() - INTERVAL '24 hours'
      GROUP BY hour, error_type, severity
      ORDER BY hour DESC
    `
  },
  position: [850, 700]
};

const sendToMonitoring = {
  name: "Send to Grafana/Datadog",
  type: "n8n-nodes-base.httpRequest",
  parameters: {
    method: "POST",
    url: "https://your-monitoring-service.com/api/metrics",
    sendBody: true,
    jsonParameters: true,
    body: "={{ $json }}"
  },
  position: [1050, 700]
};
```

### Best Practices Summary

**Error Handling**:
1. Always use `continueOnFail: true` for error paths
2. Classify errors by type and severity
3. Implement smart retry with exponential backoff
4. Log all errors to a centralized system

**Monitoring**:
1. Track performance metrics for all workflows
2. Set up health check endpoints
3. Monitor error rates and patterns
4. Create dashboards for visibility

**Alerting**:
1. Route alerts based on severity
2. Use multiple channels for critical errors
3. Include context in alert messages
4. Implement on-call rotation

**Recovery**:
1. Build automatic recovery workflows
2. Monitor for stuck executions
3. Implement circuit breaker patterns
4. Have manual override options

---

## Additional Resources

### Documentation
- [n8n Official Docs](https://docs.n8n.io)
- [n8n Expression Reference](https://docs.n8n.io/code-examples/expressions/)
- [Node Reference](https://docs.n8n.io/integrations/builtin/)

### MCP Tools
- Use `get_node_documentation` for detailed node info
- Use `search_templates` to find similar workflows
- Use `validate_workflow` before deployment

### Community
- [n8n Community Forum](https://community.n8n.io)
- [n8n GitHub](https://github.com/n8n-io/n8n)

### Templates
- Search templates: `search_templates`
- Get patterns: Query for "pattern" in template search
- Node-specific examples: `get_node_for_task`
