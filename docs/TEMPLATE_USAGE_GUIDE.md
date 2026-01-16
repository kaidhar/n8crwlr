# Template Usage Guide

## Overview

This guide explains how to use, customize, and adapt the 51+ priority node templates included in the n8n-mcp database for your specific automation needs.

## Template Categories

### HTTP Request Templates (10 templates)
Pre-configured patterns for common API operations:
- **GET with Query Parameters**: Fetch filtered data from REST APIs
- **POST with JSON Body**: Create resources via API
- **PUT to Update Resource**: Modify existing API resources
- **DELETE Resource**: Remove resources via API
- **Bearer Token Auth**: Secure API access with Bearer tokens
- **API Key Authentication**: Use API keys in headers
- **Retry on Failure**: Automatic retry logic for resilience
- **Error Handling**: Safe requests that never throw errors
- **Custom Headers**: Add custom headers to requests
- **Download File**: Fetch binary files from URLs

### Code Node Templates (10 templates)
Common data transformation patterns:
- **Array to Object**: Transform arrays into keyed objects
- **Filter and Map**: Filter and transform data in one step
- **Calculate Aggregates**: Compute sum, count, average, min, max
- **Date Formatting**: Parse and format dates
- **Deep Merge Objects**: Deeply merge multiple objects
- **Flatten Array**: Flatten nested arrays
- **Group By Property**: Group items by property value
- **Remove Duplicates**: Deduplicate items by property
- **Sort by Multiple Fields**: Multi-field sorting
- **Extract Emails**: Extract and validate email addresses

### Set Node Templates (5 templates)
Field manipulation and transformation:
- **Extract Fields**: Select only needed fields
- **Add Timestamp**: Add processing timestamps
- **Combine Fields**: Merge multiple fields
- **Type Conversion**: Convert data types
- **Normalize Data**: Standardize data formats

### IF Node Templates (5 templates)
Conditional logic patterns:
- **Value Check**: Simple value comparison
- **Multiple Conditions AND**: All conditions must be true
- **Multiple Conditions OR**: Any condition can be true
- **Field Exists Check**: Validate field existence
- **Regex Pattern Match**: Pattern validation

### Webhook Templates (5 templates)
Webhook handling patterns:
- **POST Receiver**: Receive POST data
- **GET with Query**: Handle GET requests
- **Custom Response**: Return custom JSON
- **With Authentication**: Secure webhooks
- **File Upload**: Handle file uploads

### Switch Templates (3 templates)
Routing patterns:
- **Route by Status**: Branch based on status
- **Route by Priority**: Branch based on priority
- **Route by Type**: Branch based on type

### Loop Templates (3 templates)
Iteration patterns:
- **Process Items One by One**: Serial processing
- **Batch Processing**: Process in batches of 10
- **Rate Limited Processing**: Throttled processing

### Merge Templates (5 templates)
Data combination patterns:
- **Combine All Data**: Union of all inputs
- **Join by Key**: Match records by key
- **Enrich Data**: Add additional information
- **Append Data**: Concatenate inputs
- **Multiplex**: Wait for all inputs

### Filter/Sort/Limit Templates (5 templates)
Data refinement patterns:
- **Keep Active Items**: Filter by condition
- **Remove Duplicates**: Deduplicate by field
- **Sort by Date Descending**: Newest first
- **Sort by Priority and Date**: Multi-field sort
- **Top 10 Items**: Limit results

## How to Use Templates

### 1. Finding the Right Template

Use MCP tools to search for templates:

```typescript
// Search by node type
const templates = await mcp.call('list_node_templates', {
  nodeType: 'n8n-nodes-base.httpRequest',
  limit: 10
});

// Search by tags
const templates = await mcp.call('search_templates', {
  query: 'api authentication',
  limit: 10
});
```

### 2. Understanding Template Structure

Each template includes:
- **name**: Descriptive template name
- **description**: What the template does
- **tags**: Searchable keywords
- **complexity**: simple | moderate | advanced
- **nodes**: Pre-configured workflow nodes
- **connections**: Node connections
- **workflow_json**: Complete workflow definition

### 3. Applying a Template

