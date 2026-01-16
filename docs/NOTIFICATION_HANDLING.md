# JSON-RPC Notification Handling

## Overview

The n8n-MCP Worker now correctly handles JSON-RPC notifications as per the MCP specification. Notifications are JSON-RPC messages without an `id` field that don't expect a response.

## Problem Solved

When using Anthropic's Remote MCP API, after the server responds to an `initialize` request, Anthropic sends a `notifications/initialized` notification to confirm the client is ready. This notification:
- Has no `id` field (or `id: null`)
- Expects no response (fire-and-forget)
- Was being rejected with "Method not found" error

## JSON-RPC Message Types

### 1. Requests (have `id`, expect response)

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "initialize",
  "params": {
    "protocolVersion": "2024-11-05",
    "capabilities": {},
    "clientInfo": {"name": "client", "version": "1.0"}
  }
}
```

**Server Response:**
```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "protocolVersion": "2024-11-05",
    "capabilities": {"tools": {}},
    "serverInfo": {"name": "n8n-mcp-worker", "version": "2.14.12"}
  }
}
```

### 2. Notifications (no `id`, no response)

```json
{
  "jsonrpc": "2.0",
  "method": "notifications/initialized"
}
```

**Server Response:**
- HTTP 204 No Content (empty body)

## Supported Notifications

### `notifications/initialized`

Sent by client after receiving initialize response to confirm readiness.

**Request:**
```json
{
  "jsonrpc": "2.0",
  "method": "notifications/initialized"
}
```

**Response:**
- HTTP 204 No Content

### `notifications/cancelled`

Sent by client to cancel a pending request.

**Request:**
```json
{
  "jsonrpc": "2.0",
  "method": "notifications/cancelled",
  "params": {
    "requestId": "request-123",
    "reason": "User cancelled"
  }
}
```

**Response:**
- HTTP 204 No Content

### Unknown Notifications

Unknown notifications are logged and ignored gracefully.

**Request:**
```json
{
  "jsonrpc": "2.0",
  "method": "notifications/custom",
  "params": {"data": "value"}
}
```

**Response:**
- HTTP 204 No Content
- Server logs: "Unknown notification: notifications/custom"

## Implementation Details

### Detection Logic

A message is treated as a notification if:
1. The `id` field is missing (undefined)
2. OR the `id` field is explicitly `null`

```typescript
// Check if message is a notification
if (id === undefined || id === null) {
  return this.handleNotification(method, params);
}
```

### Response Handling

**For Notifications:**
- `handleNotification()` returns `null`
- HTTP handler returns 204 No Content
- SSE handler skips response writing

**For Requests:**
- Handler returns MCPResponse object
- HTTP handler returns JSON with appropriate status code
- SSE handler writes response as SSE event

### Code Changes

**mcp-handler.ts:**
```typescript
async handleRequest(request: MCPRequest): Promise<MCPResponse | null> {
  const { method, params, id } = request;

  // Handle notifications (no id field, no response expected)
  if (id === undefined || id === null) {
    return this.handleNotification(method, params);
  }

  // Handle requests...
}

private handleNotification(method: string, params: any): null {
  console.log(`Received notification: ${method}`);

  switch (method) {
    case 'notifications/initialized':
      console.log('Client initialized successfully');
      break;
    case 'notifications/cancelled':
      console.log('Request cancelled by client');
      break;
    default:
      console.log(`Unknown notification: ${method}`);
  }

  return null;
}
```

**index.ts (HTTP handler):**
```typescript
const response = await handler.handleRequest(body);

// If no response (notification), return 204 No Content
if (response === null) {
  return new Response(null, {
    status: 204,
    headers: corsHeaders,
  });
}

// Return regular response...
```

**index.ts (SSE handler):**
```typescript
const response = await handler.handleRequest(mcpRequest);

// Write SSE response only if there's a response (notifications return null)
if (response !== null) {
  await writer.write(encoder.encode(`data: ${JSON.stringify(response)}\n\n`));
}
```

## Testing

### Manual Testing

```bash
# Test notification handling
cd examples
./test-notification-handling.sh
```

### Test Cases

1. ✅ Initialize request (with id) → Returns JSON response
2. ✅ Initialized notification (no id) → Returns 204 No Content
3. ✅ Cancelled notification → Returns 204 No Content
4. ✅ Unknown notification → Returns 204 No Content (logged)
5. ✅ Request with id=null → Treated as notification (204)
6. ✅ Regular requests still work → Returns JSON response

### Example Test Requests

**Test Initialize (Request):**
```bash
curl -X POST https://mcp.fast-n8n.com/mcp \
  -H "Authorization: Bearer YOUR_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "initialize",
    "params": {
      "protocolVersion": "2024-11-05",
      "capabilities": {},
      "clientInfo": {"name": "test", "version": "1.0"}
    }
  }'

# Expected: 200 OK with JSON response
```

**Test Initialized (Notification):**
```bash
curl -v -X POST https://mcp.fast-n8n.com/mcp \
  -H "Authorization: Bearer YOUR_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "method": "notifications/initialized"
  }'

# Expected: 204 No Content with empty body
```

## Anthropic Integration Flow

When Anthropic connects to your MCP server:

1. **Anthropic → Server**: Initialize request
   ```json
   {"jsonrpc":"2.0","id":1,"method":"initialize",...}
   ```

2. **Server → Anthropic**: Initialize response
   ```json
   {"jsonrpc":"2.0","id":1,"result":{...}}
   ```

3. **Anthropic → Server**: Initialized notification ✅ **Now handled correctly**
   ```json
   {"jsonrpc":"2.0","method":"notifications/initialized"}
   ```

4. **Server → Anthropic**: 204 No Content (no body)

5. **Anthropic → Server**: Tool requests
   ```json
   {"jsonrpc":"2.0","id":2,"method":"tools/list"}
   ```

6. **Workflow continues normally**

## Compliance

This implementation follows:
- ✅ [JSON-RPC 2.0 Specification](https://www.jsonrpc.org/specification)
- ✅ [MCP Protocol Specification](https://spec.modelcontextprotocol.io/)
- ✅ Anthropic's Remote MCP API requirements

## Debugging

### Enable Notification Logging

Notifications are logged to console:

```
Received notification: notifications/initialized
Client initialized successfully
```

For Cloudflare Workers, view logs:
```bash
wrangler tail
```

### Common Issues

**Issue**: Notifications return errors
**Solution**: Ensure `id` field is omitted or set to `null`, not `undefined` string

**Issue**: Notifications expect responses
**Solution**: Client should not expect response for notifications (204 No Content)

**Issue**: Responses not received for requests
**Solution**: Ensure requests have valid `id` field (string or number, not null)

## Version History

- **v2.14.13** (2025-01-08): Added JSON-RPC notification handling
- **v2.14.12**: Previous version - notifications not supported

## References

- [JSON-RPC 2.0 Specification - Notifications](https://www.jsonrpc.org/specification#notification)
- [MCP Protocol - Notifications](https://spec.modelcontextprotocol.io/specification/2024-11-05/basic/lifecycle/#initialization-notification)
- [Anthropic MCP Integration](https://docs.anthropic.com/claude/docs/mcp)
