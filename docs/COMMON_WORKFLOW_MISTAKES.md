# Common Workflow Mistakes

A comprehensive guide to avoiding common mistakes when building n8n workflows.

## Table of Contents

1. [Node Connection Mistakes](#1-node-connection-mistakes)
2. [Missing Error Handling](#2-missing-error-handling)
3. [Inefficient Data Transformations](#3-inefficient-data-transformations)
4. [Security Issues](#4-security-issues)
5. [Performance Anti-Patterns](#5-performance-anti-patterns)
6. [Expression Errors](#6-expression-errors)
7. [Credential Management](#7-credential-management)
8. [Testing and Validation](#8-testing-and-validation)
9. [Workflow Organization](#9-workflow-organization)
10. [Common Node-Specific Mistakes](#10-common-node-specific-mistakes)

---

## 1. Node Connection Mistakes

### Mistake 1.1: Incorrect Connection Types

**Problem**: Using wrong connection type (main vs error)

```typescript
// ❌ WRONG: Connecting error output to main input
connections: {
  "HTTP Request": {
    error: [[{ node: "Process Data", type: "main" }]]  // Wrong type!
  }
}

// ✅ CORRECT: Using proper error connection
connections: {
  "HTTP Request": {
    main: [[{ node: "Process Data" }]],
    error: [[{ node: "Error Handler", type: "error" }]]
  }
}
```

**Why It Matters**: Error data has different structure than main data. Wrong connection type causes data access errors.

**How to Fix**:
- Error outputs go to error inputs
- Check connection type matches (main→main, error→error)
- Use `continueOnFail: true` to route errors to error output

### Mistake 1.2: Broken Node References

**Problem**: Referencing non-existent nodes

```typescript
// ❌ WRONG: Typo in node name
$('HTTP Requst').first().json.data  // Typo: "Requst"

// ✅ CORRECT: Exact node name
$('HTTP Request').first().json.data
```

**Why It Matters**: Workflow fails with "Node not found" error.

**How to Fix**:
- Copy-paste node names to avoid typos
- Use expression editor's node dropdown
- Test expressions before deploying

### Mistake 1.3: Assuming Data Flow

**Problem**: Not understanding when nodes execute

```typescript
// ❌ WRONG: Parallel nodes don't wait for each other
Manual Trigger → Node A → Node C
              ↘ Node B ↗
// Node C starts before both A and B finish!

// ✅ CORRECT: Use Merge node to wait
Manual Trigger → Node A ↘
              ↘ Node B → Merge → Node C
```

**Why It Matters**: Race conditions cause unpredictable behavior.

**How to Fix**:
- Use Merge node (Multiplex mode) to wait for parallel branches
- Understand n8n executes branches in parallel by default
- Use Wait node if timing matters

### Mistake 1.4: Missing Connections

**Problem**: Nodes not connected

```typescript
// ❌ WRONG: Node has no input connection
{
  "nodes": [
    { "name": "Trigger" },
    { "name": "Process Data" }  // Orphaned!
  ],
  "connections": {
    // Missing: Trigger → Process Data
  }
}
```

**Why It Matters**: Disconnected nodes never execute.

**How to Fix**:
- Check workflow canvas for disconnected nodes
- Use validation tools: `n8n_validate_workflow`
- Verify all non-trigger nodes have input connections

---

## 2. Missing Error Handling

### Mistake 2.1: No Error Handling on External API Calls

**Problem**: Not handling API failures

```typescript
// ❌ WRONG: No error handling
{
  "name": "API Call",
  "type": "n8n-nodes-base.httpRequest",
  "parameters": {
    "method": "POST",
    "url": "https://api.example.com/data"
  }
  // Missing: continueOnFail, error connections
}

// ✅ CORRECT: Proper error handling
{
  "name": "API Call",
  "type": "n8n-nodes-base.httpRequest",
  "parameters": {
    "method": "POST",
    "url": "https://api.example.com/data"
  },
  "continueOnFail": true,
  "retryOnFail": true,
  "maxTries": 3,
  "waitBetweenTries": 2000
}
// Plus: Error output connection to error handler
```

**Why It Matters**: One API failure stops entire workflow.

**How to Fix**:
- Add `continueOnFail: true` to all external API calls
- Connect error outputs to error handlers
- Implement retry logic for transient failures
- Log errors for debugging

### Mistake 2.2: Generic Error Messages

**Problem**: Error messages don't help debugging

```typescript
// ❌ WRONG: No context in error
throw new Error('Request failed');

// ✅ CORRECT: Detailed error with context
throw new Error(
  `API request failed: ${error.message}\n` +
  `URL: ${url}\n` +
  `Status: ${response.statusCode}\n` +
  `Node: ${$node.name}\n` +
  `Execution: ${$execution.id}`
);
```

**Why It Matters**: Generic errors waste debugging time.

**How to Fix**:
- Include context in error messages (URL, status, parameters)
- Add workflow and execution IDs
- Log full error stack traces
- Store errors in database for analysis

### Mistake 2.3: Ignoring Validation Errors

**Problem**: Not validating data before processing

```typescript
// ❌ WRONG: Assuming data exists
const result = $json.data.items[0].value;  // May crash!

// ✅ CORRECT: Validate before accessing
if (!$json.data || !Array.isArray($json.data.items) || $json.data.items.length === 0) {
  throw new Error('Invalid data structure: missing items array');
}
const result = $json.data.items[0].value;
```

**Why It Matters**: Invalid data causes cryptic errors.

**How to Fix**:
- Validate required fields exist
- Check data types match expectations
- Use IF nodes for conditional processing
- Add validation at workflow entry points

---

## 3. Inefficient Data Transformations

### Mistake 3.1: Processing All Data When You Need One Item

**Problem**: Loading entire dataset for single lookup

```typescript
// ❌ WRONG: Fetching all 10,000 records
const allRecords = await fetchAll();  // Slow!
const match = allRecords.find(r => r.id === targetId);

// ✅ CORRECT: Fetch only what you need
const record = await fetchById(targetId);  // Fast!
```

**Why It Matters**: Wastes API quota, memory, and time.

**How to Fix**:
- Use API filtering (query parameters)
- Limit results to needed quantity
- Use database queries with WHERE clauses
- Cache frequently accessed data

### Mistake 3.2: Multiple Loops Instead of Batch Operations

**Problem**: Processing items one-by-one unnecessarily

```typescript
// ❌ WRONG: Loop for each item
for (const item of items) {
  await api.update(item.id, item.data);  // N API calls!
}

// ✅ CORRECT: Batch operation
await api.batchUpdate(items);  // 1 API call!
```

**Why It Matters**: Slow execution, hits rate limits.

**How to Fix**:
- Check if API supports batch operations
- Use database bulk insert/update
- Split into reasonable batches (100-1000 items)
- Add rate limiting between batches

### Mistake 3.3: Using Code Node for Simple Operations

**Problem**: Overusing Code node when Set node suffices

```typescript
// ❌ WRONG: Code node for simple field extraction
const items = $input.all();
return items.map(item => ({
  json: {
    name: item.json.fullName,
    email: item.json.emailAddress
  }
}));

// ✅ CORRECT: Use Set node
// Set node with:
// - name: {{ $json.fullName }}
// - email: {{ $json.emailAddress }}
```

**Why It Matters**: Code nodes harder to maintain, slower, more error-prone.

**How to Fix**:
- Use Set node for simple field operations
- Reserve Code node for complex logic
- Use built-in nodes when available (Filter, Sort, Aggregate)
- Check decision trees before using Code

### Mistake 3.4: Not Flattening Arrays Properly

**Problem**: Nested arrays causing issues

```typescript
// ❌ WRONG: Nested array structure
[
  { items: [1, 2, 3] },
  { items: [4, 5, 6] }
]
// Results in nested processing

// ✅ CORRECT: Flattened structure
[1, 2, 3, 4, 5, 6]
// Use Split Out node to flatten
```

**Why It Matters**: Nested arrays complicate downstream processing.

**How to Fix**:
- Use Split Out node to flatten arrays
- Use Code node with `.flat()` or `.flatMap()`
- Restructure data early in workflow
- Check if source API can return flat structure

---

## 4. Security Issues

### Mistake 4.1: Hardcoding Credentials

**Problem**: Storing secrets in workflow

```typescript
// ❌ WRONG: Hardcoded API key
{
  "parameters": {
    "url": "https://api.example.com/data",
    "headerParameters": {
      "parameters": [{
        "name": "Authorization",
        "value": "Bearer sk_live_abc123xyz"  // NEVER DO THIS!
      }]
    }
  }
}

// ✅ CORRECT: Use credentials
{
  "parameters": {
    "authentication": "predefinedCredentialType",
    "nodeCredentialType": "httpHeaderAuth"
  },
  "credentials": {
    "httpHeaderAuth": {
      "id": "1",
      "name": "API Key"
    }
  }
}
```

**Why It Matters**: Exposed credentials = security breach.

**How to Fix**:
- Always use n8n credentials manager
- Store all secrets as credentials
- Use environment variables for configuration
- Never commit credentials to git

### Mistake 4.2: Not Validating Webhook Input

**Problem**: Trusting external data

```typescript
// ❌ WRONG: No input validation
const userId = $json.body.userId;
// Execute SQL: `DELETE FROM users WHERE id = ${userId}`
// SQL injection vulnerability!

// ✅ CORRECT: Validate and sanitize
const userId = $json.body.userId;
if (!/^\d+$/.test(userId)) {
  throw new Error('Invalid user ID format');
}
// Use parameterized query
```

**Why It Matters**: Enables injection attacks, data corruption.

**How to Fix**:
- Validate all webhook input
- Use parameterized queries
- Sanitize special characters
- Implement authentication on webhooks
- Rate limit webhook endpoints

### Mistake 4.3: Exposing Sensitive Data in Logs

**Problem**: Logging passwords, tokens, PII

```typescript
// ❌ WRONG: Logging sensitive data
console.log('User data:', JSON.stringify(userData));
// Contains: password, SSN, credit card

// ✅ CORRECT: Redact sensitive fields
const safeData = {
  ...userData,
  password: '[REDACTED]',
  ssn: '[REDACTED]',
  creditCard: '[REDACTED]'
};
console.log('User data:', JSON.stringify(safeData));
```

**Why It Matters**: Logs may be accessible to unauthorized users.

**How to Fix**:
- Never log passwords, tokens, API keys
- Redact PII (SSN, credit cards, emails)
- Use structured logging with field filtering
- Encrypt logs at rest
- Set log retention policies

### Mistake 4.4: Insufficient Access Control

**Problem**: No authentication on production webhooks

```typescript
// ❌ WRONG: Public webhook with no auth
{
  "name": "Delete User Webhook",
  "type": "n8n-nodes-base.webhook",
  "parameters": {
    "path": "delete-user"
  }
  // Anyone can call this!
}

// ✅ CORRECT: Add authentication
{
  "name": "Delete User Webhook",
  "type": "n8n-nodes-base.webhook",
  "parameters": {
    "path": "delete-user",
    "authentication": "headerAuth",
    "options": {
      "headerName": "X-API-Key",
      "credentialName": "webhookAuth"
    }
  }
}
```

**Why It Matters**: Unauthorized access to critical operations.

**How to Fix**:
- Add authentication to all production webhooks
- Use API keys, OAuth, or JWT
- Implement IP whitelisting
- Add rate limiting
- Log all access attempts

---

## 5. Performance Anti-Patterns

### Mistake 5.1: N+1 Query Problem

**Problem**: Multiple database queries in loop

```typescript
// ❌ WRONG: Query in loop (N+1 problem)
for (const order of orders) {
  const customer = await db.query(
    'SELECT * FROM customers WHERE id = ?',
    [order.customer_id]
  );
  // Executes query for each order!
}

// ✅ CORRECT: Batch fetch
const customerIds = orders.map(o => o.customer_id);
const customers = await db.query(
  'SELECT * FROM customers WHERE id IN (?)',
  [customerIds]
);
const customerMap = new Map(customers.map(c => [c.id, c]));
```

**Why It Matters**: Dramatically slow, high database load.

**How to Fix**:
- Fetch related data in single query
- Use SQL JOIN when possible
- Cache frequently accessed data
- Use database query optimization

### Mistake 5.2: Not Using Pagination

**Problem**: Loading all records at once

```typescript
// ❌ WRONG: Fetch all 1 million records
const allRecords = await api.getAll();  // OOM error!

// ✅ CORRECT: Paginate
let page = 1;
let hasMore = true;
while (hasMore) {
  const batch = await api.get({ page, limit: 1000 });
  await processBatch(batch);
  page++;
  hasMore = batch.length === 1000;
}
```

**Why It Matters**: Memory exhaustion, timeouts.

**How to Fix**:
- Always use pagination for large datasets
- Set reasonable page sizes (100-1000)
- Use cursor-based pagination when available
- Process batches incrementally

### Mistake 5.3: Synchronous Processing of Large Datasets

**Problem**: Processing items sequentially

```typescript
// ❌ WRONG: Sequential processing
for (const item of items) {
  await processItem(item);  // One at a time!
}

// ✅ CORRECT: Parallel processing with batching
const batchSize = 10;
for (let i = 0; i < items.length; i += batchSize) {
  const batch = items.slice(i, i + batchSize);
  await Promise.all(batch.map(item => processItem(item)));
}
```

**Why It Matters**: Slow execution, poor resource utilization.

**How to Fix**:
- Use Split In Batches node
- Process batches in parallel
- Set appropriate batch size (10-100)
- Add rate limiting to avoid overwhelming APIs

### Mistake 5.4: Not Implementing Caching

**Problem**: Repeatedly fetching same data

```typescript
// ❌ WRONG: Fetch on every request
app.get('/user/:id', async (req, res) => {
  const user = await db.query('SELECT * FROM users WHERE id = ?', [req.params.id]);
  // Same query every request!
});

// ✅ CORRECT: Cache with TTL
const cache = new Map();
app.get('/user/:id', async (req, res) => {
  let user = cache.get(req.params.id);
  if (!user) {
    user = await db.query('SELECT * FROM users WHERE id = ?', [req.params.id]);
    cache.set(req.params.id, user);
    setTimeout(() => cache.delete(req.params.id), 60000);  // 1 min TTL
  }
});
```

**Why It Matters**: Unnecessary database/API load, slow response.

**How to Fix**:
- Cache frequently accessed data
- Use Redis for shared cache
- Set appropriate TTL values
- Implement cache invalidation
- Cache at multiple levels (workflow, node, application)

---

## 6. Expression Errors

### Mistake 6.1: Accessing Undefined Properties

**Problem**: Not checking if property exists

```typescript
// ❌ WRONG: Assumes data structure
={{ $json.user.profile.address.city }}
// Crashes if any level is undefined!

// ✅ CORRECT: Safe access with fallback
={{ $json.user?.profile?.address?.city || 'Unknown' }}
// Or check in IF node first
```

**Why It Matters**: Workflow crashes on unexpected data.

**How to Fix**:
- Use optional chaining (`?.`)
- Provide default values with `||` or `??`
- Validate data structure with IF node
- Use try-catch in Code nodes

### Mistake 6.2: Incorrect Expression Syntax

**Problem**: Forgetting expression delimiters

```typescript
// ❌ WRONG: Missing expression syntax
"value": "$json.name"  // Treated as literal string!

// ✅ CORRECT: Proper expression syntax
"value": "={{ $json.name }}"  // Evaluated as expression
```

**Why It Matters**: Expressions not evaluated, wrong values used.

**How to Fix**:
- Always use `={{ }}` for expressions
- Test expressions in expression editor
- Check for syntax errors before saving
- Use validation tools

### Mistake 6.3: String Concatenation Issues

**Problem**: Type coercion problems

```typescript
// ❌ WRONG: Adding number to string
={{ $json.count + " items" }}  // "5 items" - might be "51 items" if count is "5"!

// ✅ CORRECT: Explicit string conversion
={{ String($json.count) + " items" }}
// Or template literal
={{ `${$json.count} items` }}
```

**Why It Matters**: Unexpected type coercion causes bugs.

**How to Fix**:
- Use template literals for string building
- Explicitly convert types
- Use `String()`, `Number()`, `Boolean()`
- Test with different data types

### Mistake 6.4: Date Handling Errors

**Problem**: Incorrect date formatting/parsing

```typescript
// ❌ WRONG: Inconsistent date formats
new Date($json.date).toString()  // Browser-dependent format!

// ✅ CORRECT: ISO 8601 format
new Date($json.date).toISOString()  // "2025-10-02T04:00:00.000Z"
// Or use Luxon for formatting
$now.toFormat('yyyy-MM-dd HH:mm:ss')
```

**Why It Matters**: Date parsing errors, timezone issues.

**How to Fix**:
- Always use ISO 8601 format
- Use Luxon for date operations
- Store dates in UTC
- Handle timezone conversions explicitly
- Test with different date formats

---

## 7. Credential Management

### Mistake 7.1: Reusing Personal Credentials in Production

**Problem**: Using personal accounts for production workflows

```
// ❌ WRONG: Personal Gmail for production notifications
credentials: {
  gmail: "john.doe@company.com"  // Personal account!
}

// ✅ CORRECT: Service account for production
credentials: {
  gmail: "workflow-notifications@company.com"  // Service account
}
```

**Why It Matters**: Single point of failure, security issues.

**How to Fix**:
- Create dedicated service accounts
- Use team credentials, not personal
- Implement credential rotation
- Set up monitoring for credential issues
- Document credential ownership

### Mistake 7.2: Not Rotating Credentials

**Problem**: Never updating API keys/passwords

**Why It Matters**: Increased vulnerability over time.

**How to Fix**:
- Rotate credentials every 90 days
- Set up expiration reminders
- Test new credentials before rotation
- Have rollback plan
- Document rotation process

### Mistake 7.3: Overly Permissive Credentials

**Problem**: Using admin credentials for read-only operations

```
// ❌ WRONG: Full access for read-only workflow
credentials: {
  database: "admin_user"  // Can drop tables!
}

// ✅ CORRECT: Least privilege
credentials: {
  database: "readonly_user"  // Only SELECT permission
}
```

**Why It Matters**: Limits damage from compromised credentials.

**How to Fix**:
- Follow principle of least privilege
- Create separate credentials per workflow
- Limit scope to minimum required
- Use read-only credentials when possible
- Audit credential permissions regularly

---

## 8. Testing and Validation

### Mistake 8.1: Not Testing with Edge Cases

**Problem**: Only testing with perfect data

```
Test data:
❌ WRONG: { "email": "test@example.com", "age": 25 }
✅ CORRECT: Test with:
- Missing fields: { "email": "test@example.com" }  // No age
- Invalid format: { "email": "not-an-email", "age": "twenty-five" }
- Empty values: { "email": "", "age": null }
- Special characters: { "email": "test+tag@example.com", "age": 0 }
- Large values: { "email": "very-long-email@...", "age": 999 }
```

**Why It Matters**: Production data rarely perfect.

**How to Fix**:
- Test with missing required fields
- Test with invalid data types
- Test with empty/null values
- Test with special characters
- Test with boundary values
- Test with large datasets

### Mistake 8.2: Not Validating Before Deployment

**Problem**: Deploying without validation

**How to Fix**:
- Run `n8n_validate_workflow` before deployment
- Check all node configurations
- Verify all credentials exist
- Test all error paths
- Review execution history
- Get peer review

### Mistake 8.3: No Monitoring After Deployment

**Problem**: Deploy and forget

```
// ❌ WRONG: No monitoring
Deploy workflow → Hope it works

// ✅ CORRECT: Comprehensive monitoring
Deploy workflow → Monitor errors → Track metrics → Set up alerts
```

**Why It Matters**: Don't know when workflows break.

**How to Fix**:
- Set up error notifications (Slack, email)
- Track execution success rate
- Monitor execution duration
- Log key metrics
- Create health check endpoints
- Review execution history regularly

---

## 9. Workflow Organization

### Mistake 9.1: No Descriptive Node Names

**Problem**: Generic node names

```
// ❌ WRONG: Generic names
"HTTP Request"
"HTTP Request 1"
"HTTP Request 2"
"Code"

// ✅ CORRECT: Descriptive names
"Fetch Customer Data"
"Update Order Status"
"Send Confirmation Email"
"Calculate Total Price"
```

**Why It Matters**: Hard to debug, understand, maintain.

**How to Fix**:
- Use descriptive, action-based names
- Include what the node does
- Be consistent with naming convention
- Update names as workflow evolves

### Mistake 9.2: No Workflow Documentation

**Problem**: No comments or description

**How to Fix**:
- Add workflow description
- Document purpose and trigger conditions
- List prerequisites (credentials, external services)
- Note any gotchas or limitations
- Include example execution data
- Document expected behavior

### Mistake 9.3: Monolithic Workflows

**Problem**: Everything in one workflow

```
// ❌ WRONG: 50+ nodes in single workflow
Trigger → 50 nodes → Output

// ✅ CORRECT: Break into sub-workflows
Main → Sub-workflow 1 (validation)
    → Sub-workflow 2 (processing)
    → Sub-workflow 3 (notification)
```

**Why It Matters**: Hard to test, debug, maintain.

**How to Fix**:
- Break into logical sub-workflows
- Keep workflows under 20 nodes
- Reuse common operations as sub-workflows
- Use Execute Workflow node for composition

### Mistake 9.4: No Version Control

**Problem**: Not tracking workflow changes

**How to Fix**:
- Export workflows to JSON
- Store in git repository
- Tag releases
- Document changes
- Use meaningful commit messages
- Review changes before deployment

---

## 10. Common Node-Specific Mistakes

### HTTP Request Node

**Mistake**: Not handling rate limits

```typescript
// ❌ WRONG: No rate limiting
for (const item of items) {
  await httpRequest(item);  // Hits 429 Too Many Requests
}

// ✅ CORRECT: Rate limiting
{
  "retryOnFail": true,
  "options": {
    "retry": {
      "maxRetries": 3,
      "waitBetweenRetries": 2000,
      "retryOnResponseCodes": [429]
    }
  }
}
// Plus: Add Wait node between requests
```

### Code Node

**Mistake**: Not returning proper format

```typescript
// ❌ WRONG: Returning raw value
return someValue;

// ✅ CORRECT: Return item format
return {
  json: {
    result: someValue
  }
};

// For multiple items:
return items.map(item => ({ json: item }));
```

### Set Node

**Mistake**: Overwriting needed data

```typescript
// ❌ WRONG: Remove all, add fields
Mode: "Manual"
// Loses all original fields!

// ✅ CORRECT: Keep and add
Mode: "Keep Original Fields" + "Add Fields"
// Preserves original data
```

### IF Node

**Mistake**: Not handling else branch

```typescript
// ❌ WRONG: No else branch
IF (condition) → Process
// Nothing happens if false!

// ✅ CORRECT: Handle both branches
IF (condition) → Process Success
            ↘ → Process Failure
```

### Split In Batches

**Mistake**: Not reconnecting loop

```typescript
// ❌ WRONG: No loop back
Split → Process → Next Node
// Only processes first batch!

// ✅ CORRECT: Loop back
Split → Process → Connect back to Split
```

### Merge Node

**Mistake**: Wrong merge mode

```
❌ WRONG: Using "Append" when you need "Join"
Append just combines arrays, doesn't match records

✅ CORRECT: Choose right mode
- Append: Combine all data
- Join: Match by key
- Multiplex: Wait for all inputs
```

---

## Quick Checklist Before Deployment

- [ ] All nodes have descriptive names
- [ ] Error handling on all external operations
- [ ] No hardcoded credentials
- [ ] Input validation on webhooks
- [ ] Tested with edge cases
- [ ] Workflow validated with `n8n_validate_workflow`
- [ ] Error notifications set up
- [ ] Performance optimized (batching, caching)
- [ ] Documentation added
- [ ] Backed up to version control

---

## Resources

- [Workflow Creation Guides](./WORKFLOW_CREATION_GUIDES.md)
- [Node Selection Decision Trees](./NODE_SELECTION_DECISION_TREES.md)
- [n8n Best Practices](https://docs.n8n.io/courses/level-two/)
- [Expression Reference](https://docs.n8n.io/code-examples/expressions/)

## Getting Help

If you encounter issues:
1. Check execution logs
2. Use `n8n_validate_workflow` tool
3. Search [n8n Community Forum](https://community.n8n.io)
4. Review node documentation with `get_node_documentation`
5. Search similar workflows with `search_templates`
