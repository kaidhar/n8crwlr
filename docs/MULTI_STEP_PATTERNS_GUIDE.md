# Multi-Step Automation Patterns Guide

## Overview

This guide explains the 6 pre-built multi-step automation patterns included in the n8n-mcp database. These patterns represent complete, production-ready workflows that combine 5-15 nodes to solve common automation challenges.

Unlike single-node templates, these patterns demonstrate how multiple nodes work together to create end-to-end automation solutions. Each pattern is fully functional and can be customized for your specific use case.

## Pattern Categories

### 1. Fetch-Transform-Store Pattern
**Use Case**: ETL processes, data synchronization, regular data imports

**Description**: Fetch data from an external API, transform it into the required format, and store it in a database or spreadsheet. Runs on a schedule and includes error handling.

**Nodes Used** (5 nodes):
- Schedule Trigger (hourly)
- HTTP Request (API fetch)
- Code Node (data transformation)
- Google Sheets (data storage)
- Set Node (error logging)

**Common Applications**:
- Sync customer data from CRM to spreadsheet
- Import daily sales data from API to database
- Fetch product inventory and update local records
- Pull analytics data for reporting

**Key Features**:
- Automatic retry on API failures (3 retries with 2s delays)
- Error logging with timestamps
- Scheduled execution (hourly by default)
- Data transformation with aggregation

**Customization Points**:
- Change schedule frequency (daily, every 15 minutes, etc.)
- Replace API endpoint with your data source
- Modify transformation logic in Code node
- Switch storage destination (Airtable, PostgreSQL, etc.)

---

### 2. Webhook-Process-Notify Pattern
**Use Case**: Real-time event processing, webhook receivers, instant notifications

**Description**: Receive data via webhook, validate and process it, then send notifications through multiple channels. High-priority items trigger both Slack and email alerts.

**Nodes Used** (8 nodes):
- Webhook Trigger (POST endpoint)
- Set Node (data extraction)
- IF Node (priority check)
- Code Node (data processing)
- Slack (high-priority notification)
- Email (high-priority notification)
- Slack (normal notification)
- Set Node (error logging)

**Common Applications**:
- Form submission processing
- Payment webhook handling
- Security alert notifications
- Customer support ticket routing
- CI/CD build notifications

**Key Features**:
- Conditional multi-channel notifications
- Data validation before processing
- Error handling with logging
- Flexible webhook response

**Customization Points**:
- Add authentication to webhook
- Modify priority logic (status, amount, urgency)
- Change notification channels (Discord, SMS, Teams)
- Add database logging

---

### 3. Schedule-Batch-Report Pattern
**Use Case**: Batch processing, daily reports, bulk operations with rate limiting

**Description**: Fetch items on a schedule, process them in batches of 50, aggregate results, and email a summary report. Includes wait time between batches to avoid rate limits.

**Nodes Used** (7 nodes):
- Schedule Trigger (daily)
- HTTP Request (fetch items)
- Split In Batches (batch processing)
- Code Node (item processing)
- Wait Node (rate limiting)
- Code Node (result aggregation)
- Email (report delivery)

**Common Applications**:
- Daily sales report generation
- Bulk email sending with rate limiting
- Batch invoice processing
- Nightly data cleanup operations
- Mass update operations

**Key Features**:
- Batch size control (50 items per batch)
- Rate limiting between batches (5 seconds)
- Result aggregation and statistics
- Formatted email report
- Error tracking per batch

**Customization Points**:
- Adjust batch size (10, 100, 500)
- Change wait time between batches
- Modify report format (CSV attachment, HTML)
- Add progress notifications
- Change report destination (Slack, save to file)

---

### 4. Form-Validate-Route Pattern
**Use Case**: Form processing, request routing, conditional workflows

**Description**: Receive form submission via webhook, extract and validate data, then route to different handling paths based on request type (Sales, Support, or Partnership).

**Nodes Used** (8 nodes):
- Webhook Trigger (form submission)
- Set Node (data extraction)
- IF Node (email validation)
- Switch Node (request type routing)
- Google Sheets (Sales route)
- Slack (Support route)
- HTTP Request (Partnership route)
- Set Node (invalid data handling)

**Common Applications**:
- Contact form processing
- Lead qualification and routing
- Support ticket creation
- Multi-department request handling
- User registration with role assignment