```typescript
// Get template details
const template = await mcp.call('get_template', {
  templateId: 1234
});

// Parse workflow JSON
const workflow = JSON.parse(template.workflow_json);

// Customize parameters
workflow.nodes[1].parameters.url = 'https://your-api.com/endpoint';
workflow.nodes[1].parameters.queryParameters.parameters[0].value = '{{ $json.userId }}';

// Create workflow in n8n
await mcp.call('n8n_create_workflow', {
  name: 'My Custom Workflow',
  workflow: workflow
});
```

## Customization Guide

### Replacing Static Values with Expressions

Templates use example values. Replace with n8n expressions:

**Before** (Static):
```json
{
  "parameters": {
    "url": "https://api.example.com/users",
    "queryParameters": {
      "parameters": [
        { "name": "page", "value": "1" }
      ]
    }
  }
}
```

**After** (Dynamic):
```json
{
  "parameters": {
    "url": "={{ $json.apiUrl }}/users",
    "queryParameters": {
      "parameters": [
        { "name": "page", "value": "={{ $json.page }}" }
      ]
    }
  }
}
```

### Common Expression Patterns

#### Access Previous Node Data
```javascript
={{ $json.fieldName }}              // Current item field
={{ $('NodeName').item.json.field }} // Specific node output
={{ $input.first().json.field }}     // First item
={{ $input.all() }}                  // All items
```

#### Data Manipulation
```javascript
={{ $json.amount * 1.2 }}                          // Math
={{ $json.name.toLowerCase() }}                    // String methods
={{ new Date($json.date).toISOString() }}          // Date formatting
={{ Object.keys($json).length }}                   // Object operations
={{ $json.items.filter(i => i.active) }}           // Array filtering
```

#### Conditional Logic
```javascript
={{ $json.status === 'active' ? 'yes' : 'no' }}    // Ternary
={{ $json.value || 'default' }}                     // Default values
={{ $json.data ?? [] }}                             // Null coalescing
```

### Authentication Customization

#### Bearer Token
```json
{
  "parameters": {
    "authentication": "genericCredentialType",
    "genericAuthType": "httpHeaderAuth",
    "sendHeaders": true,
    "headerParameters": {
      "parameters": [
        {
          "name": "Authorization",
          "value": "Bearer {{ $credentials.accessToken }}"
        }
      ]
    }
  }
}
```

#### API Key in Header
```json
{
  "parameters": {
    "sendHeaders": true,
    "headerParameters": {
      "parameters": [
        {
          "name": "X-API-Key",
          "value": "={{ $credentials.apiKey }}"
        }
      ]
    }
  }
}
```

#### Basic Auth
```json
{
  "parameters": {
    "authentication": "genericCredentialType",
    "genericAuthType": "httpBasicAuth",
    "credentials": {
      "httpBasicAuth": "BasicAuthCredentials"
    }
  }
}
```

## Common Modification Patterns

### 1. Adding Error Handling

Add error output to any node:

```json
{
  "parameters": { ... },
  "continueOnFail": true,
  "onError": "continueErrorOutput"
}
```

Connect to error handler:
```json
{
  "connections": {
    "NodeName": {
      "error": [[{
        "node": "ErrorHandler",
        "type": "error",
        "index": 0
      }]]
    }
  }
}
```

### 2. Adding Retry Logic

```json
{
  "parameters": { ... },
  "retryOnFail": true,
  "maxTries": 3,
  "waitBetweenTries": 1000
}
```

### 3. Adding Data Validation

Insert an IF node before processing:

```json
{
  "name": "Validate Data",
  "type": "n8n-nodes-base.if",
  "parameters": {
    "conditions": {
      "conditions": [
        {
          "leftValue": "={{ $json.email }}",
          "rightValue": "",
          "operator": { "type": "string", "operation": "isNotEmpty" }
        }
      ]
    }
  }
}
```

### 4. Adding Logging

Insert a Set node to log data:

```json
{
  "name": "Log Request",
  "type": "n8n-nodes-base.set",
  "parameters": {
    "mode": "manual",
    "duplicateItem": true,
    "assignments": {
      "assignments": [
        {
          "name": "loggedAt",
          "type": "string",
          "value": "={{ $now.toISO() }}"
        },
        {
          "name": "requestData",
          "type": "object",
          "value": "={{ $json }}"
        }
      ]
    }
  }
}
```

