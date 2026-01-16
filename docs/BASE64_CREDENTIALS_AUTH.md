# Base64 Credentials Authentication

## Overview

The n8n-MCP Cloudflare Worker now supports two authentication formats:

1. **Simple API Key**: Traditional Bearer token with just the MCP API key
2. **Base64 Credentials**: Combined credentials including MCP API key, n8n URL, and n8n API key

This enhancement enables seamless integration with Anthropic's Remote MCP API, which only allows a single `Authorization` header.

## Problem Solved

When using Anthropic's Remote MCP API:
- Anthropic sends: `Authorization: Bearer <token>`
- Previously, the Worker only validated this as a simple API key
- n8n credentials had to be passed separately via custom headers (`x-n8n-api-url`, `x-n8n-api-key`)
- Anthropic's API doesn't support custom headers, making n8n integration impossible

## Solution

The Worker now accepts a base64-encoded JSON object in the Bearer token containing all credentials:

```json
{
  "mcpApiKey": "your-mcp-api-key",
  "n8nApiUrl": "https://your-n8n-instance.com",
  "n8nApiKey": "your-n8n-api-key"
}
```

## Authentication Flow

1. Worker receives `Authorization: Bearer <token>`
2. Attempts to decode token as base64
3. If successful and contains required fields:
   - Validates `mcpApiKey` against `MCP_API_KEY` environment variable
   - Extracts `n8nApiUrl` and `n8nApiKey` for workflow operations
   - Returns credentials in `AuthResult`
4. If not base64 or missing fields:
   - Falls back to treating token as simple API key
   - Validates against `MCP_API_KEY` environment variable

## Usage

### Creating Base64 Token

**Bash:**
```bash
echo -n '{"mcpApiKey":"YOUR_KEY","n8nApiUrl":"https://your-n8n.com","n8nApiKey":"YOUR_N8N_KEY"}' | base64 -w 0
```

**Node.js:**
```javascript
const credentials = {
  mcpApiKey: 'YOUR_KEY',
  n8nApiUrl: 'https://your-n8n.com',
  n8nApiKey: 'YOUR_N8N_KEY'
};
const token = Buffer.from(JSON.stringify(credentials)).toString('base64');
```

**Python:**
```python
import base64
import json

credentials = {
    'mcpApiKey': 'YOUR_KEY',
    'n8nApiUrl': 'https://your-n8n.com',
    'n8nApiKey': 'YOUR_N8N_KEY'
}
token = base64.b64encode(json.dumps(credentials).encode()).decode()
```

### Claude Desktop Configuration

```json
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "https://your-worker.workers.dev/mcp",
      "transport": "http",
      "headers": {
        "Authorization": "Bearer eyJtY3BBcGlLZXkiOiJZT1VSX0tFWSIsIm44bkFwaVVybCI6Imh0dHBzOi8veW91ci1uOG4uY29tIiwibjhuQXBpS2V5IjoiWU9VUl9OOE5fS0VZIn0="
      }
    }
  }
}
```

### Anthropic Remote MCP API

```typescript
const response = await fetch('https://api.anthropic.com/v1/messages', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'x-api-key': 'YOUR_ANTHROPIC_KEY',
  },
  body: JSON.stringify({
    model: 'claude-3-5-sonnet-20241022',
    mcp_servers: [{
      url: 'https://your-worker.workers.dev/mcp',
      transport: 'http',
      headers: {
        Authorization: `Bearer ${base64Token}`
      }
    }],
    messages: [...]
  })
});
```

## Backward Compatibility

The implementation is fully backward compatible:

1. **Simple API Key** continues to work as before
2. **Custom Headers** (`x-n8n-api-url`, `x-n8n-api-key`) still supported
3. **Priority Order**:
   - Base64 credentials (highest priority)
   - Custom headers
   - Environment variables (lowest priority)

## Security Considerations

### ✅ Secure Practices

- **Transport Encryption**: Always use HTTPS/WSS
- **Token Rotation**: Rotate credentials regularly
- **Environment Secrets**: Use Wrangler secrets for API keys
- **Rate Limiting**: Implemented via Cloudflare KV

### ⚠️ Security Notes

- Base64 is **encoding, not encryption**
- Credentials are visible if token is decoded
- Use HTTPS to prevent token interception
- Store tokens securely (never in code/logs)

## Implementation Details

### Modified Files

1. **`src/worker/auth.ts`**
   - Updated `AuthResult` interface to include optional `credentials` field
   - Enhanced `authenticateRequest()` to decode and validate base64 tokens
   - Falls back to simple API key validation if base64 decode fails

2. **`src/worker/index.ts`**
   - Updated `handleMCPRequest()` to accept `AuthResult` parameter
   - Updated `handleSSEConnection()` to use unified auth logic
   - Credentials priority: base64 > headers > environment

3. **`docs/CLOUDFLARE_DEPLOYMENT.md`**
   - Added documentation for both authentication methods
   - Included examples for creating base64 tokens

### Code Changes

**auth.ts - New Interface:**
```typescript
export interface AuthResult {
  authenticated: boolean;
  error?: string;
  clientId?: string;
  rateLimit?: { remaining: number; resetAt: number; };
  credentials?: {
    mcpApiKey: string;
    n8nApiUrl: string;
    n8nApiKey: string;
  };
}
```

