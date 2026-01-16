# Cloudflare Worker Deployment Guide

Deploy n8n-MCP as a Cloudflare Worker for global HTTPS access.

## 📋 Prerequisites

- Cloudflare account (free tier works)
- Node.js 18+ installed
- Wrangler CLI installed: `npm install -g wrangler`
- n8n-MCP project cloned locally

## 🚀 Quick Start

### 1. Install Dependencies

```bash
npm install
```

### 2. Login to Cloudflare

```bash
wrangler login
```

This opens your browser to authenticate with Cloudflare.

### 3. Create D1 Database

```bash
# Create database
wrangler d1 create n8n-mcp-db

# Copy the database_id from output and update wrangler.toml
```

**Example output:**
```
✅ Successfully created DB 'n8n-mcp-db'

[[d1_databases]]
binding = "DB"
database_name = "n8n-mcp-db"
database_id = "abc123-def456-ghi789"  # Copy this ID
```

### 4. Update wrangler.toml

Open `wrangler.toml` and update:

```toml
# Add your Cloudflare account ID
account_id = "your-account-id-here"

# Add D1 database ID from step 3
[[d1_databases]]
binding = "DB"
database_name = "n8n-mcp-db"
database_id = "abc123-def456-ghi789"  # Paste here
```

Find your account ID at: https://dash.cloudflare.com/ → Workers & Pages → Overview

### 5. Initialize D1 Database Schema

```bash
# Apply schema to D1
wrangler d1 execute n8n-mcp-db --file=src/database/schema.sql
```

### 6. Migrate Node Data to D1

```bash
# Build project first
npm run build

# Run migration script to export data
npm run migrate:d1

# This will generate:
# - data/d1-migration/import-nodes.sql (node data)
# - data/d1-migration/import-templates.sql (template data)
# - data/d1-migration/import-to-d1.sh (automated import script)
```

**Option A: Automated Import (Recommended)**

```bash
# Run the generated import script
./data/d1-migration/import-to-d1.sh
```

**Option B: Manual Import**

```bash
# Import nodes
wrangler d1 execute n8n-mcp-db --file=data/d1-migration/import-nodes.sql

# Import templates (if available)
wrangler d1 execute n8n-mcp-db --file=data/d1-migration/import-templates.sql

# Verify import
wrangler d1 execute n8n-mcp-db --command "SELECT COUNT(*) FROM nodes"
```

### 7. Set API Key (Secret)

```bash
# Set MCP API key for authentication
wrangler secret put MCP_API_KEY
# Enter your API key when prompted (generate a secure random string)
```

### 8. Deploy Worker

```bash
# Deploy to Cloudflare
wrangler deploy

# Or deploy to specific environment
wrangler deploy --env production
```

**Expected output:**
```
✅ Successfully deployed n8n-mcp-worker
   https://n8n-mcp-worker.your-subdomain.workers.dev
```

### 9. Test Deployment

```bash
# Health check
curl https://n8n-mcp-worker.your-subdomain.workers.dev/health

# Test MCP endpoint (requires API key)
curl -X POST https://n8n-mcp-worker.your-subdomain.workers.dev/mcp \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"list_tools","id":1}'
```

---

## 🔧 Configuration

### Environment Variables

Set secrets via Wrangler CLI (never commit these):

```bash
# Required
wrangler secret put MCP_API_KEY

# Optional - for n8n instance integration
wrangler secret put N8N_API_URL
wrangler secret put N8N_API_TOKEN
```

### KV Namespace for Rate Limiting (Optional)

```bash
# Create KV namespace
wrangler kv:namespace create RATE_LIMIT

# Add to wrangler.toml
[[kv_namespaces]]
binding = "RATE_LIMIT"
id = "your-kv-namespace-id"
```

---

## 🌍 Custom Domain Setup

### Option 1: Workers Route

1. Go to Cloudflare Dashboard → DNS
2. Add A record: `mcp` → `192.0.2.1` (dummy IP)
3. Go to Workers & Pages → your worker → Settings → Triggers
4. Add Route: `mcp.yourdomain.com/*`

### Option 2: Cloudflare Tunnel

More secure option for local-to-global access:

```bash
# Install cloudflared
npm install -g cloudflared

# Login to Cloudflare
cloudflared tunnel login

# Create tunnel
cloudflared tunnel create n8n-mcp

# Configure tunnel
cloudflared tunnel route dns n8n-mcp mcp.yourdomain.com

# Create config file: ~/.cloudflared/config.yml
tunnel: n8n-mcp-tunnel-id
credentials-file: /path/to/credentials.json

ingress:
  - hostname: mcp.yourdomain.com
    service: https://n8n-mcp-worker.your-subdomain.workers.dev
  - service: http_status:404

# Run tunnel
cloudflared tunnel run n8n-mcp
```

---

## 🔌 Claude Desktop Integration

### Option 1: Simple API Key Authentication

Update `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "https://mcp.yourdomain.com",
      "transport": "http",
      "headers": {
        "Authorization": "Bearer YOUR_MCP_API_KEY"
      }
    }
  }
}
```

Or use the Workers URL directly:

```json
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "https://n8n-mcp-worker.your-subdomain.workers.dev/mcp",
      "transport": "http",
      "headers": {
        "Authorization": "Bearer YOUR_MCP_API_KEY"
      }
    }
  }
}
```

### Option 2: Combined Credentials (Anthropic API)

When using Anthropic's Remote MCP API, you can pass all credentials in a single base64-encoded token:

