# Sub-Workflow Patterns and Best Practices

**Guide for using Execute Workflow nodes effectively in n8n**

---

## Overview

Sub-workflows allow you to break complex automations into smaller, reusable, and maintainable pieces. The Execute Workflow node enables one workflow to call another, creating powerful composition patterns.

## When to Use Sub-Workflows vs Single Workflow

### ✅ Use Sub-Workflows When:

1. **Reusability**: The same logic needs to be used in multiple workflows
   - Example: User validation, data enrichment, notification sending

2. **Modularity**: Breaking down complex workflows into manageable pieces
   - Example: Order processing split into inventory, payment, shipping sub-workflows

3. **Team Collaboration**: Different teams own different workflow segments
   - Example: Data team owns transformation, ops team owns deployment

4. **Testing & Debugging**: Easier to test individual components
   - Example: Test payment processing independently from order fulfillment

5. **Version Control**: Different update cycles for different workflow parts
   - Example: Frequently updated pricing logic in separate sub-workflow

6. **Error Isolation**: Contain failures to specific workflow segments
   - Example: If email fails, don't roll back database changes

### ❌ Avoid Sub-Workflows When:

1. **Simple Linear Flows**: No reuse, straightforward logic
   - Better: Single workflow with clear node sequence

2. **Tight Coupling**: Sub-workflow and parent heavily interdependent
   - Better: Keep them together for easier maintenance

3. **Performance Critical**: Sub-workflows add execution overhead
   - Overhead: ~100-500ms per sub-workflow call

4. **Debugging Complexity**: Too many nested levels make troubleshooting hard
   - Limit: Maximum 3-4 levels of nesting

---

## Execute Workflow Node Configuration

### Source Types

#### 1. Database (Recommended)
```javascript
{
  "source": "database",
  "workflowId": "123",  // Preferred - stable reference
  "workflowName": "Process User Data"  // Alternative - can break if renamed
}
```

**Pros**:
- Easy to select from dropdown
- IDE autocomplete support
- Clear workflow visibility

**Cons**:
- Requires workflow to exist in same n8n instance
- Migration between environments needs ID updates

**Best Practice**: Use workflow ID, not name, for production workflows.

#### 2. Parameter (Dynamic)
```javascript
{
  "source": "parameter",
  "workflowJson": "={{ $json.workflowDefinition }}"
}
```

**Pros**:
- Dynamic workflow generation
- No dependency on database workflows
- Portable across instances

**Cons**:
- Complex to maintain
- No visual workflow designer
- Harder to version control

**Use Case**: Generated workflows, templating systems, multi-tenant scenarios.

#### 3. URL (External)
```javascript
{
  "source": "url",
  "workflowUrl": "https://example.com/workflows/process-data.json"
}
```

**Pros**:
- Centralized workflow management
- Cross-instance workflow sharing

**Cons**:
- Network dependency
- Security concerns
- Latency added

**Use Case**: Centralized workflow repository, SaaS platforms.

#### 4. Local File (Development)
```javascript
{
  "source": "localFile",
  "workflowPath": "/opt/n8n/workflows/process-data.json"
}
```

**Pros**:
- Version control friendly
- Easy local development

**Cons**:
- Not portable across servers
- File system dependencies
- Production deployment challenges

**Use Case**: Local development, testing only.

---

## Execution Modes

### Mode: "once" (Default)
```javascript
{
  "mode": "once"
}
```

Passes all input items to the sub-workflow in a single execution.

**Example**:
```
Input: [item1, item2, item3]
↓
Sub-workflow executes ONCE with all 3 items
↓
Output: [result1, result2, result3]
```

**Use When**:
- Sub-workflow can batch process items
- Items don't need individual isolation
- Performance is a priority

**Performance**: ⚡ Fast - single sub-workflow execution

### Mode: "each"
```javascript
{
  "mode": "each"
}
```

Executes the sub-workflow separately for each input item.

**Example**:
```
Input: [item1, item2, item3]
↓
Sub-workflow executes 3 TIMES (once per item)
↓
Output: [result1, result2, result3]
```

**Use When**:
- Items need isolated processing
- One item's failure shouldn't affect others
- Sub-workflow has item-specific logic

**Performance**: 🐌 Slower - N sub-workflow executions

**Warning**: If you have 100 input items, sub-workflow executes 100 times!

---

## Wait for Completion

### waitForSubWorkflow: true (Default)
```javascript
{
  "waitForSubWorkflow": true
}
```

Parent workflow pauses until sub-workflow completes and returns results.

**Use When**:
- You need the sub-workflow's output data
- Sequential processing is required
- Error handling needs sub-workflow status

**Behavior**:
- ✅ Sub-workflow output available in parent
- ✅ Errors propagate to parent
- ⏱️ Parent execution time += sub-workflow time

### waitForSubWorkflow: false
```javascript
{
  "waitForSubWorkflow": false
}
```

Parent workflow continues immediately without waiting.

