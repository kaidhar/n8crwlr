#!/bin/bash
# Cloudflare D1 Import Script
# Generated: 2025-10-03T05:06:13.071Z

set -e

DB_NAME="n8n-mcp-db"

echo "🚀 Importing data to Cloudflare D1..."
echo ""

# Check if database exists
if ! wrangler d1 list | grep -q "$DB_NAME"; then
  echo "❌ Database '$DB_NAME' not found!"
  echo "Create it first: wrangler d1 create $DB_NAME"
  exit 1
fi

# Apply schema (already applied - skipping)
# echo "📋 Applying schema..."
# wrangler d1 execute $DB_NAME --remote --file=src/database/schema.sql

# Import nodes (split files)
echo "📦 Importing 525 nodes from 525 files..."
for i in $(seq -f "%02g" 1 525); do
  echo "  Importing nodes file $i/525..."
  wrangler d1 execute $DB_NAME --remote --file=data/d1-migration/import-nodes-$i.sql
done

# Import templates (split files)
if [ 57 -gt 0 ]; then
  echo "📦 Importing 57 templates from 57 files..."
  for i in $(seq -f "%02g" 1 57); do
    echo "  Importing templates file $i/57..."
    wrangler d1 execute $DB_NAME --remote --file=data/d1-migration/import-templates-$i.sql
  done
fi

# Verify import
echo ""
echo "✅ Import complete! Verifying..."
echo ""
wrangler d1 execute $DB_NAME --remote --command "SELECT COUNT(*) as node_count FROM nodes"
wrangler d1 execute $DB_NAME --remote --command "SELECT COUNT(*) as template_count FROM templates"

echo ""
echo "🎉 Migration successful!"