**Key Features**:
- Email validation with regex
- Three-way routing by request type
- Department-specific actions
- Invalid data handling
- Custom responses per route

**Customization Points**:
- Add more validation rules (phone, URL, required fields)
- Modify routing logic (by priority, location, value)
- Change destination actions per route
- Add CRM integration
- Implement notification escalation

---

### 5. Fetch-Enrich-Distribute Pattern
**Use Case**: Data enrichment, multi-source data combining, parallel distribution

**Description**: Receive an event, fetch complete details, enrich with data from multiple sources in parallel, merge everything, then distribute to multiple destinations simultaneously.

**Nodes Used** (8 nodes):
- Webhook Trigger (event receiver)
- HTTP Request (get full details)
- HTTP Request (fetch user info in parallel)
- HTTP Request (fetch company info in parallel)
- Merge Node (combine all data)
- HTTP Request (update CRM)
- Google Sheets (log to spreadsheet)
- Slack (send notification)

**Common Applications**:
- Customer 360 data aggregation
- Lead enrichment from multiple sources
- Order fulfillment with inventory checks
- Multi-system synchronization
- Event-driven data distribution

**Key Features**:
- Parallel data fetching for speed
- Multiple independent data sources
- Data merging from 3+ sources
- Simultaneous multi-destination distribution
- Error handling per destination

**Customization Points**:
- Add more data sources (social media, databases)
- Change merge strategy (append, join by key)
- Add data transformation before distribution
- Implement retry logic per destination
- Add conditional distribution (only if criteria met)

---

### 6. Monitor-Alert-Remediate Pattern
**Use Case**: Health monitoring, automated incident response, DevOps/SRE workflows

**Description**: Periodically check service health, analyze response, alert team if unhealthy, and attempt automatic remediation for critical issues.

**Nodes Used** (10 nodes):
- Schedule Trigger (every 5 minutes)
- HTTP Request (health check)
- Code Node (response analysis)
- IF Node (health status check)
- IF Node (severity check)
- Slack (unhealthy alert)
- Email (critical alert)
- HTTP Request (attempt restart)
- Slack (restart notification)
- Set Node (error logging)

**Common Applications**:
- Website uptime monitoring
- API health checks
- Database connection monitoring
- Service auto-restart on failure
- Performance degradation alerts
- Dependency health tracking

**Key Features**:
- Regular health checks (every 5 minutes)
- Response time analysis
- Multi-level alerting (unhealthy vs critical)
- Automatic remediation attempts
- Error logging for post-mortem
- Escalation to email for critical issues

**Customization Points**:
- Adjust check frequency (1 minute, 15 minutes)
- Modify health criteria (response time, status code)
- Add more remediation steps (scale up, failover)
- Integrate with incident management (PagerDuty, Opsgenie)
- Add metric collection and trending
- Implement circuit breaker logic

---

## How to Use Multi-Step Patterns

### 1. Finding Patterns

Use MCP tools to search for patterns:

```typescript
// Search by tags
const patterns = await mcp.call('search_templates', {
  query: 'pattern webhook',
  limit: 10
});

// Get all patterns
const patterns = await mcp.call('search_templates', {
  query: 'pattern',
  limit: 10
});

// Get specific pattern
const pattern = await mcp.call('get_template', {
  templateId: 2001  // Pattern IDs start at 2000
});
```

### 2. Understanding Pattern Structure

Each pattern includes:
- **5-10 connected nodes** forming a complete workflow
- **Error handling** for critical operations
- **Connection definitions** showing data flow
- **Example use cases** and applications
- **Customization points** for adaptation

### 3. Applying a Pattern

```typescript
// Get pattern
const pattern = await mcp.call('get_template', {
  templateId: 2001
});

// Parse workflow
const workflow = JSON.parse(pattern.workflow_json);

// Customize nodes
workflow.nodes[1].parameters.url = 'https://your-api.com/data';
workflow.nodes[3].parameters.spreadsheetId = 'your-sheet-id';

// Create workflow
await mcp.call('n8n_create_workflow', {
  name: 'My Data Sync',
  workflow: workflow
});
```

## Customization Strategies

### Adding Authentication

For API nodes, add credentials:

```json
{
  "parameters": {
    "authentication": "predefinedCredentialType",
    "nodeCredentialType": "httpHeaderAuth"
  },
  "credentials": {
    "httpHeaderAuth": {
      "id": "your-credential-id",
      "name": "API Key"
    }
  }
}
```