**auth.ts - Base64 Decoding:**
```typescript
// Try to decode as base64 JSON credentials first
try {
  const decoded = atob(token);
  const credentials = JSON.parse(decoded);

  if (credentials.mcpApiKey && credentials.n8nApiUrl && credentials.n8nApiKey) {
    // Validate and return with credentials
    return {
      authenticated: true,
      clientId: generateClientId(credentials.mcpApiKey),
      credentials: {
        mcpApiKey: credentials.mcpApiKey,
        n8nApiUrl: credentials.n8nApiUrl,
        n8nApiKey: credentials.n8nApiKey,
      },
      rateLimit: { ... }
    };
  }
} catch (e) {
  // Not base64 or not JSON - fall back to simple API key
}
```

**index.ts - Credentials Priority:**
```typescript
// Extract n8n credentials - prioritize from auth result
const n8nApiUrl = authResult.credentials?.n8nApiUrl ||
                  request.headers.get('x-n8n-api-url') ||
                  env.N8N_API_URL;
const n8nApiKey = authResult.credentials?.n8nApiKey ||
                  request.headers.get('x-n8n-api-key') ||
                  env.N8N_API_TOKEN;
```

## Testing

### Unit Tests

Run the test script:
```bash
cd examples
./test-base64-auth.sh
```

### Manual Testing

**Test Simple API Key:**
```bash
curl -X POST https://your-worker.workers.dev/mcp \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```

**Test Base64 Credentials:**
```bash
TOKEN=$(echo -n '{"mcpApiKey":"YOUR_KEY","n8nApiUrl":"https://n8n.com","n8nApiKey":"N8N_KEY"}' | base64 -w 0)

curl -X POST https://your-worker.workers.dev/mcp \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'
```

## Example Workflows

### 1. Direct Worker Usage
```bash
# Create token
TOKEN=$(echo -n '{"mcpApiKey":"test","n8nApiUrl":"https://n8n.example.com","n8nApiKey":"api123"}' | base64 -w 0)

# Use in request
curl -X POST https://mcp.example.com/mcp \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"get_node_info","arguments":{"nodeType":"n8n-nodes-base.httpRequest"}},"id":1}'
```

### 2. Claude Desktop
```json
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "https://mcp.example.com/mcp",
      "transport": "http",
      "headers": {
        "Authorization": "Bearer <your-base64-token>"
      }
    }
  }
}
```

### 3. Anthropic API
```typescript
const credentials = {
  mcpApiKey: process.env.MCP_API_KEY,
  n8nApiUrl: process.env.N8N_API_URL,
  n8nApiKey: process.env.N8N_API_KEY
};

const token = Buffer.from(JSON.stringify(credentials)).toString('base64');

await anthropic.messages.create({
  model: 'claude-3-5-sonnet-20241022',
  mcp_servers: [{
    url: 'https://mcp.example.com/mcp',
    transport: 'http',
    headers: { Authorization: `Bearer ${token}` }
  }],
  messages: [{ role: 'user', content: 'List n8n nodes' }]
});
```

## Troubleshooting

### Token Not Recognized

**Problem**: Authentication fails with base64 token

**Solutions**:
1. Verify token is properly base64-encoded
2. Check JSON structure has all three required fields
3. Ensure no extra whitespace in JSON before encoding
4. Validate `mcpApiKey` matches Cloudflare secret

### Invalid Credentials

**Problem**: Authentication succeeds but n8n operations fail

**Solutions**:
1. Verify `n8nApiUrl` is accessible from Worker
2. Check `n8nApiKey` is valid and not expired
3. Ensure n8n instance allows API access
4. Test credentials directly against n8n API

### Rate Limiting

**Problem**: Getting rate limit errors

**Solutions**:
1. Check rate limit headers in response
2. Implement exponential backoff
3. Contact admin to increase limits
4. Use connection pooling for multiple requests

## Migration Guide

### From Custom Headers to Base64

**Before:**
```json
{
  "url": "https://mcp.example.com/mcp",
  "headers": {
    "Authorization": "Bearer YOUR_MCP_KEY",
    "x-n8n-api-url": "https://n8n.example.com",
    "x-n8n-api-key": "YOUR_N8N_KEY"
  }
}
```

**After:**
```bash
# Create token
TOKEN=$(echo -n '{
  "mcpApiKey":"YOUR_MCP_KEY",
  "n8nApiUrl":"https://n8n.example.com",
  "n8nApiKey":"YOUR_N8N_KEY"
}' | base64 -w 0)
```

```json
{
  "url": "https://mcp.example.com/mcp",
  "headers": {
    "Authorization": "Bearer <base64-token>"
  }
}
```

## References

- [Cloudflare Workers Documentation](https://developers.cloudflare.com/workers/)
- [MCP Protocol Specification](https://spec.modelcontextprotocol.io/)
- [Anthropic Remote MCP API](https://docs.anthropic.com/claude/docs/mcp)
- [n8n API Documentation](https://docs.n8n.io/api/)

## Version History

- **v2.14.13** (2025-01-07): Added base64 credentials authentication
- **v2.14.12**: Previous version with simple API key only