**Use When**:
- Fire-and-forget operations
- Independent parallel tasks
- Asynchronous notifications

**Behavior**:
- ❌ No sub-workflow output available
- ❌ Errors don't propagate
- ⚡ Parent continues immediately

**Warning**: You cannot use sub-workflow results if this is false!

---

## Data Passing Strategies

### 1. Full Data Pass (Default)
```javascript
// All input data passes to sub-workflow automatically
// No configuration needed
```

The sub-workflow receives all data from the previous node.

### 2. Filtered Data Pass
```javascript
// Use Set node before Execute Workflow
{
  "userId": "={{ $json.id }}",
  "email": "={{ $json.email }}"
  // Only pass what sub-workflow needs
}
```

**Benefits**:
- Reduced data transfer
- Clear sub-workflow interface
- Easier debugging

### 3. Parametrized Data
```javascript
// Pass execution parameters
{
  "mode": "once",
  "options": {
    "parameters": {
      "customParam": "={{ $json.specialValue }}"
    }
  }
}
```

Access in sub-workflow: `$execution.customData.parameters.customParam`

### 4. Expression-Based Transformation
```javascript
// Transform before passing
{
  "parameters": {
    "batchSize": 100,
    "processingMode": "={{ $json.urgency === 'high' ? 'priority' : 'standard' }}"
  }
}
```

---

## Error Handling Patterns

### 1. Continue on Error
```javascript
{
  "onError": "continueRegularOutput",
  "retryOnFail": true,
  "maxTries": 3,
  "waitBetweenTries": 5000
}
```

**Best Practice**: Always set error handling for sub-workflows.

### 2. Error Output Routing
```javascript
// In parent workflow
"Execute Workflow" → (error output) → "Error Handler Sub-workflow"
```

**Pattern**: Dedicated error handling sub-workflow.

### 3. Graceful Degradation
```javascript
// Check if sub-workflow succeeded
{{ $('Execute Workflow').item.json.success === true ?
   $('Execute Workflow').item.json.result :
   $('Fallback Data').item.json }}
```

---

## Common Patterns

### Pattern 1: Parent-Child Data Processing
```
Fetch Data → Execute Workflow (each) → Store Results
                ↓
         Process Single Item
         (Sub-workflow)
```

**Template**: `parent-child-data-processing.json`

**Use Case**: Batch processing with item-level logic

**Key Features**:
- Mode: "each"
- Wait: true
- Error handling per item

### Pattern 2: Error Handling Sub-workflow
```
API Call → (on success) → Continue
        → (on error) → Error Handler Sub-workflow
```

**Template**: `error-handling-subworkflow.json`

**Use Case**: Centralized error management

**Key Features**:
- Error output routing
- Retry logic
- Notification handling

### Pattern 3: Parallel Execution
```
Trigger → Execute Workflow 1 (async)
       → Execute Workflow 2 (async)
       → Execute Workflow 3 (async)
```

**Template**: `parallel-subworkflow-execution.json`

**Use Case**: Independent parallel tasks

**Key Features**:
- Wait: false
- No result merging needed
- Fast orchestration

### Pattern 4: Conditional Routing
```
Input → Switch/If → Execute Workflow A (condition 1)
                 → Execute Workflow B (condition 2)
                 → Execute Workflow C (else)
```

**Template**: `conditional-subworkflow-branching.json`

**Use Case**: Route to specialized workflows

**Key Features**:
- Switch node routing
- Multiple sub-workflow paths
- Result compilation

---

## Performance Considerations

### Execution Overhead
- Each sub-workflow call: ~100-500ms overhead
- Database queries: ~5-10ms per call
- Mode "each" with N items: N × (overhead + processing time)

### Optimization Tips

1. **Batch When Possible**
   ```javascript
   // ❌ Slow
   mode: "each"  // 100 items = 100 executions

   // ✅ Fast
   mode: "once"  // 100 items = 1 execution
   ```

2. **Minimize Data Transfer**
   ```javascript
   // ❌ Transfers entire object
   Execute Workflow → $json

   // ✅ Transfers only needed fields
   Set Node (filter fields) → Execute Workflow
   ```

3. **Use Async for Independent Tasks**
   ```javascript
   // Parallel execution
   waitForSubWorkflow: false
   ```

4. **Limit Nesting Depth**
   - Maximum recommended: 3-4 levels
   - Each level adds latency
   - Debugging becomes exponentially harder

### Performance Benchmarks
```
Single sub-workflow call: 100-500ms
Mode "once" with 100 items: ~500ms
Mode "each" with 100 items: ~50 seconds (100 × 500ms)
Async execution: <10ms (parent continues)
```

---

## Circular Reference Detection

### Problem
```
Workflow A → Execute Workflow B
Workflow B → Execute Workflow A  // ❌ Circular!
```

### Detection
The `validate_sub_workflow_chain` MCP tool detects:
- Direct circular references (A → A)
- Indirect circular references (A → B → C → A)