```json
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "https://mcp.yourdomain.com",
      "transport": "http",
      "headers": {
        "Authorization": "Bearer <base64-encoded-credentials>"
      }
    }
  }
}
```

To create the base64-encoded token:

```bash
# Create credentials JSON
cat > credentials.json << EOF
{
  "mcpApiKey": "YOUR_MCP_API_KEY",
  "n8nApiUrl": "https://your-n8n-instance.com",
  "n8nApiKey": "YOUR_N8N_API_KEY"
}
EOF

# Encode to base64
base64 -w 0 credentials.json

# Or in one line:
echo -n '{"mcpApiKey":"YOUR_MCP_API_KEY","n8nApiUrl":"https://your-n8n.com","n8nApiKey":"YOUR_N8N_KEY"}' | base64 -w 0
```

This format allows the Worker to automatically extract both MCP authentication and n8n API credentials from a single header, which is required when using Anthropic's Remote MCP API that only supports a single `Authorization` header.

### WebSocket Support (Streaming)

For real-time streaming MCP communication, use WebSocket transport:

```json
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "wss://n8n-mcp-worker.your-subdomain.workers.dev",
      "transport": "websocket",
      "auth": {
        "type": "token",
        "token": "YOUR_MCP_API_KEY"
      }
    }
  }
}
```

**WebSocket Features:**
- ✅ Real-time bidirectional communication
- ✅ Streaming responses for large data
- ✅ Lower latency than HTTP polling
- ✅ Persistent connection with automatic reconnection
- ✅ Session management with authentication handshake

**Authentication Flow:**
1. Client connects to WebSocket endpoint
2. Server sends welcome message with session ID
3. Client sends auth message: `{"type":"auth","token":"YOUR_API_KEY"}`
4. Server validates and responds with auth_success
5. Client can now send MCP protocol messages

---

## 📊 Monitoring

### View Logs

```bash
# Tail live logs
wrangler tail

# View logs in dashboard
# https://dash.cloudflare.com/ → Workers & Pages → your-worker → Logs
```

### Check Database

```bash
# Query D1 database
wrangler d1 execute n8n-mcp-db --command "SELECT COUNT(*) FROM nodes"

# Export data
wrangler d1 export n8n-mcp-db --output backup.sql
```

### Metrics

View in Cloudflare Dashboard:
- Requests per second
- CPU time usage
- Error rate
- D1 read/write operations

---

## 🔄 Updates and Maintenance

### Deploy New Version

```bash
# Pull latest changes
git pull

# Install dependencies
npm install

# Build
npm run build

# Deploy
wrangler deploy
```

### Update Database Schema

```bash
# Apply new schema
wrangler d1 execute n8n-mcp-db --file=src/database/schema-update.sql
```

### Rollback Deployment

```bash
# List deployments
wrangler deployments list

# Rollback to previous version
wrangler rollback --message "Rolling back"
```

---

## 💰 Costs & Limits

### Free Tier (Workers)
- ✅ 100,000 requests/day
- ✅ 10ms CPU time per request
- ✅ 128MB memory
- ✅ 1000 Workers

### Free Tier (D1)
- ✅ 5GB storage
- ✅ 5M reads/day
- ✅ 100K writes/day
- ✅ First 25 databases free

**Note**: n8n-MCP typically uses:
- ~12MB storage (525 nodes)
- ~1,000 reads/day (typical usage)
- ~10 writes/day (template updates)

**Result**: Should run entirely on free tier! 🎉

---

## 🐛 Troubleshooting

### "Database not found" error

```bash
# Verify D1 database exists
wrangler d1 list

# Re-create if needed
wrangler d1 create n8n-mcp-db
```

### "Unauthorized" errors

```bash
# Verify API key is set
wrangler secret list

# Reset if needed
wrangler secret put MCP_API_KEY
```

### Build errors

```bash
# Clean build
rm -rf dist node_modules
npm install
npm run build
```

### High CPU usage

Check logs for slow queries:

```bash
wrangler tail --format pretty
```

Optimize D1 queries or add indexes.

---

## 📚 Additional Resources

- [Cloudflare Workers Docs](https://developers.cloudflare.com/workers/)
- [D1 Database Docs](https://developers.cloudflare.com/d1/)
- [Wrangler CLI Docs](https://developers.cloudflare.com/workers/wrangler/)
- [n8n-MCP Repository](https://github.com/czlonkowski/n8n-mcp)

---

## 🆘 Support

- **Issues**: https://github.com/czlonkowski/n8n-mcp/issues
- **Discussions**: https://github.com/czlonkowski/n8n-mcp/discussions
- **Discord**: [n8n Community](https://discord.gg/n8n)

---

**Status**: ✅ Phase 6 Complete - Deployed at https://n8n-mcp-worker.kaidhar.workers.dev

## 🎉 Current Deployment Status

- **Worker URL**: https://n8n-mcp-worker.kaidhar.workers.dev
- **Database**: n8n-mcp-db (D1) with 524 nodes, 57 templates
- **Region**: APAC
- **Size**: 11.6 MB database, 49.93 KiB worker bundle
- **Status**: ✅ All tests passing

### Quick Test

```bash
# Health check
curl https://n8n-mcp-worker.kaidhar.workers.dev/health

# Test MCP protocol (no API key required in development mode)
curl -X POST https://n8n-mcp-worker.kaidhar.workers.dev/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer test-token" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"get_database_statistics","arguments":{}}}'
```
