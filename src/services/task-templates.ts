/**
 * Task Templates Service
 * 
 * Provides pre-configured node settings for common tasks.
 * This helps AI agents quickly configure nodes for specific use cases.
 */

export interface TaskTemplate {
  task: string;
  description: string;
  nodeType: string;
  configuration: Record<string, any>;
  userMustProvide: Array<{
    property: string;
    description: string;
    example?: any;
  }>;
  optionalEnhancements?: Array<{
    property: string;
    description: string;
    when?: string;
  }>;
  notes?: string[];
  expressionExamples?: Array<{
    pattern: string;
    description: string;
    example: string;
  }>;
  // Metadata for enhanced discovery and guidance
  metadata?: {
    difficulty?: 'beginner' | 'intermediate' | 'advanced';
    category?: string;
    subcategory?: string;
    tags?: string[];
    useCases?: string[];
    prerequisites?: string[];
    relatedTemplates?: string[];
    estimatedTime?: string;
    version?: string;
  };
}

export class TaskTemplates {
  private static metadataCache: Record<string, TaskTemplate['metadata']> | null = null;

  private static templates: Record<string, TaskTemplate> = {
    // HTTP Request Tasks
    'get_api_data': {
      task: 'get_api_data',
      description: 'Make a simple GET request to retrieve data from an API',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'GET',
        url: '',
        authentication: 'none',
        // Default error handling for API calls
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 3,
        waitBetweenTries: 1000,
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'The API endpoint URL',
          example: 'https://api.example.com/users'
        }
      ],
      optionalEnhancements: [
        {
          property: 'authentication',
          description: 'Add authentication if the API requires it',
          when: 'API requires authentication'
        },
        {
          property: 'sendHeaders',
          description: 'Add custom headers if needed',
          when: 'API requires specific headers'
        },
        {
          property: 'alwaysOutputData',
          description: 'Set to true to capture error responses',
          when: 'Need to debug API errors'
        }
      ],
      expressionExamples: [
        {
          pattern: 'URL with dynamic ID',
          description: 'Build API URL with ID from previous node',
          example: 'https://api.example.com/users/{{ $json.userId }}'
        },
        {
          pattern: 'URL with query parameters',
          description: 'Add query parameters dynamically',
          example: 'https://api.example.com/search?q={{ $json.searchTerm }}&limit=10'
        },
        {
          pattern: 'URL from workflow data',
          description: 'Use URL stored in workflow variable',
          example: '{{ $node["Set Variables"].json.apiEndpoint }}/users'
        }
      ]
    },
    
    'post_json_request': {
      task: 'post_json_request',
      description: 'Send JSON data to an API endpoint',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'POST',
        url: '',
        sendBody: true,
        contentType: 'json',
        specifyBody: 'json',
        jsonBody: '',
        // POST requests might modify data, so be careful with retries
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 2,
        waitBetweenTries: 1000,
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'The API endpoint URL',
          example: 'https://api.example.com/users'
        },
        {
          property: 'jsonBody',
          description: 'The JSON data to send',
          example: '{\n  "name": "John Doe",\n  "email": "john@example.com"\n}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'authentication',
          description: 'Add authentication if required'
        },
        {
          property: 'onError',
          description: 'Set to "continueRegularOutput" for non-critical operations',
          when: 'Failure should not stop the workflow'
        }
      ],
      notes: [
        'Make sure jsonBody contains valid JSON',
        'Content-Type header is automatically set to application/json',
        'Be careful with retries on non-idempotent operations'
      ],
      expressionExamples: [
        {
          pattern: 'Simple field mapping',
          description: 'Map fields from previous node data',
          example: '{\n  "name": "{{ $json.fullName }}",\n  "email": "{{ $json.emailAddress }}"\n}'
        },
        {
          pattern: 'Nested object construction',
          description: 'Build nested JSON from flat data',
          example: '{\n  "user": {\n    "name": "{{ $json.name }}",\n    "contact": {\n      "email": "{{ $json.email }}",\n      "phone": "{{ $json.phone }}"\n    }\n  }\n}'
        },
        {
          pattern: 'Conditional field inclusion',
          description: 'Include field only if it exists',
          example: '{\n  "name": "{{ $json.name }}",\n  "email": "{{ $json.email }}",\n  "phone": "{{ $json.phone || \\"N/A\\" }}"\n}'
        },
        {
          pattern: 'Array mapping in JSON',
          description: 'Transform array data into JSON body',
          example: '{\n  "items": {{ $json.products.map(p => ({ id: p.id, qty: p.quantity })) }}\n}'
        }
      ]
    },
    
    'call_api_with_auth': {
      task: 'call_api_with_auth',
      description: 'Make an authenticated API request',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'GET',
        url: '',
        authentication: 'genericCredentialType',
        genericAuthType: 'headerAuth',
        sendHeaders: true,
        // Authentication calls should handle auth failures gracefully
        onError: 'continueErrorOutput',
        retryOnFail: true,
        maxTries: 3,
        waitBetweenTries: 2000,
        alwaysOutputData: true,
        headerParameters: {
          parameters: [
            {
              name: '',
              value: ''
            }
          ]
        }
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'The API endpoint URL'
        },
        {
          property: 'headerParameters.parameters[0].name',
          description: 'The header name for authentication',
          example: 'Authorization'
        },
        {
          property: 'headerParameters.parameters[0].value',
          description: 'The authentication value',
          example: 'Bearer YOUR_API_KEY'
        }
      ],
      optionalEnhancements: [
        {
          property: 'method',
          description: 'Change to POST/PUT/DELETE as needed'
        }
      ],
      expressionExamples: [
        {
          pattern: 'Dynamic auth token',
          description: 'Use token from previous node',
          example: 'Bearer {{ $node["Get Token"].json.access_token }}'
        },
        {
          pattern: 'API key header',
          description: 'Set API key in header',
          example: '{{ $node["Config"].json.apiKey }}'
        },
        {
          pattern: 'Custom header value',
          description: 'Build custom header value',
          example: '{{ $workflow.id }}-{{ $execution.id }}'
        }
      ]
    },
    
    // Webhook Tasks
    'receive_webhook': {
      task: 'receive_webhook',
      description: 'Set up a webhook to receive data from external services',
      nodeType: 'nodes-base.webhook',
      configuration: {
        httpMethod: 'POST',
        path: 'webhook',
        responseMode: 'lastNode',
        responseData: 'allEntries',
        // Webhooks should always respond, even on error
        onError: 'continueRegularOutput',
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'path',
          description: 'The webhook path (will be appended to your n8n URL)',
          example: 'github-webhook'
        }
      ],
      optionalEnhancements: [
        {
          property: 'httpMethod',
          description: 'Change if the service sends GET/PUT/etc'
        },
        {
          property: 'responseCode',
          description: 'Set custom response code (default 200)'
        }
      ],
      notes: [
        'The full webhook URL will be: https://your-n8n.com/webhook/[path]',
        'Test URL will be different from production URL'
      ],
      expressionExamples: [
        {
          pattern: 'Access webhook body',
          description: 'Read webhook payload (most common)',
          example: '{{ $json.body }}'
        },
        {
          pattern: 'Access specific body field',
          description: 'Read specific field from webhook',
          example: '{{ $json.body.event_type }}'
        },
        {
          pattern: 'Read webhook headers',
          description: 'Access HTTP headers',
          example: '{{ $json.headers["x-github-event"] }}'
        },
        {
          pattern: 'Get query parameters',
          description: 'Read query string values',
          example: '{{ $json.query.token }}'
        }
      ]
    },
    
    'webhook_with_response': {
      task: 'webhook_with_response',
      description: 'Receive webhook and send custom response',
      nodeType: 'nodes-base.webhook',
      configuration: {
        httpMethod: 'POST',
        path: 'webhook',
        responseMode: 'responseNode',
        responseData: 'firstEntryJson',
        responseCode: 200,
        // Ensure webhook always sends response
        onError: 'continueRegularOutput',
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'path',
          description: 'The webhook path'
        }
      ],
      notes: [
        'Use with a Respond to Webhook node to send custom response',
        'responseMode: responseNode requires a Respond to Webhook node'
      ]
    },
    
    'process_webhook_data': {
      task: 'process_webhook_data',
      description: 'Process incoming webhook data with Code node (shows correct data access)',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        jsCode: `// ⚠️ CRITICAL: Webhook data is nested under 'body' property!
// Connect this Code node after a Webhook node

// Access webhook payload data - it's under .body, not directly under .json
const webhookData = items[0].json.body;  // ✅ CORRECT
const headers = items[0].json.headers;   // HTTP headers
const query = items[0].json.query;       // Query parameters

// Common mistake to avoid:
// const command = items[0].json.testCommand;  // ❌ WRONG - will be undefined!
// const command = items[0].json.body.testCommand;  // ✅ CORRECT

// Process the webhook data
try {
  // Validate required fields
  if (!webhookData.command) {
    throw new Error('Missing required field: command');
  }

  // Process based on command
  let result = {};
  switch (webhookData.command) {
    case 'process':
      result = {
        status: 'processed',
        data: webhookData.data,
        processedAt: DateTime.now().toISO()
      };
      break;

    case 'validate':
      result = {
        status: 'validated',
        isValid: true,
        validatedFields: Object.keys(webhookData.data || {})
      };
      break;

    default:
      result = {
        status: 'unknown_command',
        command: webhookData.command
      };
  }

  // Return processed data
  return [{
    json: {
      ...result,
      requestId: headers['x-request-id'] || crypto.randomUUID(),
      source: query.source || 'webhook',
      originalCommand: webhookData.command,
      metadata: {
        httpMethod: items[0].json.httpMethod,
        webhookPath: items[0].json.webhookPath,
        timestamp: DateTime.now().toISO()
      }
    }
  }];

} catch (error) {
  // Return error response
  return [{
    json: {
      status: 'error',
      error: error.message,
      timestamp: DateTime.now().toISO()
    }
  }];
}`,
        onError: 'continueRegularOutput'
      },
      userMustProvide: [],
      notes: [
        '⚠️ WEBHOOK DATA IS AT items[0].json.body, NOT items[0].json',
        'This is the most common webhook processing mistake',
        'Headers are at items[0].json.headers',
        'Query parameters are at items[0].json.query',
        'Connect this Code node directly after a Webhook node'
      ],
      expressionExamples: [
        {
          pattern: 'Access webhook body',
          description: 'Correct way to access webhook payload data',
          example: '{{ $json.body.fieldName }}'
        },
        {
          pattern: 'Access webhook headers',
          description: 'Read HTTP headers from webhook',
          example: '{{ $json.headers["content-type"] }}'
        },
        {
          pattern: 'Access query parameters',
          description: 'Read query string parameters',
          example: '{{ $json.query.source }}'
        },
        {
          pattern: 'Safe webhook access with fallback',
          description: 'Access webhook data with default value',
          example: '{{ $json.body.userId || "anonymous" }}'
        }
      ]
    },
    
    // Database Tasks
    'query_postgres': {
      task: 'query_postgres',
      description: 'Query data from PostgreSQL database',
      nodeType: 'nodes-base.postgres',
      configuration: {
        operation: 'executeQuery',
        query: '',
        // Database reads can continue on error
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 3,
        waitBetweenTries: 1000
      },
      userMustProvide: [
        {
          property: 'query',
          description: 'The SQL query to execute',
          example: 'SELECT * FROM users WHERE active = true LIMIT 10'
        }
      ],
      optionalEnhancements: [
        {
          property: 'additionalFields.queryParams',
          description: 'Use parameterized queries for security',
          when: 'Using dynamic values'
        }
      ],
      notes: [
        'Always use parameterized queries to prevent SQL injection',
        'Configure PostgreSQL credentials in n8n'
      ],
      expressionExamples: [
        {
          pattern: 'Dynamic WHERE clause',
          description: 'Build query with dynamic value',
          example: 'SELECT * FROM users WHERE id = {{ $json.userId }}'
        },
        {
          pattern: 'Date range query',
          description: 'Query with date range',
          example: "SELECT * FROM orders WHERE created_at >= '{{ DateTime.now().minus({days: 7}).toFormat(\"yyyy-MM-dd\") }}'"
        },
        {
          pattern: 'Parameterized query',
          description: 'Use safe parameterized queries',
          example: 'SELECT * FROM users WHERE email = $1'
        }
      ]
    },
    
    'insert_postgres_data': {
      task: 'insert_postgres_data',
      description: 'Insert data into PostgreSQL table',
      nodeType: 'nodes-base.postgres',
      configuration: {
        operation: 'insert',
        table: '',
        columns: '',
        returnFields: '*',
        // Database writes should stop on error by default
        onError: 'stopWorkflow',
        retryOnFail: true,
        maxTries: 2,
        waitBetweenTries: 1000
      },
      userMustProvide: [
        {
          property: 'table',
          description: 'The table name',
          example: 'users'
        },
        {
          property: 'columns',
          description: 'Comma-separated column names',
          example: 'name,email,created_at'
        }
      ],
      notes: [
        'Input data should match the column structure',
        'Use expressions like {{ $json.fieldName }} to map data'
      ],
      expressionExamples: [
        {
          pattern: 'Map field to column',
          description: 'Map data field to database column',
          example: '{{ $json.fullName }}'
        },
        {
          pattern: 'Current timestamp',
          description: 'Insert current date/time',
          example: '{{ DateTime.now().toISO() }}'
        },
        {
          pattern: 'Transform before insert',
          description: 'Modify data before inserting',
          example: '{{ $json.email.toLowerCase() }}'
        }
      ]
    },
    
    // AI/LangChain Tasks
    'chat_with_ai': {
      task: 'chat_with_ai',
      description: 'Send a message to an AI model and get response',
      nodeType: 'nodes-base.openAi',
      configuration: {
        resource: 'chat',
        operation: 'message',
        modelId: 'gpt-3.5-turbo',
        messages: {
          values: [
            {
              role: 'user',
              content: ''
            }
          ]
        },
        // AI calls should handle rate limits and API errors
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 3,
        waitBetweenTries: 5000,
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'messages.values[0].content',
          description: 'The message to send to the AI',
          example: '{{ $json.userMessage }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'modelId',
          description: 'Change to gpt-4 for better results'
        },
        {
          property: 'options.temperature',
          description: 'Adjust creativity (0-1)'
        },
        {
          property: 'options.maxTokens',
          description: 'Limit response length'
        }
      ],
      expressionExamples: [
        {
          pattern: 'Access AI response',
          description: 'Get the AI response text from OpenAI node',
          example: '{{ $json.message.content }}'
        },
        {
          pattern: 'Parse AI JSON response',
          description: 'Parse JSON from AI response',
          example: '{{ JSON.parse($json.message.content) }}'
        },
        {
          pattern: 'Dynamic prompt construction',
          description: 'Build prompt with data from previous nodes',
          example: 'Analyze this data: {{ JSON.stringify($json.data) }}'
        },
        {
          pattern: 'Multi-line prompt with data',
          description: 'Create complex prompt with multiple data points',
          example: 'User: {{ $json.name }}\\nQuestion: {{ $json.question }}\\nContext: {{ $json.context }}'
        }
      ]
    },
    
    'ai_agent_workflow': {
      task: 'ai_agent_workflow',
      description: 'Create an AI agent that can use tools',
      nodeType: 'nodes-langchain.agent',
      configuration: {
        text: '',
        outputType: 'output',
        systemMessage: 'You are a helpful assistant.'
      },
      userMustProvide: [
        {
          property: 'text',
          description: 'The input prompt for the agent',
          example: '{{ $json.query }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'systemMessage',
          description: 'Customize the agent\'s behavior'
        }
      ],
      notes: [
        'Connect tool nodes to give the agent capabilities',
        'Configure the AI model credentials'
      ]
    },
    
    // Data Processing Tasks
    'transform_data': {
      task: 'transform_data',
      description: 'Transform data structure using JavaScript',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        jsCode: `// Transform each item
const results = [];

for (const item of items) {
  results.push({
    json: {
      // Transform your data here
      id: item.json.id,
      processedAt: new Date().toISOString()
    }
  });
}

return results;`
      },
      userMustProvide: [],
      notes: [
        'Access input data via items array',
        'Each item has a json property with the data',
        'Return array of objects with json property'
      ],
      expressionExamples: [
        {
          pattern: 'Map array values',
          description: 'Transform array into new structure',
          example: '{{ $json.users.map(u => u.email) }}'
        },
        {
          pattern: 'Filter array',
          description: 'Filter items based on condition',
          example: '{{ $json.products.filter(p => p.price > 100) }}'
        },
        {
          pattern: 'Find specific item',
          description: 'Find item matching criteria',
          example: '{{ $json.orders.find(o => o.id === "123") }}'
        },
        {
          pattern: 'Array reduce',
          description: 'Calculate sum or aggregate data',
          example: '{{ $json.items.reduce((sum, item) => sum + item.price, 0) }}'
        },
        {
          pattern: 'Join array values',
          description: 'Concatenate array into string',
          example: '{{ $json.tags.join(", ") }}'
        }
      ]
    },
    
    'filter_data': {
      task: 'filter_data',
      description: 'Filter items based on conditions',
      nodeType: 'nodes-base.if',
      configuration: {
        conditions: {
          conditions: [
            {
              leftValue: '',
              rightValue: '',
              operator: {
                type: 'string',
                operation: 'equals'
              }
            }
          ]
        }
      },
      userMustProvide: [
        {
          property: 'conditions.conditions[0].leftValue',
          description: 'The value to check',
          example: '{{ $json.status }}'
        },
        {
          property: 'conditions.conditions[0].rightValue',
          description: 'The value to compare against',
          example: 'active'
        }
      ],
      notes: [
        'True output contains matching items',
        'False output contains non-matching items'
      ],
      expressionExamples: [
        {
          pattern: 'Check field value',
          description: 'Compare field to static value',
          example: '{{ $json.status }}'
        },
        {
          pattern: 'Compare to another field',
          description: 'Compare two fields from data',
          example: '{{ $json.updatedAt > $json.createdAt }}'
        },
        {
          pattern: 'Check if field exists',
          description: 'Test for field presence',
          example: '{{ $json.email !== undefined }}'
        }
      ]
    },
    
    // Communication Tasks
    'send_slack_message': {
      task: 'send_slack_message',
      description: 'Send a message to Slack channel',
      nodeType: 'nodes-base.slack',
      configuration: {
        resource: 'message',
        operation: 'post',
        channel: '',
        text: '',
        // Messaging can continue on error
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 2,
        waitBetweenTries: 2000
      },
      userMustProvide: [
        {
          property: 'channel',
          description: 'The Slack channel',
          example: '#general'
        },
        {
          property: 'text',
          description: 'The message text',
          example: 'New order received: {{ $json.orderId }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'attachments',
          description: 'Add rich message attachments'
        },
        {
          property: 'blocks',
          description: 'Use Block Kit for advanced formatting'
        }
      ],
      expressionExamples: [
        {
          pattern: 'Dynamic message with data',
          description: 'Build message with workflow data',
          example: 'Order #{{ $json.orderId }} from {{ $json.customer }} - Total: ${{ $json.total }}'
        },
        {
          pattern: 'Conditional message content',
          description: 'Change message based on condition',
          example: '{{ $json.status === "success" ? "✅ Success" : "❌ Failed" }}'
        },
        {
          pattern: 'Format date in message',
          description: 'Display formatted date',
          example: 'Report for {{ DateTime.fromISO($json.date).toFormat("yyyy-MM-dd") }}'
        },
        {
          pattern: 'List items in message',
          description: 'Display array items in message',
          example: 'Items: {{ $json.items.map(i => i.name).join(", ") }}'
        }
      ]
    },
    
    'send_email': {
      task: 'send_email',
      description: 'Send an email notification',
      nodeType: 'nodes-base.emailSend',
      configuration: {
        fromEmail: '',
        toEmail: '',
        subject: '',
        text: '',
        // Email sending should retry on transient failures
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 3,
        waitBetweenTries: 3000,
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'fromEmail',
          description: 'Sender email address',
          example: 'notifications@company.com'
        },
        {
          property: 'toEmail',
          description: 'Recipient email address',
          example: '{{ $json.customerEmail }}'
        },
        {
          property: 'subject',
          description: 'Email subject',
          example: 'Order Confirmation #{{ $json.orderId }}'
        },
        {
          property: 'text',
          description: 'Email body (plain text)',
          example: 'Thank you for your order!'
        }
      ],
      optionalEnhancements: [
        {
          property: 'html',
          description: 'Use HTML for rich formatting'
        },
        {
          property: 'attachments',
          description: 'Attach files to the email'
        }
      ],
      expressionExamples: [
        {
          pattern: 'Dynamic recipient',
          description: 'Send to email from workflow data',
          example: '{{ $json.email }}'
        },
        {
          pattern: 'Dynamic subject line',
          description: 'Build subject with variables',
          example: 'Order #{{ $json.orderId }} - {{ $json.status }}'
        },
        {
          pattern: 'Personalized greeting',
          description: 'Include customer name in body',
          example: 'Hello {{ $json.firstName }},\\n\\nThank you for your order!'
        },
        {
          pattern: 'Email with data summary',
          description: 'Include multiple data points',
          example: 'Order: {{ $json.orderId }}\\nTotal: ${{ $json.total }}\\nDate: {{ DateTime.now().toFormat("yyyy-MM-dd") }}'
        }
      ]
    },
    
    // AI Tool Usage Tasks
    'use_google_sheets_as_tool': {
      task: 'use_google_sheets_as_tool',
      description: 'Use Google Sheets as an AI tool for reading/writing data',
      nodeType: 'nodes-base.googleSheets',
      configuration: {
        operation: 'append',
        sheetId: '={{ $fromAI("sheetId", "The Google Sheets ID") }}',
        range: '={{ $fromAI("range", "The range to append to, e.g. A:Z") }}',
        dataMode: 'autoMap'
      },
      userMustProvide: [
        {
          property: 'Google Sheets credentials',
          description: 'Configure Google Sheets API credentials in n8n'
        },
        {
          property: 'Tool name in AI Agent',
          description: 'Give it a descriptive name like "Log Results to Sheet"'
        },
        {
          property: 'Tool description',
          description: 'Describe when and how the AI should use this tool'
        }
      ],
      notes: [
        'Connect this node to the ai_tool port of an AI Agent node',
        'The AI can dynamically determine sheetId and range using $fromAI',
        'Works great for logging AI analysis results or reading data for processing'
      ]
    },
    
    'use_slack_as_tool': {
      task: 'use_slack_as_tool',
      description: 'Use Slack as an AI tool for sending notifications',
      nodeType: 'nodes-base.slack',
      configuration: {
        resource: 'message',
        operation: 'post',
        channel: '={{ $fromAI("channel", "The Slack channel, e.g. #general") }}',
        text: '={{ $fromAI("message", "The message to send") }}',
        attachments: []
      },
      userMustProvide: [
        {
          property: 'Slack credentials',
          description: 'Configure Slack OAuth2 credentials in n8n'
        },
        {
          property: 'Tool configuration in AI Agent',
          description: 'Name it something like "Send Slack Notification"'
        }
      ],
      notes: [
        'Perfect for AI agents that need to notify teams',
        'The AI determines channel and message content dynamically',
        'Can be enhanced with blocks for rich formatting'
      ]
    },
    
    'multi_tool_ai_agent': {
      task: 'multi_tool_ai_agent',
      description: 'AI agent with multiple tools for complex automation',
      nodeType: 'nodes-langchain.agent',
      configuration: {
        text: '={{ $json.query }}',
        outputType: 'output',
        systemMessage: 'You are an intelligent assistant with access to multiple tools. Use them wisely to complete tasks.'
      },
      userMustProvide: [
        {
          property: 'AI model credentials',
          description: 'OpenAI, Anthropic, or other LLM credentials'
        },
        {
          property: 'Multiple tool nodes',
          description: 'Connect various nodes to the ai_tool port'
        },
        {
          property: 'Tool descriptions',
          description: 'Clear descriptions for each connected tool'
        }
      ],
      optionalEnhancements: [
        {
          property: 'Memory',
          description: 'Add memory nodes for conversation context'
        },
        {
          property: 'Custom tools',
          description: 'Create Code nodes as custom tools'
        }
      ],
      notes: [
        'Connect multiple nodes: HTTP Request, Slack, Google Sheets, etc.',
        'Each tool should have a clear, specific purpose',
        'Test each tool individually before combining',
        'Set N8N_COMMUNITY_PACKAGES_ALLOW_TOOL_USAGE=true for community nodes'
      ]
    },
    
    // Error Handling Templates
    'api_call_with_retry': {
      task: 'api_call_with_retry',
      description: 'Resilient API call with automatic retry on failure',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'GET',
        url: '',
        // Retry configuration for transient failures
        retryOnFail: true,
        maxTries: 5,
        waitBetweenTries: 2000,
        // Always capture response for debugging
        alwaysOutputData: true,
        // Add request tracking
        sendHeaders: true,
        headerParameters: {
          parameters: [
            {
              name: 'X-Request-ID',
              value: '={{ $workflow.id }}-{{ $itemIndex }}'
            }
          ]
        }
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'The API endpoint to call',
          example: 'https://api.example.com/resource/{{ $json.id }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'authentication',
          description: 'Add API authentication'
        },
        {
          property: 'onError',
          description: 'Change to "stopWorkflow" for critical API calls',
          when: 'This is a critical API call that must succeed'
        }
      ],
      notes: [
        'Retries help with rate limits and transient network issues',
        'waitBetweenTries prevents hammering the API',
        'alwaysOutputData captures error responses for debugging',
        'Consider exponential backoff for production use'
      ]
    },
    
    'fault_tolerant_processing': {
      task: 'fault_tolerant_processing',
      description: 'Data processing that continues despite individual item failures',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        jsCode: `// Process items with error handling
const results = [];

for (const item of items) {
  try {
    // Your processing logic here
    const processed = {
      ...item.json,
      processed: true,
      timestamp: new Date().toISOString()
    };
    
    results.push({ json: processed });
  } catch (error) {
    // Log error but continue processing
    console.error('Processing failed for item:', item.json.id, error);
    
    // Add error item to results
    results.push({
      json: {
        ...item.json,
        error: error.message,
        processed: false
      }
    });
  }
}

return results;`,
        // Continue workflow even if code fails entirely
        onError: 'continueRegularOutput',
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'Processing logic',
          description: 'Replace the comment with your data transformation logic'
        }
      ],
      optionalEnhancements: [
        {
          property: 'Error notification',
          description: 'Add IF node after to handle error items separately'
        }
      ],
      notes: [
        'Individual item failures won\'t stop processing of other items',
        'Error items are marked and can be handled separately',
        'continueOnFail ensures workflow continues even on total failure'
      ]
    },
    
    'webhook_with_error_handling': {
      task: 'webhook_with_error_handling',
      description: 'Webhook that gracefully handles processing errors',
      nodeType: 'nodes-base.webhook',
      configuration: {
        httpMethod: 'POST',
        path: 'resilient-webhook',
        responseMode: 'responseNode',
        responseData: 'firstEntryJson',
        // Always continue to ensure response is sent
        onError: 'continueRegularOutput',
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'path',
          description: 'Unique webhook path',
          example: 'order-processor'
        },
        {
          property: 'Respond to Webhook node',
          description: 'Add node to send appropriate success/error responses'
        }
      ],
      optionalEnhancements: [
        {
          property: 'Validation',
          description: 'Add IF node to validate webhook payload'
        },
        {
          property: 'Error logging',
          description: 'Add error handler node for failed requests'
        }
      ],
      notes: [
        'onError: continueRegularOutput ensures webhook always sends a response',
        'Use Respond to Webhook node to send appropriate status codes',
        'Log errors but don\'t expose internal errors to webhook callers',
        'Consider rate limiting for public webhooks'
      ]
    },
    
    // Modern Error Handling Patterns
    'modern_error_handling_patterns': {
      task: 'modern_error_handling_patterns',
      description: 'Examples of modern error handling using onError property',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'GET',
        url: '',
        // Modern error handling approach
        onError: 'continueRegularOutput', // Options: continueRegularOutput, continueErrorOutput, stopWorkflow
        retryOnFail: true,
        maxTries: 3,
        waitBetweenTries: 2000,
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'The API endpoint'
        },
        {
          property: 'onError',
          description: 'Choose error handling strategy',
          example: 'continueRegularOutput'
        }
      ],
      notes: [
        'onError replaces the deprecated continueOnFail property',
        'continueRegularOutput: Continue with normal output on error',
        'continueErrorOutput: Route errors to error output for special handling', 
        'stopWorkflow: Stop the entire workflow on error',
        'Combine with retryOnFail for resilient workflows'
      ]
    },
    
    'database_transaction_safety': {
      task: 'database_transaction_safety',
      description: 'Database operations with proper error handling',
      nodeType: 'nodes-base.postgres',
      configuration: {
        operation: 'executeQuery',
        query: 'BEGIN; INSERT INTO orders ...; COMMIT;',
        // For transactions, don\'t retry automatically
        onError: 'continueErrorOutput',
        retryOnFail: false,
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'query',
          description: 'Your SQL query or transaction'
        }
      ],
      notes: [
        'Transactions should not be retried automatically',
        'Use continueErrorOutput to handle errors separately',
        'Consider implementing compensating transactions',
        'Always log transaction failures for audit'
      ]
    },
    
    'ai_rate_limit_handling': {
      task: 'ai_rate_limit_handling',
      description: 'AI API calls with rate limit handling',
      nodeType: 'nodes-base.openAi',
      configuration: {
        resource: 'chat',
        operation: 'message',
        modelId: 'gpt-4',
        messages: {
          values: [
            {
              role: 'user',
              content: ''
            }
          ]
        },
        // Handle rate limits with exponential backoff
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 5,
        waitBetweenTries: 5000,
        alwaysOutputData: true
      },
      userMustProvide: [
        {
          property: 'messages.values[0].content',
          description: 'The prompt for the AI'
        }
      ],
      notes: [
        'AI APIs often have rate limits',
        'Longer wait times help avoid hitting limits',
        'Consider implementing exponential backoff in Code node',
        'Monitor usage to stay within quotas'
      ]
    },
    
    // Code Node Tasks
    'custom_ai_tool': {
      task: 'custom_ai_tool',
      description: 'Create a custom tool for AI agents using Code node',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        mode: 'runOnceForEachItem',
        jsCode: `// Custom AI Tool - Example: Text Analysis
// This code will be called by AI agents with $json containing the input

// Access the input from the AI agent
const text = $json.text || '';
const operation = $json.operation || 'analyze';

// Perform the requested operation
let result = {};

switch (operation) {
  case 'wordCount':
    result = {
      wordCount: text.split(/\\s+/).filter(word => word.length > 0).length,
      characterCount: text.length,
      lineCount: text.split('\\n').length
    };
    break;
    
  case 'extract':
    // Extract specific patterns (emails, URLs, etc.)
    result = {
      emails: text.match(/[\\w.-]+@[\\w.-]+\\.\\w+/g) || [],
      urls: text.match(/https?:\\/\\/[^\\s]+/g) || [],
      numbers: text.match(/\\b\\d+\\b/g) || []
    };
    break;
    
  default:
    result = {
      error: 'Unknown operation',
      availableOperations: ['wordCount', 'extract']
    };
}

return [{
  json: {
    ...result,
    originalText: text,
    operation: operation,
    processedAt: DateTime.now().toISO()
  }
}];`,
        onError: 'continueRegularOutput'
      },
      userMustProvide: [],
      notes: [
        'Connect this to AI Agent node\'s tool input',
        'AI will pass data in $json',
        'Use "Run Once for Each Item" mode for AI tools',
        'Return structured data the AI can understand'
      ]
    },
    
    'aggregate_data': {
      task: 'aggregate_data',
      description: 'Aggregate data from multiple items into summary statistics',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        jsCode: `// Aggregate data from all items
const stats = {
  count: 0,
  sum: 0,
  min: Infinity,
  max: -Infinity,
  values: [],
  categories: {},
  errors: []
};

// Process each item
for (const item of items) {
  try {
    const value = item.json.value || item.json.amount || 0;
    const category = item.json.category || 'uncategorized';
    
    stats.count++;
    stats.sum += value;
    stats.min = Math.min(stats.min, value);
    stats.max = Math.max(stats.max, value);
    stats.values.push(value);
    
    // Count by category
    stats.categories[category] = (stats.categories[category] || 0) + 1;
    
  } catch (error) {
    stats.errors.push({
      item: item.json,
      error: error.message
    });
  }
}

// Calculate additional statistics
const average = stats.count > 0 ? stats.sum / stats.count : 0;
const sorted = [...stats.values].sort((a, b) => a - b);
const median = sorted.length > 0 
  ? sorted[Math.floor(sorted.length / 2)] 
  : 0;

return [{
  json: {
    totalItems: stats.count,
    sum: stats.sum,
    average: average,
    median: median,
    min: stats.min === Infinity ? 0 : stats.min,
    max: stats.max === -Infinity ? 0 : stats.max,
    categoryCounts: stats.categories,
    errorCount: stats.errors.length,
    errors: stats.errors,
    processedAt: DateTime.now().toISO()
  }
}];`,
        onError: 'continueRegularOutput'
      },
      userMustProvide: [],
      notes: [
        'Assumes items have "value" or "amount" field',
        'Groups by "category" field if present',
        'Returns single item with all statistics',
        'Handles errors gracefully'
      ]
    },
    
    'batch_process_with_api': {
      task: 'batch_process_with_api',
      description: 'Process items in batches with API calls',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        jsCode: `// Batch process items with API calls
const BATCH_SIZE = 10;
const API_URL = 'https://api.example.com/batch-process'; // USER MUST UPDATE
const results = [];

// Process items in batches
for (let i = 0; i < items.length; i += BATCH_SIZE) {
  const batch = items.slice(i, i + BATCH_SIZE);
  
  try {
    // Prepare batch data
    const batchData = batch.map(item => ({
      id: item.json.id,
      data: item.json
    }));
    
    // Make API request for batch
    const response = await $helpers.httpRequest({
      method: 'POST',
      url: API_URL,
      body: {
        items: batchData
      },
      headers: {
        'Content-Type': 'application/json'
      }
    });
    
    // Add results
    if (response.results && Array.isArray(response.results)) {
      response.results.forEach((result, index) => {
        results.push({
          json: {
            ...batch[index].json,
            ...result,
            batchNumber: Math.floor(i / BATCH_SIZE) + 1,
            processedAt: DateTime.now().toISO()
          }
        });
      });
    }
    
    // Add delay between batches to avoid rate limits
    if (i + BATCH_SIZE < items.length) {
      await new Promise(resolve => setTimeout(resolve, 1000));
    }
    
  } catch (error) {
    // Add failed batch items with error
    batch.forEach(item => {
      results.push({
        json: {
          ...item.json,
          error: error.message,
          status: 'failed',
          batchNumber: Math.floor(i / BATCH_SIZE) + 1
        }
      });
    });
  }
}

return results;`,
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 2
      },
      userMustProvide: [
        {
          property: 'jsCode',
          description: 'Update API_URL in the code',
          example: 'https://your-api.com/batch'
        }
      ],
      notes: [
        'Processes items in batches of 10',
        'Includes delay between batches',
        'Handles batch failures gracefully',
        'Update API_URL and adjust BATCH_SIZE as needed'
      ]
    },
    
    'error_safe_transform': {
      task: 'error_safe_transform',
      description: 'Transform data with comprehensive error handling',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        jsCode: `// Safe data transformation with validation
const results = [];
const errors = [];

for (const item of items) {
  try {
    // Validate required fields
    const required = ['id', 'name']; // USER SHOULD UPDATE
    const missing = required.filter(field => !item.json[field]);
    
    if (missing.length > 0) {
      throw new Error(\`Missing required fields: \${missing.join(', ')}\`);
    }
    
    // Transform data with type checking
    const transformed = {
      // Ensure ID is string
      id: String(item.json.id),
      
      // Clean and validate name
      name: String(item.json.name).trim(),
      
      // Parse numbers safely
      amount: parseFloat(item.json.amount) || 0,
      
      // Parse dates safely
      date: item.json.date 
        ? DateTime.fromISO(item.json.date).isValid 
          ? DateTime.fromISO(item.json.date).toISO()
          : null
        : null,
      
      // Boolean conversion
      isActive: Boolean(item.json.active || item.json.isActive),
      
      // Array handling
      tags: Array.isArray(item.json.tags) 
        ? item.json.tags.filter(tag => typeof tag === 'string')
        : [],
      
      // Nested object handling
      metadata: typeof item.json.metadata === 'object' 
        ? item.json.metadata 
        : {},
      
      // Add processing info
      processedAt: DateTime.now().toISO(),
      originalIndex: items.indexOf(item)
    };
    
    results.push({
      json: transformed
    });
    
  } catch (error) {
    errors.push({
      json: {
        error: error.message,
        originalData: item.json,
        index: items.indexOf(item),
        status: 'failed'
      }
    });
  }
}

// Add summary at the end
results.push({
  json: {
    _summary: {
      totalProcessed: results.length - errors.length,
      totalErrors: errors.length,
      successRate: ((results.length - errors.length) / items.length * 100).toFixed(2) + '%',
      timestamp: DateTime.now().toISO()
    }
  }
});

// Include errors at the end
return [...results, ...errors];`,
        onError: 'continueRegularOutput'
      },
      userMustProvide: [
        {
          property: 'jsCode',
          description: 'Update required fields array',
          example: "const required = ['id', 'email', 'name'];"
        }
      ],
      notes: [
        'Validates all data types',
        'Handles missing/invalid data gracefully',
        'Returns both successful and failed items',
        'Includes processing summary'
      ]
    },
    
    'async_data_processing': {
      task: 'async_data_processing',
      description: 'Process data with async operations and proper error handling',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'javaScript',
        jsCode: `// Async processing with concurrent limits
const CONCURRENT_LIMIT = 5;
const results = [];

// Process items with concurrency control
async function processItem(item, index) {
  try {
    // Simulate async operation (replace with actual logic)
    // Example: API call, database query, file operation
    await new Promise(resolve => setTimeout(resolve, 100));
    
    // Actual processing logic here
    const processed = {
      ...item.json,
      processed: true,
      index: index,
      timestamp: DateTime.now().toISO()
    };
    
    // Example async operation - external API call
    if (item.json.needsEnrichment) {
      const enrichment = await $helpers.httpRequest({
        method: 'GET',
        url: \`https://api.example.com/enrich/\${item.json.id}\`
      });
      processed.enrichment = enrichment;
    }
    
    return { json: processed };
    
  } catch (error) {
    return {
      json: {
        ...item.json,
        error: error.message,
        status: 'failed',
        index: index
      }
    };
  }
}

// Process in batches with concurrency limit
for (let i = 0; i < items.length; i += CONCURRENT_LIMIT) {
  const batch = items.slice(i, i + CONCURRENT_LIMIT);
  const batchPromises = batch.map((item, batchIndex) => 
    processItem(item, i + batchIndex)
  );
  
  const batchResults = await Promise.all(batchPromises);
  results.push(...batchResults);
}

return results;`,
        onError: 'continueRegularOutput',
        retryOnFail: true,
        maxTries: 2
      },
      userMustProvide: [],
      notes: [
        'Processes 5 items concurrently',
        'Prevents overwhelming external services',
        'Each item processed independently',
        'Errors don\'t affect other items'
      ]
    },
    
    'python_data_analysis': {
      task: 'python_data_analysis',
      description: 'Analyze data using Python with statistics',
      nodeType: 'nodes-base.code',
      configuration: {
        language: 'python',
        pythonCode: `# Python data analysis - use underscore prefix for built-in variables
import json
from datetime import datetime
import statistics

# Collect data for analysis
values = []
categories = {}
dates = []

# Use _input.all() to get items in Python
for item in _input.all():
    # Convert JsProxy to Python dict for safe access
    item_data = item.json.to_py()
    
    # Extract numeric values
    if 'value' in item_data or 'amount' in item_data:
        value = item_data.get('value', item_data.get('amount', 0))
        if isinstance(value, (int, float)):
            values.append(value)
    
    # Count categories
    category = item_data.get('category', 'uncategorized')
    categories[category] = categories.get(category, 0) + 1
    
    # Collect dates
    if 'date' in item_data:
        dates.append(item_data['date'])

# Calculate statistics
result = {
    'itemCount': len(_input.all()),
    'values': {
        'count': len(values),
        'sum': sum(values) if values else 0,
        'mean': statistics.mean(values) if values else 0,
        'median': statistics.median(values) if values else 0,
        'min': min(values) if values else 0,
        'max': max(values) if values else 0,
        'stdev': statistics.stdev(values) if len(values) > 1 else 0
    },
    'categories': categories,
    'dateRange': {
        'earliest': min(dates) if dates else None,
        'latest': max(dates) if dates else None,
        'count': len(dates)
    },
    'analysis': {
        'hasNumericData': len(values) > 0,
        'hasCategoricalData': len(categories) > 0,
        'hasTemporalData': len(dates) > 0,
        'dataQuality': 'good' if len(values) > len(items) * 0.8 else 'partial'
    },
    'processedAt': datetime.now().isoformat()
}

# Return single summary item
return [{'json': result}]`,
        onError: 'continueRegularOutput'
      },
      userMustProvide: [],
      notes: [
        'Uses Python statistics module',
        'Analyzes numeric, categorical, and date data',
        'Returns comprehensive summary',
        'Handles missing data gracefully'
      ]
    },

    // ============================================================================
    // SET NODE TEMPLATES - Data Field Manipulation
    // ============================================================================

    'add_fields_to_data': {
      task: 'add_fields_to_data',
      description: 'Add new fields to items while keeping existing data',
      nodeType: 'nodes-base.set',
      configuration: {
        mode: 'manual',
        duplicateItem: false,
        assignments: {
          assignments: []
        }
      },
      userMustProvide: [
        {
          property: 'assignments.assignments',
          description: 'List of fields to add',
          example: [
            { name: 'timestamp', type: 'string', value: '={{ $now.toISO() }}' },
            { name: 'processed', type: 'boolean', value: true }
          ]
        }
      ],
      expressionExamples: [
        {
          pattern: 'Add current timestamp',
          description: 'Add ISO timestamp to each item',
          example: '{{ $now.toISO() }}'
        },
        {
          pattern: 'Combine fields',
          description: 'Create full name from first and last',
          example: '{{ $json.firstName + " " + $json.lastName }}'
        },
        {
          pattern: 'Calculate field',
          description: 'Add calculated field based on other fields',
          example: '={{ $json.quantity * $json.price }}'
        }
      ]
    },

    'remove_fields_from_data': {
      task: 'remove_fields_from_data',
      description: 'Remove specific fields from data items',
      nodeType: 'nodes-base.set',
      configuration: {
        mode: 'manual',
        options: {
          includeOtherFields: false
        }
      },
      userMustProvide: [
        {
          property: 'assignments.assignments',
          description: 'List fields you want to KEEP (others will be removed)',
          example: [
            { name: 'id', type: 'string', value: '={{ $json.id }}' },
            { name: 'name', type: 'string', value: '={{ $json.name }}' }
          ]
        }
      ],
      notes: [
        'Set mode includes only specified fields',
        'All other fields are automatically removed'
      ]
    },

    'rename_fields': {
      task: 'rename_fields',
      description: 'Rename fields in data items',
      nodeType: 'nodes-base.set',
      configuration: {
        mode: 'manual',
        assignments: {
          assignments: []
        }
      },
      userMustProvide: [
        {
          property: 'assignments.assignments',
          description: 'Map old field names to new names',
          example: [
            { name: 'userId', type: 'string', value: '={{ $json.user_id }}' },
            { name: 'fullName', type: 'string', value: '={{ $json.full_name }}' }
          ]
        }
      ]
    },

    // ============================================================================
    // IF NODE TEMPLATES - Conditional Logic
    // ============================================================================

    'simple_if_condition': {
      task: 'simple_if_condition',
      description: 'Route data based on a single condition',
      nodeType: 'nodes-base.if',
      configuration: {
        conditions: {
          conditions: [
            {
              leftValue: '',
              rightValue: '',
              operator: {
                type: 'string',
                operation: 'equals'
              }
            }
          ]
        }
      },
      userMustProvide: [
        {
          property: 'conditions.conditions[0].leftValue',
          description: 'The value to check',
          example: '={{ $json.status }}'
        },
        {
          property: 'conditions.conditions[0].rightValue',
          description: 'The value to compare against',
          example: 'active'
        }
      ],
      expressionExamples: [
        {
          pattern: 'Check field value',
          description: 'Compare field to static value',
          example: '={{ $json.status === "active" }}'
        },
        {
          pattern: 'Check field exists',
          description: 'Check if field is not empty',
          example: '={{ $json.email !== undefined && $json.email !== "" }}'
        },
        {
          pattern: 'Numeric comparison',
          description: 'Check if number is greater than threshold',
          example: '={{ $json.age >= 18 }}'
        }
      ]
    },

    'multiple_and_conditions': {
      task: 'multiple_and_conditions',
      description: 'Check if ALL conditions are true',
      nodeType: 'nodes-base.if',
      configuration: {
        conditions: {
          options: {
            combineOperation: 'all'
          },
          conditions: []
        }
      },
      userMustProvide: [
        {
          property: 'conditions.conditions',
          description: 'Array of conditions that must ALL be true',
          example: [
            { leftValue: '={{ $json.age }}', rightValue: 18, operator: { type: 'number', operation: 'largerEqual' } },
            { leftValue: '={{ $json.verified }}', rightValue: true, operator: { type: 'boolean', operation: 'equals' } }
          ]
        }
      ],
      notes: [
        'All conditions must be true for item to pass',
        'Use "all" for AND logic'
      ]
    },

    'multiple_or_conditions': {
      task: 'multiple_or_conditions',
      description: 'Check if ANY condition is true',
      nodeType: 'nodes-base.if',
      configuration: {
        conditions: {
          options: {
            combineOperation: 'any'
          },
          conditions: []
        }
      },
      userMustProvide: [
        {
          property: 'conditions.conditions',
          description: 'Array of conditions where ANY can be true',
          example: [
            { leftValue: '={{ $json.priority }}', rightValue: 'urgent', operator: { type: 'string', operation: 'equals' } },
            { leftValue: '={{ $json.priority }}', rightValue: 'high', operator: { type: 'string', operation: 'equals' } }
          ]
        }
      ],
      notes: [
        'Only one condition needs to be true',
        'Use "any" for OR logic'
      ]
    },

    // ============================================================================
    // SWITCH NODE TEMPLATES - Multi-way Routing
    // ============================================================================

    'route_by_field_value': {
      task: 'route_by_field_value',
      description: 'Route items to different paths based on field value',
      nodeType: 'nodes-base.switch',
      configuration: {
        dataPropertyName: '',
        rules: {
          rules: []
        }
      },
      userMustProvide: [
        {
          property: 'dataPropertyName',
          description: 'The field name to switch on',
          example: 'status'
        },
        {
          property: 'rules.rules',
          description: 'Array of routing rules',
          example: [
            {
              conditions: { conditions: [{ leftValue: '={{ $json.status }}', rightValue: 'pending', operator: { type: 'string', operation: 'equals' } }] },
              outputKey: 'pending'
            },
            {
              conditions: { conditions: [{ leftValue: '={{ $json.status }}', rightValue: 'approved', operator: { type: 'string', operation: 'equals' } }] },
              outputKey: 'approved'
            }
          ]
        }
      ],
      notes: [
        'Each rule routes to a different output',
        'Use fallbackOutput for unmatched items'
      ]
    },

    // ============================================================================
    // MERGE NODE TEMPLATES - Combining Data
    // ============================================================================

    'combine_all_inputs': {
      task: 'combine_all_inputs',
      description: 'Combine data from multiple branches into one stream',
      nodeType: 'nodes-base.merge',
      configuration: {
        mode: 'append',
        mergeByFields: {
          values: []
        }
      },
      userMustProvide: [],
      notes: [
        'Append mode combines all items from all inputs',
        'Order is preserved from each input',
        'Use when you want all data together'
      ]
    },

    'wait_for_all_inputs': {
      task: 'wait_for_all_inputs',
      description: 'Wait for data from all branches before proceeding',
      nodeType: 'nodes-base.merge',
      configuration: {
        mode: 'multiplex'
      },
      userMustProvide: [],
      notes: [
        'Multiplex waits for all inputs to complete',
        'Useful for parallel processing branches',
        'Synchronizes execution flow'
      ]
    },

    'join_by_key': {
      task: 'join_by_key',
      description: 'Join data from two inputs by matching field values',
      nodeType: 'nodes-base.merge',
      configuration: {
        mode: 'combine',
        combineBy: 'combineByFields',
        mergeByFields: {
          values: []
        }
      },
      userMustProvide: [
        {
          property: 'mergeByFields.values',
          description: 'Fields to match on',
          example: [
            { input1: 'userId', input2: 'id' }
          ]
        }
      ],
      notes: [
        'Like SQL JOIN operation',
        'Matches records by specified fields',
        'Combines data from matching records'
      ]
    },

    // ============================================================================
    // FILTER / SORT / LIMIT TEMPLATES
    // ============================================================================

    'filter_items': {
      task: 'filter_items',
      description: 'Keep only items that match conditions',
      nodeType: 'nodes-base.filter',
      configuration: {
        conditions: {
          conditions: []
        }
      },
      userMustProvide: [
        {
          property: 'conditions.conditions',
          description: 'Conditions that items must match',
          example: [
            { leftValue: '={{ $json.active }}', rightValue: true, operator: { type: 'boolean', operation: 'equals' } }
          ]
        }
      ],
      notes: [
        'Items that don\'t match are removed',
        'Use for data filtering/cleaning'
      ]
    },

    'sort_items': {
      task: 'sort_items',
      description: 'Sort items by field value',
      nodeType: 'nodes-base.sort',
      configuration: {
        sortFieldsUi: {
          sortField: []
        }
      },
      userMustProvide: [
        {
          property: 'sortFieldsUi.sortField',
          description: 'Fields to sort by',
          example: [
            { fieldName: 'createdAt', order: 'descending' }
          ]
        }
      ],
      expressionExamples: [
        {
          pattern: 'Sort by date',
          description: 'Sort items by date field, newest first',
          example: 'fieldName: "createdAt", order: "descending"'
        },
        {
          pattern: 'Multi-level sort',
          description: 'Sort by priority, then by date',
          example: '[{ fieldName: "priority" }, { fieldName: "createdAt" }]'
        }
      ]
    },

    'split_in_batches': {
      task: 'split_in_batches',
      description: 'Process large datasets in smaller batches',
      nodeType: 'nodes-base.splitInBatches',
      configuration: {
        batchSize: 100,
        options: {}
      },
      userMustProvide: [
        {
          property: 'batchSize',
          description: 'Number of items per batch',
          example: 100
        }
      ],
      notes: [
        'Essential for rate-limited APIs',
        'Remember to connect output back to node for looping',
        'Add Wait node between batches if needed'
      ]
    },

    // ============================================================================
    // COMMUNICATION TEMPLATES
    // ============================================================================

    'send_discord_message': {
      task: 'send_discord_message',
      description: 'Send a message to Discord channel',
      nodeType: 'nodes-base.discord',
      configuration: {
        resource: 'message',
        operation: 'send',
        channelId: '',
        content: ''
      },
      userMustProvide: [
        {
          property: 'channelId',
          description: 'Discord channel ID',
          example: '1234567890'
        },
        {
          property: 'content',
          description: 'Message text',
          example: '={{ $json.message }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'embeds',
          description: 'Add rich embeds with formatting'
        }
      ]
    },

    'send_teams_message': {
      task: 'send_teams_message',
      description: 'Send message to Microsoft Teams',
      nodeType: 'nodes-base.microsoftTeams',
      configuration: {
        resource: 'message',
        operation: 'create',
        teamId: '',
        channelId: '',
        messageType: 'text',
        message: ''
      },
      userMustProvide: [
        {
          property: 'teamId',
          description: 'Teams team ID',
          example: 'team-uuid'
        },
        {
          property: 'channelId',
          description: 'Channel ID',
          example: 'channel-uuid'
        },
        {
          property: 'message',
          description: 'Message content',
          example: '={{ $json.notification }}'
        }
      ]
    },

    'send_sms_twilio': {
      task: 'send_sms_twilio',
      description: 'Send SMS message via Twilio',
      nodeType: 'nodes-base.twilio',
      configuration: {
        resource: 'sms',
        operation: 'send',
        from: '',
        to: '',
        message: ''
      },
      userMustProvide: [
        {
          property: 'from',
          description: 'Twilio phone number',
          example: '+1234567890'
        },
        {
          property: 'to',
          description: 'Recipient phone number',
          example: '={{ $json.phoneNumber }}'
        },
        {
          property: 'message',
          description: 'SMS text',
          example: '={{ $json.smsBody }}'
        }
      ]
    },

    'send_email_sendgrid': {
      task: 'send_email_sendgrid',
      description: 'Send email via SendGrid',
      nodeType: 'nodes-base.sendGrid',
      configuration: {
        resource: 'mail',
        operation: 'send',
        from: '',
        to: '',
        subject: '',
        text: ''
      },
      userMustProvide: [
        {
          property: 'from',
          description: 'From email address',
          example: 'noreply@company.com'
        },
        {
          property: 'to',
          description: 'Recipient email',
          example: '={{ $json.email }}'
        },
        {
          property: 'subject',
          description: 'Email subject',
          example: '={{ $json.subject }}'
        },
        {
          property: 'text',
          description: 'Email body',
          example: '={{ $json.body }}'
        }
      ]
    },

    // ============================================================================
    // STORAGE TEMPLATES
    // ============================================================================

    'upload_to_google_drive': {
      task: 'upload_to_google_drive',
      description: 'Upload file to Google Drive',
      nodeType: 'nodes-base.googleDrive',
      configuration: {
        operation: 'upload',
        name: '',
        binaryPropertyName: 'data'
      },
      userMustProvide: [
        {
          property: 'name',
          description: 'File name in Google Drive',
          example: '={{ $json.fileName }}'
        },
        {
          property: 'binaryPropertyName',
          description: 'Binary data property name',
          example: 'data'
        }
      ],
      optionalEnhancements: [
        {
          property: 'folderId',
          description: 'Upload to specific folder'
        }
      ]
    },

    'download_from_google_drive': {
      task: 'download_from_google_drive',
      description: 'Download file from Google Drive',
      nodeType: 'nodes-base.googleDrive',
      configuration: {
        operation: 'download',
        fileId: ''
      },
      userMustProvide: [
        {
          property: 'fileId',
          description: 'Google Drive file ID',
          example: '={{ $json.fileId }}'
        }
      ],
      notes: [
        'Returns binary data',
        'Use Move Binary Data node if needed'
      ]
    },

    'create_airtable_record': {
      task: 'create_airtable_record',
      description: 'Create new record in Airtable',
      nodeType: 'nodes-base.airtable',
      configuration: {
        operation: 'create',
        application: '',
        table: '',
        options: {}
      },
      userMustProvide: [
        {
          property: 'application',
          description: 'Airtable base ID',
          example: 'appXXXXXXXXXXXXXX'
        },
        {
          property: 'table',
          description: 'Table name',
          example: 'Customers'
        },
        {
          property: 'fields',
          description: 'Fields to set',
          example: '={ "Name": $json.name, "Email": $json.email }'
        }
      ]
    },

    'query_mysql': {
      task: 'query_mysql',
      description: 'Execute MySQL query',
      nodeType: 'nodes-base.mySql',
      configuration: {
        operation: 'executeQuery',
        query: ''
      },
      userMustProvide: [
        {
          property: 'query',
          description: 'SQL query to execute',
          example: 'SELECT * FROM users WHERE status = \'active\''
        }
      ],
      notes: [
        'Use parameterized queries to prevent SQL injection',
        'Returns array of result rows'
      ],
      expressionExamples: [
        {
          pattern: 'Safe parameterized query',
          description: 'Use parameters instead of string concatenation',
          example: 'SELECT * FROM users WHERE id = ?'
        }
      ]
    },

    'insert_mongodb_document': {
      task: 'insert_mongodb_document',
      description: 'Insert document into MongoDB',
      nodeType: 'nodes-base.mongoDb',
      configuration: {
        operation: 'insert',
        collection: '',
        fields: ''
      },
      userMustProvide: [
        {
          property: 'collection',
          description: 'MongoDB collection name',
          example: 'users'
        },
        {
          property: 'fields',
          description: 'Document data as JSON',
          example: '={{ JSON.stringify($json) }}'
        }
      ]
    },

    'set_redis_key': {
      task: 'set_redis_key',
      description: 'Set key-value pair in Redis',
      nodeType: 'nodes-base.redis',
      configuration: {
        operation: 'set',
        key: '',
        value: ''
      },
      userMustProvide: [
        {
          property: 'key',
          description: 'Redis key',
          example: 'user:{{ $json.userId }}'
        },
        {
          property: 'value',
          description: 'Value to store',
          example: '={{ JSON.stringify($json) }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'expire',
          description: 'Set TTL in seconds'
        }
      ]
    },

    'get_redis_key': {
      task: 'get_redis_key',
      description: 'Get value from Redis by key',
      nodeType: 'nodes-base.redis',
      configuration: {
        operation: 'get',
        key: ''
      },
      userMustProvide: [
        {
          property: 'key',
          description: 'Redis key to retrieve',
          example: 'user:{{ $json.userId }}'
        }
      ]
    },

    'upload_to_s3': {
      task: 'upload_to_s3',
      description: 'Upload file to AWS S3',
      nodeType: 'nodes-base.awsS3',
      configuration: {
        operation: 'upload',
        bucketName: '',
        fileName: '',
        binaryPropertyName: 'data'
      },
      userMustProvide: [
        {
          property: 'bucketName',
          description: 'S3 bucket name',
          example: 'my-bucket'
        },
        {
          property: 'fileName',
          description: 'File name/path in S3',
          example: 'uploads/{{ $json.fileName }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'acl',
          description: 'Set file permissions (private, public-read)'
        }
      ]
    },

    // ============================================================================
    // PROJECT MANAGEMENT TEMPLATES
    // ============================================================================

    'create_jira_issue': {
      task: 'create_jira_issue',
      description: 'Create new Jira issue',
      nodeType: 'nodes-base.jira',
      configuration: {
        resource: 'issue',
        operation: 'create',
        project: '',
        issueType: '',
        summary: '',
        description: ''
      },
      userMustProvide: [
        {
          property: 'project',
          description: 'Jira project key',
          example: 'PROJ'
        },
        {
          property: 'issueType',
          description: 'Issue type (Bug, Task, Story)',
          example: 'Bug'
        },
        {
          property: 'summary',
          description: 'Issue title',
          example: '={{ $json.title }}'
        }
      ]
    },

    'create_asana_task': {
      task: 'create_asana_task',
      description: 'Create task in Asana',
      nodeType: 'nodes-base.asana',
      configuration: {
        resource: 'task',
        operation: 'create',
        workspace: '',
        name: ''
      },
      userMustProvide: [
        {
          property: 'workspace',
          description: 'Asana workspace ID',
          example: 'workspace-id'
        },
        {
          property: 'name',
          description: 'Task name',
          example: '={{ $json.taskName }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'assignee',
          description: 'Assign to team member'
        },
        {
          property: 'dueDate',
          description: 'Set due date'
        }
      ]
    },

    'create_trello_card': {
      task: 'create_trello_card',
      description: 'Create card in Trello',
      nodeType: 'nodes-base.trello',
      configuration: {
        resource: 'card',
        operation: 'create',
        list: '',
        name: ''
      },
      userMustProvide: [
        {
          property: 'list',
          description: 'Trello list ID',
          example: 'list-id'
        },
        {
          property: 'name',
          description: 'Card title',
          example: '={{ $json.title }}'
        }
      ],
      optionalEnhancements: [
        {
          property: 'description',
          description: 'Card description'
        },
        {
          property: 'labels',
          description: 'Add labels'
        }
      ]
    },

    'create_github_issue': {
      task: 'create_github_issue',
      description: 'Create issue in GitHub repository',
      nodeType: 'nodes-base.github',
      configuration: {
        resource: 'issue',
        operation: 'create',
        owner: '',
        repository: '',
        title: '',
        body: ''
      },
      userMustProvide: [
        {
          property: 'owner',
          description: 'Repository owner/organization',
          example: 'myorg'
        },
        {
          property: 'repository',
          description: 'Repository name',
          example: 'myrepo'
        },
        {
          property: 'title',
          description: 'Issue title',
          example: '={{ $json.title }}'
        }
      ]
    },

    'create_notion_page': {
      task: 'create_notion_page',
      description: 'Create page in Notion database',
      nodeType: 'nodes-base.notion',
      configuration: {
        resource: 'page',
        operation: 'create',
        databaseId: '',
        title: ''
      },
      userMustProvide: [
        {
          property: 'databaseId',
          description: 'Notion database ID',
          example: 'database-uuid'
        },
        {
          property: 'title',
          description: 'Page title',
          example: '={{ $json.title }}'
        }
      ],
      notes: [
        'Requires Notion integration setup',
        'Configure property mappings for database fields'
      ]
    },

    // ==================== Schedule Trigger Templates ====================

    'schedule_interval_trigger': {
      task: 'schedule_interval_trigger',
      description: 'Trigger workflow at regular intervals (every N seconds/minutes/hours)',
      nodeType: 'nodes-base.scheduleTrigger',
      configuration: {
        rule: {
          interval: []
        }
      },
      userMustProvide: [
        {
          property: 'rule.interval',
          description: 'Array of interval rules',
          example: [{ field: 'seconds', secondsInterval: 30 }]
        }
      ],
      notes: [
        'Use seconds for frequent tasks (5-60 seconds)',
        'Use minutes for regular tasks (1-60 minutes)',
        'Use hours/days for scheduled jobs',
        'Consider server load when setting intervals',
        'Set triggerTimes for specific number of executions',
        'Use different interval types (seconds, minutes, hours, days, weeks)',
        'Combine multiple interval rules'
      ],
      expressionExamples: []
    },

    'schedule_cron_trigger': {
      task: 'schedule_cron_trigger',
      description: 'Trigger workflow using cron expression for complex schedules',
      nodeType: 'nodes-base.scheduleTrigger',
      configuration: {
        rule: {
          interval: []
        },
        cronExpression: '0 9 * * 1-5'
      },
      userMustProvide: [
        {
          property: 'cronExpression',
          description: 'Cron expression for schedule',
          example: '0 9 * * 1-5'
        }
      ],
      notes: [
        'Cron format: minute hour day month weekday',
        'Example: "0 9 * * 1-5" = 9am weekdays',
        'Example: "*/15 * * * *" = every 15 minutes',
        'Use crontab.guru for validation',
        'Use timezone-aware scheduling',
        'Test cron expression before deployment',
        'Document cron expression in workflow notes'
      ],
      expressionExamples: [
        {
          pattern: 'Every weekday at 9am',
          description: 'Business hours start trigger',
          example: '0 9 * * 1-5'
        },
        {
          pattern: 'First day of month at midnight',
          description: 'Monthly report trigger',
          example: '0 0 1 * *'
        }
      ]
    },

    'schedule_business_hours_trigger': {
      task: 'schedule_business_hours_trigger',
      description: 'Trigger workflow only during business hours with timezone support',
      nodeType: 'nodes-base.scheduleTrigger',
      configuration: {
        rule: {
          interval: [{ field: 'hours', hoursInterval: 1 }]
        },
        timezone: 'America/New_York'
      },
      userMustProvide: [
        {
          property: 'timezone',
          description: 'Timezone for schedule',
          example: 'America/New_York'
        },
        {
          property: 'rule.interval',
          description: 'Interval during business hours',
          example: [{ field: 'hours', hoursInterval: 1 }]
        }
      ],
      notes: [
        'Use IANA timezone identifiers',
        'Combine with IF node for precise hour checking',
        'Consider daylight saving time changes',
        'Add IF node after trigger to check exact business hours (9-5)',
        'Skip weekends using cron expression',
        'Add holiday calendar check'
      ],
      expressionExamples: [
        {
          pattern: 'Check if business hours',
          description: 'Use in IF node after trigger',
          example: '={{ $now.hour() >= 9 && $now.hour() < 17 && [1,2,3,4,5].includes($now.weekday()) }}'
        }
      ]
    },

    // ==================== Loop Over Items Templates ====================

    'loop_over_items_serial': {
      task: 'loop_over_items_serial',
      description: 'Process items one at a time in sequence',
      nodeType: 'nodes-base.splitInBatches',
      configuration: {
        batchSize: 1,
        options: {
          reset: false
        }
      },
      userMustProvide: [],
      notes: [
        'Use batchSize: 1 for true serial processing',
        'Connect loop output back to processing nodes',
        'Add completion check at end of loop',
        'Consider Loop Over Items node as modern alternative',
        'Add Wait node between iterations for rate limiting',
        'Use Loop Over Items node for modern workflows (n8n v1.0+)',
        'Add error handling for each item'
      ],
      expressionExamples: [
        {
          pattern: 'Check if last batch',
          description: 'Detect completion',
          example: '={{ $node["Split In Batches"].context["noItemsLeft"] }}'
        },
        {
          pattern: 'Current batch number',
          description: 'Track progress',
          example: '={{ $node["Split In Batches"].context["currentRunIndex"] }}'
        }
      ]
    },

    'loop_over_items_rate_limited': {
      task: 'loop_over_items_rate_limited',
      description: 'Process items with rate limiting between each item',
      nodeType: 'nodes-base.splitInBatches',
      configuration: {
        batchSize: 1,
        options: {
          reset: false
        }
      },
      userMustProvide: [
        {
          property: 'wait_duration',
          description: 'Add Wait node after processing with delay',
          example: { amount: 1000, unit: 'ms' }
        }
      ],
      notes: [
        'Add Wait node between Split In Batches and next iteration',
        'Use for API calls with rate limits',
        'Monitor execution time for long lists',
        'Consider batch processing for better performance',
        'Use dynamic wait based on response headers',
        'Implement exponential backoff on errors',
        'Track rate limit usage in context'
      ],
      expressionExamples: [
        {
          pattern: 'Calculate wait time from headers',
          description: 'Dynamic rate limiting',
          example: '={{ $json.headers["x-ratelimit-reset"] ? (parseInt($json.headers["x-ratelimit-reset"]) - Date.now()) : 1000 }}'
        }
      ]
    },

    // ==================== HTTP Request Variants ====================

    'http_put_request': {
      task: 'http_put_request',
      description: 'Update resource using HTTP PUT request',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'PUT',
        url: '',
        sendBody: true,
        bodyParameters: {
          parameters: []
        },
        options: {
          response: {
            response: {
              responseFormat: 'json'
            }
          }
        }
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'URL with resource ID',
          example: 'https://api.example.com/users/{{ $json.userId }}'
        },
        {
          property: 'bodyParameters.parameters',
          description: 'Fields to update',
          example: [
            { name: 'name', value: '={{ $json.name }}' },
            { name: 'email', value: '={{ $json.email }}' }
          ]
        }
      ],
      notes: [
        'PUT typically replaces entire resource',
        'Use PATCH for partial updates',
        'Include all required fields',
        'Resource ID usually in URL path',
        'Add authentication',
        'Enable continueOnFail for error handling',
        'Add retry logic with retryOnFail'
      ],
      expressionExamples: [
        {
          pattern: 'Dynamic URL with ID',
          description: 'Include resource identifier',
          example: 'https://api.example.com/users/{{ $json.id }}'
        }
      ]
    },

    'http_delete_request': {
      task: 'http_delete_request',
      description: 'Delete resource using HTTP DELETE request',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'DELETE',
        url: '',
        options: {
          response: {
            response: {
              responseFormat: 'json'
            }
          }
        }
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'URL with resource ID to delete',
          example: 'https://api.example.com/users/{{ $json.userId }}'
        }
      ],
      notes: [
        'DELETE usually returns 204 No Content or 200 OK',
        'Check API docs for response format',
        'Consider soft delete alternatives',
        'Implement undo mechanism if needed',
        'Add authentication',
        'Add confirmation check before delete',
        'Enable continueOnFail to handle not found errors',
        'Log deleted items for audit trail'
      ],
      expressionExamples: [
        {
          pattern: 'Check for 404 not found',
          description: 'Handle already deleted resources',
          example: '={{ $statusCode === 404 }}'
        }
      ]
    },

    'http_multipart_form': {
      task: 'http_multipart_form',
      description: 'Upload files using multipart/form-data',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'POST',
        url: '',
        sendBody: true,
        contentType: 'multipart-form-data',
        bodyParameters: {
          parameters: []
        },
        options: {}
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'Upload endpoint URL',
          example: 'https://api.example.com/upload'
        },
        {
          property: 'bodyParameters.parameters',
          description: 'Form fields and files',
          example: [
            { name: 'file', value: 'data:@binaryData', type: 'file' },
            { name: 'description', value: '={{ $json.description }}' }
          ]
        }
      ],
      notes: [
        'Binary data must be in format: data:@binaryData',
        'Multiple files: use array of parameters',
        'Check API file size limits',
        'Consider timeout for large uploads',
        'Add file size validation',
        'Check file type/extension',
        'Add progress tracking for large files',
        'Implement chunked upload for very large files'
      ],
      expressionExamples: [
        {
          pattern: 'Reference binary data',
          description: 'Upload file from previous node',
          example: 'data:@binaryData'
        }
      ]
    },

    'http_file_download': {
      task: 'http_file_download',
      description: 'Download file and store as binary data',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'GET',
        url: '',
        options: {
          response: {
            response: {
              responseFormat: 'file'
            }
          }
        }
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'File download URL',
          example: 'https://example.com/files/report.pdf'
        },
        {
          property: 'options.response.response.outputPropertyName',
          description: 'Name for binary data property',
          example: 'downloadedFile'
        }
      ],
      notes: [
        'Set responseFormat to "file" for binary data',
        'File stored in binary data property',
        'Consider memory usage for large files',
        'Use streaming for very large downloads',
        'Add authentication headers',
        'Set timeout for large files',
        'Add retry logic',
        'Validate file after download'
      ],
      expressionExamples: [
        {
          pattern: 'Extract filename from URL',
          description: 'Get filename from path',
          example: '={{ $json.url.split("/").pop() }}'
        }
      ]
    },

    'http_pagination_request': {
      task: 'http_pagination_request',
      description: 'Handle paginated API responses automatically',
      nodeType: 'nodes-base.httpRequest',
      configuration: {
        method: 'GET',
        url: '',
        options: {
          response: {
            response: {
              responseFormat: 'json'
            }
          },
          pagination: {
            pagination: {
              paginationMode: 'off'
            }
          }
        }
      },
      userMustProvide: [
        {
          property: 'url',
          description: 'API endpoint with pagination',
          example: 'https://api.example.com/users?page={{ $pageCount }}'
        },
        {
          property: 'options.pagination.pagination',
          description: 'Pagination configuration',
          example: {
            paginationMode: 'updateAParameterInEachRequest',
            nextPageParameterName: 'page',
            pageSize: 100
          }
        }
      ],
      notes: [
        'n8n handles pagination automatically',
        'Check API docs for pagination style',
        'Common patterns: offset/limit, page/per_page, cursor-based',
        'Set reasonable page size for performance',
        'Configure pagination complete detection',
        'Set maximum pages limit',
        'Add rate limiting between pages',
        'Track pagination progress'
      ],
      expressionExamples: [
        {
          pattern: 'Offset-based pagination',
          description: 'Use offset and limit',
          example: 'https://api.example.com/items?offset={{ $pageCount * 100 }}&limit=100'
        },
        {
          pattern: 'Page-based pagination',
          description: 'Use page number',
          example: 'https://api.example.com/items?page={{ $pageCount }}&per_page=50'
        }
      ]
    },

    // ==================== Google Sheets Templates ====================

    'append_google_sheets': {
      task: 'append_google_sheets',
      description: 'Append new rows to Google Sheets',
      nodeType: 'nodes-base.googleSheets',
      configuration: {
        operation: 'append',
        resource: 'sheet',
        sheetName: '',
        columns: {
          mappingMode: 'defineBelow',
          value: {}
        },
        options: {}
      },
      userMustProvide: [
        {
          property: 'sheetName',
          description: 'Name of the sheet tab',
          example: 'Sheet1'
        },
        {
          property: 'columns.value',
          description: 'Column to field mappings',
          example: {
            'Name': '={{ $json.name }}',
            'Email': '={{ $json.email }}',
            'Date': '={{ $now.toISO() }}'
          }
        }
      ],
      notes: [
        'Append adds rows to the end',
        'Use raw data mode for exact control',
        'Add timestamp column for tracking',
        'Use column headers from sheet',
        'Enable data validation',
        'Column names must match sheet headers',
        'Use mappingMode "autoMapInputData" to auto-match',
        'Consider rate limits for large batches'
      ],
      expressionExamples: [
        {
          pattern: 'Format date for sheets',
          description: 'Use ISO format',
          example: '={{ $now.toISO() }}'
        },
        {
          pattern: 'Convert array to comma-separated',
          description: 'Join array values',
          example: '={{ $json.tags.join(", ") }}'
        }
      ]
    },

    'update_google_sheets': {
      task: 'update_google_sheets',
      description: 'Update existing rows in Google Sheets',
      nodeType: 'nodes-base.googleSheets',
      configuration: {
        operation: 'update',
        resource: 'sheet',
        sheetName: '',
        columns: {
          mappingMode: 'defineBelow',
          value: {}
        },
        options: {
          lookupColumn: 'A',
          lookupValue: ''
        }
      },
      userMustProvide: [
        {
          property: 'sheetName',
          description: 'Name of the sheet tab',
          example: 'Sheet1'
        },
        {
          property: 'options.lookupColumn',
          description: 'Column to match for update',
          example: 'A'
        },
        {
          property: 'options.lookupValue',
          description: 'Value to match',
          example: '={{ $json.id }}'
        },
        {
          property: 'columns.value',
          description: 'Columns to update',
          example: {
            'Status': '={{ $json.status }}',
            'Updated': '={{ $now.toISO() }}'
          }
        }
      ],
      notes: [
        'Update modifies existing row only',
        'Use lookup column to find row',
        'Row number is faster than lookup',
        'Cannot create new rows (use append or upsert)',
        'Use row number for direct updates',
        'Add error handling for not found',
        'Update multiple rows with range',
        'Track update timestamp'
      ],
      expressionExamples: []
    },

    'lookup_google_sheets': {
      task: 'lookup_google_sheets',
      description: 'Look up and retrieve data from Google Sheets',
      nodeType: 'nodes-base.googleSheets',
      configuration: {
        operation: 'lookup',
        resource: 'sheet',
        sheetName: '',
        lookupColumn: 'A',
        lookupValue: '',
        options: {}
      },
      userMustProvide: [
        {
          property: 'sheetName',
          description: 'Name of the sheet tab',
          example: 'Sheet1'
        },
        {
          property: 'lookupColumn',
          description: 'Column to search in',
          example: 'A'
        },
        {
          property: 'lookupValue',
          description: 'Value to find',
          example: '={{ $json.userId }}'
        }
      ],
      notes: [
        'Returns first matching row by default',
        'Column can be letter (A) or name (Email)',
        'Empty result if no match found',
        'Use read operation for multiple rows',
        'Return all matches instead of first',
        'Use case-insensitive lookup',
        'Handle no results gracefully',
        'Cache lookup results'
      ],
      expressionExamples: [
        {
          pattern: 'Case-insensitive lookup',
          description: 'Convert to lowercase for matching',
          example: '={{ $json.email.toLowerCase() }}'
        }
      ]
    },

    'upsert_google_sheets': {
      task: 'upsert_google_sheets',
      description: 'Update existing row or append new row if not found',
      nodeType: 'nodes-base.googleSheets',
      configuration: {
        operation: 'upsert',
        resource: 'sheet',
        sheetName: '',
        columns: {
          mappingMode: 'defineBelow',
          value: {}
        },
        options: {
          lookupColumn: 'A',
          lookupValue: ''
        }
      },
      userMustProvide: [
        {
          property: 'sheetName',
          description: 'Name of the sheet tab',
          example: 'Sheet1'
        },
        {
          property: 'options.lookupColumn',
          description: 'Column to check for existing row',
          example: 'A'
        },
        {
          property: 'options.lookupValue',
          description: 'Value to match',
          example: '={{ $json.id }}'
        },
        {
          property: 'columns.value',
          description: 'All columns (for insert or update)',
          example: {
            'ID': '={{ $json.id }}',
            'Name': '={{ $json.name }}',
            'Status': '={{ $json.status }}'
          }
        }
      ],
      notes: [
        'Upsert = update if exists, insert if not',
        'Best for maintaining unique records',
        'Lookup column must have unique values',
        'All columns provided are set on insert',
        'Add created/updated timestamps',
        'Use compound key for uniqueness',
        'Validate data before upsert',
        'Track operation type (inserted vs updated)'
      ],
      expressionExamples: [
        {
          pattern: 'Track operation type',
          description: 'Add field to track if created or updated',
          example: '={{ $json._operation || "updated" }}'
        }
      ]
    },

    // ==================== Execute Workflow Templates ====================

    'call_sub_workflow': {
      task: 'call_sub_workflow',
      description: 'Execute another workflow from current workflow',
      nodeType: 'nodes-base.executeWorkflow',
      configuration: {
        mode: 'list',
        workflowId: '',
        options: {}
      },
      userMustProvide: [
        {
          property: 'workflowId',
          description: 'ID of workflow to execute',
          example: '123'
        }
      ],
      notes: [
        'Sub-workflow must be active',
        'Data passed in $input variable',
        'Use for workflow composition',
        'Consider execution limits',
        'Pass data to sub-workflow',
        'Wait for sub-workflow completion',
        'Handle sub-workflow errors',
        'Set execution timeout'
      ],
      expressionExamples: [
        {
          pattern: 'Access sub-workflow output',
          description: 'Get data returned from sub-workflow',
          example: '={{ $json.data }}'
        }
      ]
    },

    'call_workflow_with_data': {
      task: 'call_workflow_with_data',
      description: 'Execute workflow and pass specific data payload',
      nodeType: 'nodes-base.executeWorkflow',
      configuration: {
        mode: 'list',
        workflowId: '',
        source: 'parameter',
        jsonData: '',
        options: {
          waitForSubWorkflow: true
        }
      },
      userMustProvide: [
        {
          property: 'workflowId',
          description: 'ID of workflow to execute',
          example: '123'
        },
        {
          property: 'jsonData',
          description: 'Data to pass to workflow',
          example: '={{ { "userId": $json.id, "action": "process" } }}'
        }
      ],
      notes: [
        'jsonData becomes $input in sub-workflow',
        'waitForSubWorkflow: true to get results',
        'Use for complex data transformations',
        'Sub-workflow can be reused by multiple workflows',
        'Validate data before passing',
        'Add metadata (timestamp, caller)',
        'Handle different response types',
        'Implement retry logic'
      ],
      expressionExamples: [
        {
          pattern: 'Prepare data payload',
          description: 'Structure data for sub-workflow',
          example: '={{ { "items": $json.items, "config": { "validate": true }, "timestamp": $now.toISO() } }}'
        }
      ]
    },

    // ==================== Error Trigger Template ====================

    'handle_workflow_errors': {
      task: 'handle_workflow_errors',
      description: 'Catch and handle errors from any workflow',
      nodeType: 'nodes-base.errorTrigger',
      configuration: {},
      userMustProvide: [],
      notes: [
        'Triggered when any workflow in n8n fails',
        'Can filter by workflow ID',
        'Error details in $json.error',
        'Use for centralized error handling',
        'Send error notifications to Slack/email',
        'Log errors to database',
        'Implement retry mechanism',
        'Create incidents in monitoring system'
      ],
      expressionExamples: [
        {
          pattern: 'Format error message',
          description: 'Create readable error notification',
          example: '={{ "Workflow " + $json.workflow.name + " failed: " + $json.error.message }}'
        },
        {
          pattern: 'Get failed node name',
          description: 'Identify where failure occurred',
          example: '={{ $json.error.node.name }}'
        }
      ]
    },

    // ==================== Wait Node Templates ====================

    'wait_for_webhook': {
      task: 'wait_for_webhook',
      description: 'Pause workflow execution until webhook is received',
      nodeType: 'nodes-base.wait',
      configuration: {
        resume: 'webhook',
        options: {
          resumeAfterTimeout: false
        }
      },
      userMustProvide: [],
      notes: [
        'Workflow pauses at Wait node',
        'Resume URL provided in $resumeWebhookUrl',
        'Send resume URL to external system',
        'Use for human approval, external processing',
        'Set timeout for auto-resume',
        'Add authentication to webhook',
        'Store resume URL for external systems',
        'Handle timeout scenario'
      ],
      expressionExamples: [
        {
          pattern: 'Get resume webhook URL',
          description: 'URL to resume workflow',
          example: '={{ $resumeWebhookUrl }}'
        }
      ]
    },

    'wait_duration': {
      task: 'wait_duration',
      description: 'Pause workflow execution for specified duration',
      nodeType: 'nodes-base.wait',
      configuration: {
        resume: 'after',
        amount: 1,
        unit: 'hours'
      },
      userMustProvide: [
        {
          property: 'amount',
          description: 'Number of time units to wait',
          example: 5
        },
        {
          property: 'unit',
          description: 'Time unit (seconds, minutes, hours, days)',
          example: 'minutes'
        }
      ],
      notes: [
        'Use for rate limiting between actions',
        'Good for API cool-down periods',
        'Consider execution timeouts',
        'For long waits, use schedule trigger instead',
        'Use dynamic wait duration from data',
        'Add context about why waiting',
        'Consider workflow execution limits',
        'Use schedule trigger for long delays'
      ],
      expressionExamples: [
        {
          pattern: 'Dynamic wait duration',
          description: 'Calculate wait time from data',
          example: '={{ $json.retryAfterSeconds || 60 }}'
        }
      ]
    },

    // ==================== Edit Fields Templates ====================

    'edit_fields_add': {
      task: 'edit_fields_add',
      description: 'Add new fields to items (Edit Fields node - modern Set)',
      nodeType: 'nodes-base.set',
      configuration: {
        mode: 'manual',
        duplicateItem: false,
        assignments: {
          assignments: []
        }
      },
      userMustProvide: [
        {
          property: 'assignments.assignments',
          description: 'Fields to add with types',
          example: [
            { name: 'timestamp', type: 'string', value: '={{ $now.toISO() }}' },
            { name: 'processedBy', type: 'string', value: 'n8n' },
            { name: 'count', type: 'number', value: '={{ $json.items.length }}' }
          ]
        }
      ],
      notes: [
        'Edit Fields is modern version of Set node',
        'Explicitly define field types',
        'Does not remove existing fields',
        'Use expressions for dynamic values',
        'Add metadata fields (created, updated)',
        'Generate unique IDs',
        'Add computed fields from existing data',
        'Set default values'
      ],
      expressionExamples: [
        {
          pattern: 'Generate UUID',
          description: 'Create unique identifier',
          example: '={{ $uuid() }}'
        },
        {
          pattern: 'Compute field from others',
          description: 'Calculate derived value',
          example: '={{ $json.quantity * $json.price }}'
        }
      ]
    },

    'edit_fields_remove': {
      task: 'edit_fields_remove',
      description: 'Remove specific fields from items (Edit Fields)',
      nodeType: 'nodes-base.set',
      configuration: {
        mode: 'manual',
        duplicateItem: false,
        assignments: {
          assignments: []
        },
        includeOtherFields: true,
        removeOtherFields: []
      },
      userMustProvide: [
        {
          property: 'removeOtherFields',
          description: 'Array of field names to remove',
          example: ['password', 'token', 'internalId']
        }
      ],
      notes: [
        'Keeps all fields except those listed',
        'Useful for removing sensitive data',
        'Can remove nested fields with dot notation',
        'Use before sending data externally',
        'Remove sensitive data before external API',
        'Clean up temporary fields',
        'Remove nested fields',
        'Use for data minimization'
      ],
      expressionExamples: []
    },

    'edit_fields_replace': {
      task: 'edit_fields_replace',
      description: 'Replace entire item with new fields (Edit Fields)',
      nodeType: 'nodes-base.set',
      configuration: {
        mode: 'manual',
        duplicateItem: false,
        assignments: {
          assignments: []
        },
        includeOtherFields: false
      },
      userMustProvide: [
        {
          property: 'assignments.assignments',
          description: 'All fields for new item structure',
          example: [
            { name: 'id', type: 'string', value: '={{ $json.id }}' },
            { name: 'name', type: 'string', value: '={{ $json.fullName }}' },
            { name: 'email', type: 'string', value: '={{ $json.emailAddress }}' }
          ]
        }
      ],
      notes: [
        'includeOtherFields: false removes all other fields',
        'Use for complete data restructuring',
        'Explicitly define all fields needed',
        'Good for API format transformations',
        'Validate required fields exist',
        'Transform data structure',
        'Normalize field names',
        'Map external API format to internal format'
      ],
      expressionExamples: []
    },

    // ==================== Date & Time Templates ====================

    'format_date_time': {
      task: 'format_date_time',
      description: 'Format dates and times for display or APIs',
      nodeType: 'nodes-base.dateTime',
      configuration: {
        action: 'format',
        format: '',
        options: {}
      },
      userMustProvide: [
        {
          property: 'format',
          description: 'Date format string',
          example: 'yyyy-MM-dd HH:mm:ss'
        }
      ],
      notes: [
        'Use Luxon format tokens',
        'Common: "yyyy-MM-dd" for date, "HH:mm:ss" for time',
        'Use "iso" for ISO 8601 format',
        'Can convert timezones',
        'Set timezone for conversion',
        'Use locale for localized formats',
        'Handle invalid dates',
        'Provide fallback format'
      ],
      expressionExamples: [
        {
          pattern: 'ISO 8601 format',
          description: 'Standard format for APIs',
          example: '={{ $now.toISO() }}'
        },
        {
          pattern: 'Custom format',
          description: 'User-friendly date',
          example: '={{ $now.toFormat("LLL dd, yyyy") }}'
        }
      ]
    },

    'calculate_date_difference': {
      task: 'calculate_date_difference',
      description: 'Calculate difference between two dates',
      nodeType: 'nodes-base.dateTime',
      configuration: {
        action: 'calculate',
        operation: 'subtract',
        duration: 0,
        timeUnit: 'days'
      },
      userMustProvide: [
        {
          property: 'operation',
          description: 'Operation type (add or subtract)',
          example: 'subtract'
        },
        {
          property: 'duration',
          description: 'Amount to add/subtract',
          example: 7
        },
        {
          property: 'timeUnit',
          description: 'Unit (seconds, minutes, hours, days, weeks, months, years)',
          example: 'days'
        }
      ],
      notes: [
        'Use for date arithmetic',
        'Can add or subtract time',
        'Multiple units available',
        'Consider timezone effects',
        'Calculate business days',
        'Handle different timezones',
        'Round to nearest unit',
        'Format result for display'
      ],
      expressionExamples: [
        {
          pattern: 'Days until deadline',
          description: 'Calculate days remaining',
          example: '={{ DateTime.fromISO($json.deadline).diff(DateTime.now(), "days").days }}'
        },
        {
          pattern: 'Add business days',
          description: 'Skip weekends',
          example: '={{ $now.plus({ days: 7 }).toFormat("yyyy-MM-dd") }}'
        }
      ]
    },

    // ==================== Move Binary Data Templates ====================

    'json_to_binary': {
      task: 'json_to_binary',
      description: 'Convert JSON data to binary file',
      nodeType: 'nodes-base.moveBinaryData',
      configuration: {
        mode: 'jsonToBinary',
        options: {
          fileName: 'data.json',
          mimeType: 'application/json'
        }
      },
      userMustProvide: [
        {
          property: 'options.fileName',
          description: 'Output filename',
          example: 'export-{{ $now.toFormat("yyyy-MM-dd") }}.json'
        }
      ],
      notes: [
        'Converts item JSON to binary file',
        'Use before uploading file',
        'Can include multiple items in array',
        'Set MIME type for proper handling',
        'Use dynamic filename with timestamp',
        'Set proper MIME type',
        'Compress large JSON files',
        'Add encoding specification'
      ],
      expressionExamples: [
        {
          pattern: 'Dynamic filename with date',
          description: 'Include timestamp in filename',
          example: 'report-{{ $now.toFormat("yyyy-MM-dd") }}.json'
        }
      ]
    },

    'binary_to_json': {
      task: 'binary_to_json',
      description: 'Parse binary file data as JSON',
      nodeType: 'nodes-base.moveBinaryData',
      configuration: {
        mode: 'binaryToJson',
        options: {}
      },
      userMustProvide: [],
      notes: [
        'Parses binary data as JSON',
        'Use after file download',
        'Creates JSON item from file contents',
        'Handles UTF-8 by default',
        'Validate JSON structure',
        'Handle parse errors',
        'Check file size before parsing',
        'Set encoding if not UTF-8'
      ],
      expressionExamples: []
    },

    // ==================== Item Lists Templates ====================

    'split_out_items': {
      task: 'split_out_items',
      description: 'Split array field into separate items',
      nodeType: 'nodes-base.itemLists',
      configuration: {
        operation: 'splitOutItems',
        fieldToSplitOut: '',
        options: {
          destinationFieldName: 'data'
        }
      },
      userMustProvide: [
        {
          property: 'fieldToSplitOut',
          description: 'Array field to split',
          example: 'items'
        }
      ],
      notes: [
        'Converts array field to multiple items',
        'Each array element becomes separate item',
        'Use for processing array responses',
        'Original item data can be preserved',
        'Preserve original item data',
        'Set custom destination field name',
        'Filter items during split',
        'Add index to each item'
      ],
      expressionExamples: [
        {
          pattern: 'Access split item',
          description: 'Reference split array element',
          example: '={{ $json.data }}'
        }
      ]
    },

    'aggregate_items': {
      task: 'aggregate_items',
      description: 'Combine multiple items into array field',
      nodeType: 'nodes-base.itemLists',
      configuration: {
        operation: 'aggregateItems',
        aggregate: 'aggregateAllItemData',
        destinationFieldName: 'items'
      },
      userMustProvide: [
        {
          property: 'destinationFieldName',
          description: 'Field name for aggregated array',
          example: 'allItems'
        }
      ],
      notes: [
        'Combines all items into single item with array',
        'Opposite of split out items',
        'Use before sending batch API request',
        'Can aggregate all data or specific fields',
        'Aggregate specific fields only',
        'Add metadata (count, timestamp)',
        'Filter items before aggregating',
        'Set maximum array size'
      ],
      expressionExamples: [
        {
          pattern: 'Count aggregated items',
          description: 'Get number of items in array',
          example: '={{ $json.items.length }}'
        }
      ]
    },

    // ==================== Additional Database Templates ====================

    'query_supabase': {
      task: 'query_supabase',
      description: 'Query data from Supabase database',
      nodeType: 'nodes-base.supabase',
      configuration: {
        resource: 'row',
        operation: 'getAll',
        tableId: '',
        options: {}
      },
      userMustProvide: [
        {
          property: 'tableId',
          description: 'Table name to query',
          example: 'users'
        }
      ],
      notes: [
        'Supabase is Postgres with REST API',
        'Supports complex queries',
        'Real-time subscriptions available',
        'Row-level security enforced',
        'Add filters for specific rows',
        'Use select to limit columns',
        'Add ordering',
        'Enable pagination'
      ],
      expressionExamples: [
        {
          pattern: 'Filter by column',
          description: 'Add where condition',
          example: '={{ "status.eq." + $json.status }}'
        }
      ]
    },

    'insert_firebase_document': {
      task: 'insert_firebase_document',
      description: 'Add document to Firebase Firestore',
      nodeType: 'nodes-base.firebaseFirestore',
      configuration: {
        operation: 'create',
        collection: '',
        columns: {}
      },
      userMustProvide: [
        {
          property: 'collection',
          description: 'Firestore collection path',
          example: 'users'
        },
        {
          property: 'columns',
          description: 'Document fields',
          example: {
            'name': '={{ $json.name }}',
            'email': '={{ $json.email }}',
            'createdAt': '={{ $now.toMillis() }}'
          }
        }
      ],
      notes: [
        'Auto-generates document ID if not provided',
        'Use FieldValue.serverTimestamp() for timestamps',
        'Nested objects supported',
        'Consider security rules',
        'Generate custom document ID',
        'Add server timestamp',
        'Use batch writes for multiple documents',
        'Add security rules validation'
      ],
      expressionExamples: [
        {
          pattern: 'Server timestamp',
          description: 'Use Firestore server time',
          example: '={{ "FieldValue.serverTimestamp()" }}'
        }
      ]
    },

    'query_questdb': {
      task: 'query_questdb',
      description: 'Query time-series data from QuestDB',
      nodeType: 'nodes-base.questDb',
      configuration: {
        operation: 'executeQuery',
        query: '',
        options: {}
      },
      userMustProvide: [
        {
          property: 'query',
          description: 'SQL query for time-series data',
          example: 'SELECT * FROM metrics WHERE timestamp > now() - INTERVAL \'1\' DAY'
        }
      ],
      notes: [
        'QuestDB optimized for time-series',
        'Supports PostgreSQL wire protocol',
        'Use SAMPLE BY for aggregations',
        'LATEST BY gets most recent per key',
        'Use parameterized queries',
        'Add SAMPLE BY for downsampling',
        'Use LATEST BY for most recent values',
        'Optimize with designated timestamps'
      ],
      expressionExamples: [
        {
          pattern: 'Last 24 hours',
          description: 'Recent time-series data',
          example: 'SELECT * FROM sensors WHERE timestamp > dateadd(\'d\', -1, now())'
        },
        {
          pattern: 'Downsample to 1-hour intervals',
          description: 'Aggregate time-series',
          example: 'SELECT timestamp, avg(value) FROM metrics SAMPLE BY 1h'
        }
      ]
    },

    // ==================== Additional Communication Templates ====================

    'send_telegram_message': {
      task: 'send_telegram_message',
      description: 'Send message via Telegram bot',
      nodeType: 'nodes-base.telegram',
      configuration: {
        resource: 'message',
        operation: 'sendMessage',
        chatId: '',
        text: '',
        additionalFields: {}
      },
      userMustProvide: [
        {
          property: 'chatId',
          description: 'Telegram chat/channel ID',
          example: '-1001234567890'
        },
        {
          property: 'text',
          description: 'Message content',
          example: '={{ $json.message }}'
        }
      ],
      notes: [
        'Get chat ID from bot interaction',
        'Supports Markdown/HTML formatting',
        'Can send to groups/channels',
        'Use bot token from @BotFather',
        'Use Markdown or HTML formatting',
        'Add inline keyboard buttons',
        'Send to multiple chats',
        'Include media (photo, file)'
      ],
      expressionExamples: [
        {
          pattern: 'Markdown formatting',
          description: 'Use bold and links',
          example: '**Alert**: Server {{ $json.server }} is down. [View Details]({{ $json.url }})'
        }
      ]
    },

    'send_whatsapp_message': {
      task: 'send_whatsapp_message',
      description: 'Send WhatsApp message via Twilio',
      nodeType: 'nodes-base.twilio',
      configuration: {
        resource: 'message',
        operation: 'send',
        from: 'whatsapp:+14155238886',
        to: '',
        body: ''
      },
      userMustProvide: [
        {
          property: 'to',
          description: 'Recipient WhatsApp number',
          example: 'whatsapp:+1234567890'
        },
        {
          property: 'body',
          description: 'Message content',
          example: '={{ $json.message }}'
        }
      ],
      notes: [
        'Requires Twilio WhatsApp-enabled number',
        'Number must be in format: whatsapp:+1234567890',
        'Templates required for marketing messages',
        'Test with Twilio Sandbox first',
        'Use WhatsApp templates for marketing',
        'Send media messages',
        'Track delivery status',
        'Handle opt-outs'
      ],
      expressionExamples: []
    },

    'send_pushover_notification': {
      task: 'send_pushover_notification',
      description: 'Send push notification via Pushover',
      nodeType: 'nodes-base.pushover',
      configuration: {
        message: '',
        options: {}
      },
      userMustProvide: [
        {
          property: 'message',
          description: 'Notification message',
          example: '={{ $json.alertMessage }}'
        }
      ],
      notes: [
        'Simple push notifications',
        'iOS and Android support',
        'Emergency priority requires acknowledgment',
        'Can include images',
        'Set priority (silent, normal, high, emergency)',
        'Add title and URL',
        'Set sound',
        'Send to specific device'
      ],
      expressionExamples: [
        {
          pattern: 'High priority alert',
          description: 'Urgent notification',
          example: '🚨 {{ $json.message }}'
        }
      ]
    }
  };

  /**
   * Get all available tasks
   */
  static getAllTasks(): string[] {
    return Object.keys(this.templates);
  }
  
  /**
   * Get tasks for a specific node type
   */
  static getTasksForNode(nodeType: string): string[] {
    return Object.entries(this.templates)
      .filter(([_, template]) => template.nodeType === nodeType)
      .map(([task, _]) => task);
  }
  
  /**
   * Get a specific task template
   */
  static getTaskTemplate(task: string): TaskTemplate | undefined {
    return this.templates[task];
  }
  
  /**
   * Get a specific task template (alias for getTaskTemplate)
   */
  static getTemplate(task: string): TaskTemplate | undefined {
    return this.getTaskTemplate(task);
  }
  
  /**
   * Search for tasks by keyword
   */
  static searchTasks(keyword: string): string[] {
    const lower = keyword.toLowerCase();
    return Object.entries(this.templates)
      .filter(([task, template]) => 
        task.toLowerCase().includes(lower) ||
        template.description.toLowerCase().includes(lower) ||
        template.nodeType.toLowerCase().includes(lower)
      )
      .map(([task, _]) => task);
  }
  
  /**
   * Get task categories
   */
  static getTaskCategories(): Record<string, string[]> {
    return {
      'HTTP/API': [
        'get_api_data', 'post_json_request', 'call_api_with_auth', 'api_call_with_retry',
        'http_put_request', 'http_delete_request', 'http_multipart_form', 'http_file_download', 'http_pagination_request'
      ],
      'Webhooks': ['receive_webhook', 'webhook_with_response', 'webhook_with_error_handling', 'process_webhook_data'],
      'Database': [
        'query_postgres', 'insert_postgres_data', 'database_transaction_safety',
        'query_mysql', 'insert_mongodb_document',
        'query_supabase', 'insert_firebase_document', 'query_questdb'
      ],
      'AI/LangChain': ['chat_with_ai', 'ai_agent_workflow', 'multi_tool_ai_agent', 'ai_rate_limit_handling'],
      'Data Processing': [
        'transform_data', 'filter_data', 'fault_tolerant_processing', 'process_webhook_data',
        'add_fields_to_data', 'remove_fields_from_data', 'rename_fields',
        'edit_fields_add', 'edit_fields_remove', 'edit_fields_replace',
        'sort_items', 'aggregate_data', 'split_in_batches', 'filter_items',
        'split_out_items', 'aggregate_items'
      ],
      'Conditional Logic': ['simple_if_condition', 'multiple_and_conditions', 'multiple_or_conditions', 'route_by_field_value'],
      'Data Merging': ['combine_all_inputs', 'wait_for_all_inputs', 'join_by_key'],
      'Communication': [
        'send_slack_message', 'send_email',
        'send_discord_message', 'send_teams_message', 'send_sms_twilio', 'send_email_sendgrid',
        'send_telegram_message', 'send_whatsapp_message', 'send_pushover_notification'
      ],
      'Cloud Storage': ['upload_to_google_drive', 'download_from_google_drive', 'upload_to_s3'],
      'Data Storage': ['create_airtable_record', 'set_redis_key', 'get_redis_key'],
      'Spreadsheets': ['append_google_sheets', 'update_google_sheets', 'lookup_google_sheets', 'upsert_google_sheets'],
      'Project Management': ['create_jira_issue', 'create_asana_task', 'create_trello_card', 'create_github_issue', 'create_notion_page'],
      'Workflow Control': [
        'loop_over_items_serial', 'loop_over_items_rate_limited',
        'call_sub_workflow', 'call_workflow_with_data',
        'wait_for_webhook', 'wait_duration'
      ],
      'Triggers': [
        'schedule_interval_trigger', 'schedule_cron_trigger', 'schedule_business_hours_trigger',
        'handle_workflow_errors'
      ],
      'Date & Time': ['format_date_time', 'calculate_date_difference'],
      'Binary Data': ['json_to_binary', 'binary_to_json'],
      'AI Tool Usage': ['use_google_sheets_as_tool', 'use_slack_as_tool', 'multi_tool_ai_agent'],
      'Error Handling': [
        'modern_error_handling_patterns', 'api_call_with_retry', 'fault_tolerant_processing',
        'webhook_with_error_handling', 'database_transaction_safety', 'ai_rate_limit_handling',
        'handle_workflow_errors'
      ]
    };
  }

  /**
   * Load metadata from JSON file
   */
  private static loadMetadata(): Record<string, TaskTemplate['metadata']> {
    if (this.metadataCache) {
      return this.metadataCache;
    }

    try {
      const fs = require('fs');
      const path = require('path');
      const metadataPath = path.join(__dirname, '../../data/template-metadata.json');

      if (fs.existsSync(metadataPath)) {
        const data = fs.readFileSync(metadataPath, 'utf-8');
        this.metadataCache = JSON.parse(data);
        return this.metadataCache!;
      }
    } catch (error) {
      // Metadata file not found or error reading it - return empty object
      console.warn('Could not load template metadata:', error);
    }

    this.metadataCache = {};
    return this.metadataCache;
  }

  /**
   * Get template with enriched metadata
   */
  static getTemplateWithMetadata(task: string): TaskTemplate | undefined {
    const template = this.templates[task];
    if (!template) {
      return undefined;
    }

    const metadata = this.loadMetadata();
    if (metadata[task]) {
      return {
        ...template,
        metadata: metadata[task]
      };
    }

    return template;
  }

  /**
   * Get all templates with metadata
   */
  static getAllTemplatesWithMetadata(): Record<string, TaskTemplate> {
    const metadata = this.loadMetadata();
    const templatesWithMetadata: Record<string, TaskTemplate> = {};

    for (const [taskName, template] of Object.entries(this.templates)) {
      templatesWithMetadata[taskName] = {
        ...template,
        metadata: metadata[taskName]
      };
    }

    return templatesWithMetadata;
  }

  /**
   * Search templates by metadata
   */
  static searchByMetadata(options: {
    difficulty?: 'beginner' | 'intermediate' | 'advanced';
    category?: string;
    tag?: string;
  }): string[] {
    const metadata = this.loadMetadata();
    const results: string[] = [];

    for (const [taskName, meta] of Object.entries(metadata)) {
      if (!meta) continue;

      if (options.difficulty && meta.difficulty !== options.difficulty) {
        continue;
      }
      if (options.category && meta.category !== options.category) {
        continue;
      }
      if (options.tag && (!meta.tags || !meta.tags.includes(options.tag))) {
        continue;
      }
      results.push(taskName);
    }

    return results;
  }

  /**
   * Get templates grouped by difficulty
   */
  static getTemplatesByDifficulty(): Record<string, string[]> {
    const metadata = this.loadMetadata();
    const grouped: Record<string, string[]> = {
      beginner: [],
      intermediate: [],
      advanced: []
    };

    for (const [taskName, meta] of Object.entries(metadata)) {
      if (meta && meta.difficulty) {
        grouped[meta.difficulty].push(taskName);
      }
    }

    return grouped;
  }
}