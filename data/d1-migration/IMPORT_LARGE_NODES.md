# Importing Large Nodes to Cloudflare D1

## Problem
17 nodes with large `properties_schema` (>100KB) failed to import via `wrangler d1 execute` due to CLI size limits.

## Solution: Temporary Worker Importer

We've created a temporary Cloudflare Worker that uses D1 bindings directly, bypassing CLI size limits.

### Files Created
- `worker-importer.ts` - Temporary Worker with POST /import endpoint
- `wrangler.importer.toml` - Worker configuration
- `scripts/export-large-nodes.ts` - Export large nodes to JSON (✅ DONE - 63 nodes exported)
- `scripts/import-via-worker.ts` - Import nodes via Worker HTTP API
- `data/large-nodes-json/` - 63 JSON files with node data

## Step-by-Step Instructions

### Step 1: Deploy Temporary Importer Worker

```bash
# Deploy the importer worker
wrangler deploy --config wrangler.importer.toml
```

**Output:** You'll get a URL like:
```
https://n8n-mcp-importer.YOUR-SUBDOMAIN.workers.dev
```

### Step 2: Test the Worker

```bash
# Check worker status
curl https://n8n-mcp-importer.YOUR-SUBDOMAIN.workers.dev/
```

**Expected Response:**
```json
{
  "status": "ready",
  "currentNodes": 508,
  "pendingImports": [...],
  "endpoints": {
    "status": "GET /",
    "import": "POST /import"
  }
}
```

### Step 3: Import Large Nodes

```bash
# Set your worker URL
export WORKER_URL=https://n8n-mcp-importer.YOUR-SUBDOMAIN.workers.dev

# Run import script
npx tsx scripts/import-via-worker.ts
```

**Expected Output:**
```
🚀 Importing large nodes via Worker...

Found 63 large nodes to import

  [1/63] Notion (758KB)
    ✓ Imported
  [2/63] Zoho CRM (360KB)
    ✓ Imported
  ...

📊 Summary:
  Imported: 63
  Failed: 0

✅ Import complete!
```

### Step 4: Verify Import

```bash
# Check node count in D1
wrangler d1 execute n8n-mcp-db --remote --command "SELECT COUNT(*) FROM nodes"
```

**Expected:** 508 + 63 = **571 nodes**

### Step 5: Clean Up

```bash
# Delete the temporary importer worker
wrangler delete n8n-mcp-importer
```

## Current Status

✅ **Completed:**
- 508 nodes imported via wrangler CLI
- 57 templates imported
- 63 large nodes exported to JSON

⏳ **Pending:**
- Deploy importer worker
- Import 63 large nodes
- Verify final count: 571 nodes

## Large Nodes List

The 63 large nodes include popular integrations:
1. **Notion** (758KB) - Largest node
2. **Zoho CRM** (360KB)
3. **uProc** (272KB)
4. **HubSpot** (258KB)
5. **Microsoft Outlook** (259KB)
6. **Freshworks CRM** (236KB)
7. **Salesforce** (206KB)
8. **Slack** (125KB)
9. **Google Sheets** (61KB)
... and 54 more

Full list: `data/large-nodes-json/large-nodes-list.json`

## Alternative: Skip Large Nodes

If you prefer to skip the 63 large nodes and proceed with 508 nodes:

```bash
# Current D1 database is functional with 508 nodes
# You can deploy the main Worker now and import large nodes later
```

**Note:** The 63 large nodes include important integrations (Notion, Slack, Salesforce, etc.), so importing them is recommended for full functionality.

## Troubleshooting

### Worker deployment fails
```bash
# Check account_id and database_id in wrangler.importer.toml
wrangler whoami
```

### Import script can't find JSON files
```bash
# Re-export large nodes
npm run build
npx tsx scripts/export-large-nodes.ts
```

### Worker returns errors
```bash
# Check D1 binding
wrangler d1 list

# Check worker logs
wrangler tail n8n-mcp-importer
```

## Cost Estimate

- Worker invocations: 63 requests (FREE - well within limits)
- D1 writes: 63 rows (~0.002MB, FREE tier)
- Worker deployment: FREE
- Total cost: **$0.00**

## Timeline

- Deploy worker: 1 minute
- Import 63 nodes: ~2-3 minutes (100ms delay between requests)
- Total: ~5 minutes

---

**Next Step:** Deploy the temporary importer worker to complete the migration! 🚀