### Changing the Schedule

Modify Schedule Trigger parameters:

```json
{
  "parameters": {
    "rule": {
      "interval": [
        {
          "field": "hours",
          "hoursInterval": 1  // Change to 6, 12, 24 for different frequencies
        }
      ]
    }
  }
}
```

Or use cron expression:

```json
{
  "parameters": {
    "rule": {
      "interval": [
        {
          "field": "cronExpression",
          "expression": "0 0 * * *"  // Daily at midnight
        }
      ]
    }
  }
}
```

### Adding Data Validation

Insert an IF node before processing:

```json
{
  "name": "Validate Required Fields",
  "type": "n8n-nodes-base.if",
  "parameters": {
    "conditions": {
      "options": {
        "combineOperation": "all"  // All conditions must be true
      },
      "conditions": [
        {
          "leftValue": "={{ $json.email }}",
          "rightValue": "",
          "operator": {
            "type": "string",
            "operation": "isNotEmpty"
          }
        },
        {
          "leftValue": "={{ $json.name }}",
          "rightValue": "",
          "operator": {
            "type": "string",
            "operation": "isNotEmpty"
          }
        }
      ]
    }
  }
}
```

### Modifying Batch Size

Change Split In Batches node:

```json
{
  "parameters": {
    "batchSize": 100,  // Process 100 items at a time
    "options": {}
  }
}
```

### Adding More Notification Channels

Add nodes for additional channels:

```json
{
  "name": "Send to Discord",
  "type": "n8n-nodes-base.discord",
  "parameters": {
    "resource": "message",
    "operation": "send",
    "channelId": "your-channel-id",
    "content": "={{ $json.message }}"
  }
}
```

Connect it in the connections object:

```json
{
  "connections": {
    "Previous Node": {
      "main": [
        [
          { "node": "Send to Slack", "type": "main", "index": 0 },
          { "node": "Send to Discord", "type": "main", "index": 0 }
        ]
      ]
    }
  }
}
```

## Best Practices

### 1. Start with the Closest Pattern
- Choose the pattern that most closely matches your use case
- It's easier to modify an existing pattern than build from scratch
- Don't try to force a pattern if it doesn't fit

### 2. Test Each Node Individually
- Test API calls with static data first
- Verify transformations with sample data
- Check notifications before full deployment
- Use n8n's execution view to debug

### 3. Add Comprehensive Error Handling
- Set `continueOnFail: true` for non-critical nodes
- Add error output connections to logging nodes
- Include retry logic for external API calls
- Log errors with context for debugging

### 4. Consider Rate Limits
- Add Wait nodes between batch operations
- Use exponential backoff for retries
- Monitor API usage quotas
- Implement throttling for high-volume workflows

### 5. Implement Monitoring
- Add logging nodes at critical points
- Send success/failure notifications
- Track execution metrics
- Set up alerts for repeated failures

### 6. Optimize for Performance
- Use parallel execution where possible
- Limit data size passed between nodes
- Cache frequently accessed data
- Use batch operations instead of loops when supported

### 7. Document Your Customizations
- Use node notes to explain complex logic
- Document credential requirements
- Note any external dependencies
- Keep customization documentation updated

## Pattern Comparison

| Pattern | Complexity | Nodes | Best For | Key Feature |
|---------|-----------|-------|----------|-------------|
| Fetch-Transform-Store | Moderate | 5 | ETL, Data Sync | Scheduled data pipeline |
| Webhook-Process-Notify | Moderate | 8 | Real-time Events | Multi-channel notifications |
| Schedule-Batch-Report | Moderate | 7 | Bulk Operations | Rate-limited batch processing |
| Form-Validate-Route | Moderate | 8 | Form Processing | Conditional routing |
| Fetch-Enrich-Distribute | Advanced | 8 | Data Enrichment | Parallel data fetching |
| Monitor-Alert-Remediate | Advanced | 10 | DevOps/SRE | Auto-remediation |

## Troubleshooting

### Pattern Not Working After Import

1. **Check node versions**: Ensure your n8n instance supports the node types
2. **Verify credentials**: Set up required credentials for API nodes
3. **Test connections**: Ensure all external services are reachable
4. **Review parameters**: Replace example values with real data