### Prevention
```javascript
// In your workflow design:
1. Document workflow dependencies
2. Use validate_sub_workflow_chain before deployment
3. Avoid dynamic workflow selection that could cause loops
4. Add circuit breakers (max depth checks)
```

### Tool Usage
```javascript
{
  "tool": "validate_sub_workflow_chain",
  "parameters": {
    "workflow": workflowJson,
    "checkDepth": true,
    "maxDepth": 10
  }
}
```

---

## Testing Sub-Workflows

### 1. Unit Testing Individual Sub-workflows
```
Test Sub-workflow Independently:
1. Use manual trigger
2. Provide sample input data
3. Verify output structure
4. Check error handling
```

### 2. Integration Testing Parent-Child
```
Test Parent with Sub-workflow:
1. Use test data in parent
2. Execute normally
3. Check data passing
4. Verify result handling
```

### 3. Mocking Sub-workflows
```
For testing parent without executing sub-workflow:
1. Use If node to check test mode
2. If test mode, use mock data node
3. If production, use Execute Workflow
```

---

## Migration and Deployment

### Development → Staging → Production

1. **Export Workflows**
   ```bash
   # Export parent and all sub-workflows
   curl -X GET http://localhost:5678/api/v1/workflows/123 > parent.json
   curl -X GET http://localhost:5678/api/v1/workflows/456 > sub1.json
   ```

2. **Update Workflow IDs**
   ```javascript
   // After importing to new environment
   // Update Execute Workflow nodes with new IDs
   {
     "workflowId": "new-id-in-target-environment"
   }
   ```

3. **Use Environment Variables**
   ```javascript
   // Instead of hard-coding IDs
   {
     "workflowId": "={{ $env.PROCESSING_WORKFLOW_ID }}"
   }
   ```

### Version Control Strategy
```
repository/
├── workflows/
│   ├── parent-order-processing.json
│   ├── sub-inventory-check.json
│   ├── sub-payment-processing.json
│   └── sub-shipping-calculation.json
├── .env.development
├── .env.staging
└── .env.production
```

---

## Troubleshooting

### Issue: Sub-workflow not executing
**Causes**:
- Invalid workflow ID
- Workflow inactive
- Permission issues

**Solution**:
```javascript
1. Check workflow exists: GET /api/v1/workflows/{id}
2. Verify workflow is active
3. Check credentials are available
4. Review execution history
```

### Issue: Data not passing correctly
**Causes**:
- Wrong execution mode
- Expression errors
- Data structure mismatch

**Solution**:
```javascript
1. Check mode ("once" vs "each")
2. Validate expressions with test data
3. Add Set node to filter/transform data
4. Use debug nodes to inspect data
```

### Issue: Performance degradation
**Causes**:
- Mode "each" with many items
- Synchronous wait with many sub-workflows
- Deep nesting

**Solution**:
```javascript
1. Switch to mode "once" if possible
2. Use waitForSubWorkflow: false for independent tasks
3. Flatten workflow structure
4. Add caching layer
```

### Issue: Circular reference errors
**Causes**:
- Workflow calls itself
- Indirect loop (A → B → A)

**Solution**:
```javascript
1. Use validate_sub_workflow_chain tool
2. Review workflow dependencies
3. Add depth checks
4. Redesign to avoid loops
```

---

## Best Practices Summary

### ✅ DO:
1. Use database source with workflow ID for stability
2. Set error handling on Execute Workflow nodes
3. Use mode "once" for batch processing
4. Filter data before passing to sub-workflow
5. Document sub-workflow dependencies
6. Validate workflows before deployment
7. Limit nesting to 3-4 levels
8. Use environment variables for workflow IDs
9. Test sub-workflows independently
10. Monitor sub-workflow execution times

### ❌ DON'T:
1. Use workflow names in production (use IDs)
2. Forget error handling
3. Use mode "each" without considering performance
4. Pass unnecessary data to sub-workflows
5. Create circular references
6. Nest more than 4 levels deep
7. Use async mode when you need results
8. Hard-code workflow IDs
9. Skip validation before deployment
10. Ignore execution metrics

---

## Examples

All examples available in: `templates/sub-workflows/`

1. `parent-child-data-processing.json` - Batch processing pattern
2. `error-handling-subworkflow.json` - Centralized error management
3. `parallel-subworkflow-execution.json` - Async parallel tasks
4. `conditional-subworkflow-branching.json` - Dynamic routing

---

## Additional Resources

- **n8n Documentation**: https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.executeworkflow/
- **MCP Tool**: `validate_sub_workflow_chain` - Pre-deployment validation
- **Node Validator**: Execute Workflow validation in enhanced-config-validator.ts
- **Sub-workflow Service**: `src/services/sub-workflow-validator.ts`

---

**Document Version**: 1.0
**Last Updated**: 2025-09-30
**Author**: n8n-MCP Team