### 5. Converting Single-Node to Multi-Node Workflow

1. **Add Trigger**: Replace ManualTrigger with appropriate trigger
2. **Add Preprocessing**: Insert Set/Code nodes to prepare data
3. **Add Error Handling**: Connect error outputs to handler nodes
4. **Add Postprocessing**: Insert nodes to format results
5. **Add Notifications**: Connect to Slack/Email for alerts

## Best Practices

### 1. Start Simple
- Begin with a basic template that matches your use case
- Test with sample data before customizing
- Add complexity incrementally

### 2. Use Descriptive Names
- Rename nodes to reflect their purpose
- Use consistent naming conventions
- Document complex logic in node notes

### 3. Handle Errors Gracefully
- Always add error handling for external APIs
- Use retry logic for transient failures
- Log errors for debugging

### 4. Optimize for Performance
- Use batch processing for large datasets
- Add rate limiting for API calls
- Cache frequently accessed data

### 5. Secure Your Workflows
- Never hardcode credentials
- Use n8n credential system
- Validate and sanitize external input
- Use HTTPS for webhooks

### 6. Test Thoroughly
- Test with edge cases (empty data, nulls, errors)
- Test error paths
- Verify data transformations
- Monitor execution history

## Example: Customizing HTTP Request Template

### Original Template
```json
{
  "name": "HTTP: GET with Query Parameters",
  "nodes": [
    {
      "name": "GET Request",
      "type": "n8n-nodes-base.httpRequest",
      "parameters": {
        "method": "GET",
        "url": "https://api.example.com/users",
        "sendQuery": true,
        "queryParameters": {
          "parameters": [
            { "name": "page", "value": "1" },
            { "name": "limit", "value": "10" }
          ]
        }
      }
    }
  ]
}
```

### Customized for GitHub API
```json
{
  "name": "Fetch GitHub Issues",
  "nodes": [
    {
      "name": "Get Issues",
      "type": "n8n-nodes-base.httpRequest",
      "parameters": {
        "method": "GET",
        "url": "https://api.github.com/repos/{{ $json.owner }}/{{ $json.repo }}/issues",
        "sendQuery": true,
        "queryParameters": {
          "parameters": [
            { "name": "state", "value": "open" },
            { "name": "per_page", "value": "100" },
            { "name": "page", "value": "={{ $json.page || 1 }}" }
          ]
        },
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            { "name": "Accept", "value": "application/vnd.github.v3+json" },
            { "name": "Authorization", "value": "token {{ $credentials.githubToken }}" }
          ]
        },
        "options": {
          "timeout": 30000,
          "retry": {
            "retry": {
              "maxRetries": 3,
              "waitBetweenRetries": 2000
            }
          }
        }
      },
      "retryOnFail": true,
      "onError": "continueErrorOutput"
    }
  ],
  "connections": {
    "Get Issues": {
      "error": [[{
        "node": "Error Handler",
        "type": "error",
        "index": 0
      }]]
    }
  }
}
```

## Troubleshooting

### Template Not Working
1. Check node types match your n8n version
2. Verify all required parameters are set
3. Test with simple static values first
4. Check execution logs for errors

### Expression Errors
1. Use `{{ $json }}` to inspect available data
2. Test expressions in n8n expression editor
3. Check for undefined values
4. Use null coalescing (`??`) for safety

### Connection Issues
1. Verify node names match exactly
2. Check connection types (main vs error)
3. Ensure all referenced nodes exist
4. Validate connection indices

## Resources

- [n8n Expression Documentation](https://docs.n8n.io/code-examples/expressions/)
- [n8n Node Reference](https://docs.n8n.io/integrations/builtin/core-nodes/)
- [MCP Tools Documentation](./mcp-tools-documentation.md)
- [Template Database](./TEMPLATE_METADATA.md)

## Getting Help

- Search existing templates: `search_templates`
- Get template details: `get_template`
- Validate workflows: `n8n_validate_workflow`
- Check documentation: `get_node_documentation`
