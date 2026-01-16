# Custom Domain Setup Guide: mcp.fast-n8n.com

This guide walks through connecting your GoDaddy domain `fast-n8n.com` to Cloudflare and setting up the subdomain `mcp.fast-n8n.com` for your n8n-MCP Worker.

---

## 📋 Prerequisites

- GoDaddy account with `fast-n8n.com` domain
- Cloudflare account (free tier)
- n8n-MCP Worker deployed: `https://n8n-mcp-worker.kaidhar.workers.dev`

---

## Phase 1: Add Domain to Cloudflare

### Step 1.1: Add Site to Cloudflare

1. Log in to [Cloudflare Dashboard](https://dash.cloudflare.com/)
2. Click **"Add a Site"** in the top navigation
3. Enter your domain: `fast-n8n.com`
4. Click **"Add site"**
5. Select the **Free** plan
6. Click **"Continue"**

Cloudflare will automatically scan your domain for existing DNS records from GoDaddy.

### Step 1.2: Review DNS Records

Cloudflare will import your existing DNS records. Review them to ensure all important records are captured:
- A records (website)
- CNAME records (subdomains)
- MX records (email)
- TXT records (verification, SPF, DKIM)

Click **"Continue"** once reviewed.

### Step 1.3: Get Cloudflare Nameservers

Cloudflare will show you two nameservers to use. They look like:
```
bob.ns.cloudflare.com
mary.ns.cloudflare.com
```

**Keep this page open** - you'll need these nameservers for the next step.

### Step 1.4: Update Nameservers in GoDaddy

1. Open a new tab and go to [GoDaddy Domain Portfolio](https://account.godaddy.com/products)
2. Find `fast-n8n.com` and click the three dots (⋯) → **"Manage DNS"**
3. Scroll down to **"Nameservers"** section

dig fast-n8n.com NS +short
# Should show Cloudflare nameservers
```

---

## Phase 2: Setup Custom Domain for Worker

Once your domain shows **"Active"** status in Cloudflare (you'll receive an email), proceed with setting up the custom domain.

### Option A: Custom Domains (Recommended)

**Via Cloudflare Dashboard:**

1. Go to [Cloudflare Dashboard](https://dash.cloudflare.com/)
2. Select `fast-n8n.com` from your sites
3. Go to **Workers & Pages** in the left sidebar
4. Click on `n8n-mcp-worker`
5. Go to **Triggers** tab
6. Scroll to **"Custom Domains"** section
7. Click **"Add Custom Domain"**
8. Enter: `mcp.fast-n8n.com`
9. Click **"Add Custom Domain"**

Cloudflare will automatically:
- ✅ Create DNS A record for `mcp.fast-n8n.com`
- ✅ Issue SSL certificate
- ✅ Enable HTTPS
- ✅ Route all traffic to your Worker

This usually takes 1-2 minutes to complete.

### Option B: Manual Setup (Alternative)

**If you prefer manual DNS configuration:**

1. **Add DNS Record:**
   - Go to **DNS** → **Records**
   - Click **"Add record"**
   - Type: `A`
   - Name: `mcp`
   - IPv4 address: `192.0.2.1` (dummy IP)
   - Proxy status: **Proxied** (orange cloud icon)
   - Click **"Save"**

2. **Add Worker Route:**
   - Go to **Workers & Pages** → `n8n-mcp-worker`
   - Click **Triggers** tab
   - Scroll to **"Routes"** section
   - Click **"Add route"**
   - Route: `mcp.fast-n8n.com/*`
   - Zone: Select `fast-n8n.com`
   - Click **"Add route"**

---

## Phase 3: Update Claude Desktop Configuration

Once the custom domain is active, update your Claude Desktop config.

**Config File Location:**
- **macOS**: `~/Library/Application Support/Claude/claude_desktop_config.json`
- **Windows**: `%APPDATA%\Claude\claude_desktop_config.json`
- **Linux**: `~/.config/Claude/claude_desktop_config.json`

**Update Configuration:**

```json
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "https://mcp.fast-n8n.com/mcp",
      "transport": "http",
      "headers": {
        "Authorization": "Bearer Sweety-1990"
      }
    }
  }
}
```

**Restart Claude Desktop** to apply changes.

---

## Phase 4: Test & Verify

### Test 1: Health Endpoint (Public)

```bash
curl https://mcp.fast-n8n.com/health
```

**Expected Response:**
```json
{
  "status": "healthy",
  "service": "n8n-mcp-worker",
  "version": "2.14.12",
  "timestamp": "2025-10-03T18:00:00.000Z"
}
```

### Test 2: MCP Endpoint (Authenticated)

```bash
curl -X POST https://mcp.fast-n8n.com/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer Sweety-1990" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","clientInfo":{"name":"test","version":"1.0"}}}'
```

**Expected Response:**
```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "protocolVersion": "2024-11-05",
    "capabilities": {
      "tools": {}
    },
    "serverInfo": {
      "name": "n8n-mcp-worker",
      "version": "2.14.12"
    }
  }
}
```

### Test 3: Database Query

```bash
curl -X POST https://mcp.fast-n8n.com/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer Sweety-1990" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"get_database_statistics","arguments":{}}}'
```

**Expected Response:**
```json
{
  "jsonrpc": "2.0",
  "id": 2,
  "result": {
    "content": [
      {
        "type": "text",
        "text": "{\n  \"nodes\": {\n    \"total\": 524\n  },\n  \"database\": {\n    \"type\": \"Cloudflare D1\",\n    \"status\": \"operational\"\n  }\n}"
      }
    ]
  }
}
```

### Test 4: Search Nodes

```bash
curl -X POST https://mcp.fast-n8n.com/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer Sweety-1990" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"search_nodes","arguments":{"query":"slack","limit":3}}}'
```

---

## ✅ Success Checklist

- [ ] Domain added to Cloudflare
- [ ] Nameservers updated in GoDaddy
- [ ] Domain status shows "Active" in Cloudflare
- [ ] Custom domain `mcp.fast-n8n.com` added to Worker
- [ ] SSL certificate issued (HTTPS working)
- [ ] Health endpoint responding
- [ ] MCP initialize working
- [ ] Database queries working
- [ ] Claude Desktop config updated
- [ ] MCP tools accessible in Claude Desktop

---

## 🐛 Troubleshooting

### Domain Not Active After 48 Hours

**Check nameservers:**
```bash
dig fast-n8n.com NS +short
```

Should show Cloudflare nameservers. If not, verify GoDaddy nameserver settings.

### Custom Domain SSL Error

Wait 1-2 minutes after adding custom domain. Cloudflare needs time to issue certificate.

If error persists:
1. Remove custom domain
2. Wait 5 minutes
3. Re-add custom domain

### "Unauthorized" Error

Verify API key in Claude Desktop config matches: `Sweety-1990`

Check Authorization header format: `Bearer Sweety-1990`

### DNS Not Resolving

**Check DNS propagation:**
```bash
# Check A record
dig mcp.fast-n8n.com A +short

# Check from different DNS servers
dig @8.8.8.8 mcp.fast-n8n.com A +short
dig @1.1.1.1 mcp.fast-n8n.com A +short
```

**Clear DNS cache:**
- **macOS**: `sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder`
- **Windows**: `ipconfig /flushdns`
- **Linux**: `sudo systemd-resolve --flush-caches`

### Worker Not Responding

**Check Worker status:**
```bash
wrangler deployments list
```

**Check Worker logs:**
```bash
wrangler tail
```

Make a test request and watch for errors in logs.

---

## 📊 Benefits of Custom Domain

✅ **Professional**: `mcp.fast-n8n.com` vs `n8n-mcp-worker.kaidhar.workers.dev`
✅ **Brandable**: Your own domain name
✅ **Portable**: Can move to different hosting without changing URLs
✅ **SSL Included**: Automatic HTTPS with Cloudflare certificate
✅ **Global CDN**: Cloudflare's edge network for fast responses
✅ **DDoS Protection**: Built-in with Cloudflare proxy

---

## 🔒 Important Notes

### Domain Ownership
- Domain **stays registered with GoDaddy**
- Only **DNS management** moves to Cloudflare
- Domain renewals continue through GoDaddy
- You can transfer registrar to Cloudflare later if desired

### Email Considerations
- Existing email (MX records) will continue working
- Cloudflare imports MX records automatically
- Verify email settings after DNS migration

### Existing Services
- Website/apps on `fast-n8n.com` remain operational
- DNS records are preserved during migration
- No downtime expected

---

## 💰 Costs

**Cloudflare Free Plan:**
- ✅ DNS management
- ✅ SSL certificates
- ✅ DDoS protection
- ✅ Custom domains for Workers
- ✅ 100,000 Worker requests/day

**Total Additional Cost: $0.00**

---

## 📚 Additional Resources

- [Cloudflare Custom Domains Documentation](https://developers.cloudflare.com/workers/configuration/routing/custom-domains/)
- [Cloudflare DNS Setup](https://developers.cloudflare.com/dns/zone-setups/full-setup/)
- [GoDaddy Nameserver Changes](https://www.godaddy.com/help/edit-my-domain-nameservers-664)

---

**Status**: Ready for implementation
**Estimated Time**: 15-20 minutes (plus DNS propagation wait)
**Difficulty**: Easy