### Webhook Not Receiving Data

1. **Check URL**: Use the webhook URL provided by n8n
2. **Verify method**: Ensure sender uses correct HTTP method (GET/POST)
3. **Test with curl**: Send test request to verify webhook works
4. **Check authentication**: Ensure webhook auth is configured correctly

### Batch Processing Too Slow

1. **Increase batch size**: Process more items per batch
2. **Reduce wait time**: Decrease delay between batches (watch rate limits)
3. **Use parallel processing**: Split into multiple parallel workflows
4. **Optimize transformations**: Simplify Code node logic

### Notifications Not Sending

1. **Check credentials**: Verify Slack/Email credentials are valid
2. **Test message format**: Ensure message content is properly formatted
3. **Review channel/email**: Confirm destination exists and is accessible
4. **Check rate limits**: Ensure notification service isn't rate-limited

### Health Check False Positives

1. **Adjust timeout**: Increase HTTP request timeout for slow services
2. **Refine health criteria**: Update response analysis logic
3. **Add retry logic**: Try multiple times before marking unhealthy
4. **Check service status**: Verify the monitored service is actually healthy

## Real-World Examples

### Example 1: Daily Sales Report

**Pattern**: Schedule-Batch-Report
**Customization**:
- Schedule: Daily at 9 AM
- Source: Shopify Orders API
- Batch size: 100 orders
- Report: Email with Excel attachment

```typescript
// Modified Schedule Trigger
{
  "parameters": {
    "rule": {
      "interval": [{
        "field": "cronExpression",
        "expression": "0 9 * * *"
      }]
    }
  }
}

// Modified HTTP Request
{
  "parameters": {
    "method": "GET",
    "url": "https://your-store.myshopify.com/admin/api/2024-01/orders.json",
    "authentication": "predefinedCredentialType",
    "nodeCredentialType": "shopifyApi"
  }
}
```

### Example 2: Support Ticket Routing

**Pattern**: Form-Validate-Route
**Customization**:
- Webhook: POST endpoint for support form
- Validation: Email + priority + category
- Routing: Technical → JIRA, Billing → Zendesk, General → Slack

```typescript
// Modified Switch Node
{
  "parameters": {
    "dataPropertyName": "category",
    "rules": {
      "rules": [
        {
          "conditions": {
            "conditions": [
              {
                "leftValue": "={{ $json.category }}",
                "rightValue": "technical",
                "operator": { "type": "string", "operation": "equals" }
              }
            ]
          },
          "outputKey": "technical"
        },
        {
          "conditions": {
            "conditions": [
              {
                "leftValue": "={{ $json.category }}",
                "rightValue": "billing",
                "operator": { "type": "string", "operation": "equals" }
              }
            ]
          },
          "outputKey": "billing"
        }
      ]
    },
    "fallbackOutput": "default"
  }
}
```

### Example 3: Customer Data Enrichment

**Pattern**: Fetch-Enrich-Distribute
**Customization**:
- Trigger: New customer webhook from Stripe
- Enrich: Add Clearbit company data + LinkedIn profile
- Distribute: Update Salesforce + Google Sheets + Send welcome email

```typescript
// Parallel Data Fetching
{
  "connections": {
    "Get Customer Details": {
      "main": [
        [
          { "node": "Enrich with Clearbit", "type": "main", "index": 0 },
          { "node": "Fetch LinkedIn Profile", "type": "main", "index": 0 }
        ]
      ]
    },
    "Merge Enriched Data": {
      "main": [
        [
          { "node": "Update Salesforce", "type": "main", "index": 0 },
          { "node": "Log to Sheets", "type": "main", "index": 0 },
          { "node": "Send Welcome Email", "type": "main", "index": 0 }
        ]
      ]
    }
  }
}
```

## Resources

- [n8n Documentation](https://docs.n8n.io/)
- [n8n Expression Reference](https://docs.n8n.io/code-examples/expressions/)
- [Webhook Documentation](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.webhook/)
- [Template Usage Guide](./TEMPLATE_USAGE_GUIDE.md)
- [MCP Tools Documentation](./mcp-tools-documentation.md)

## Getting Help

- Search patterns: `search_templates` with query="pattern"
- Get pattern details: `get_template` with templateId
- Validate workflows: `n8n_validate_workflow`
- Check node documentation: `get_node_documentation`
