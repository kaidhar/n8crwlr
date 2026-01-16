#!/bin/bash
# Cloudflare D1 Import Script (Safe Mode - Skip Large Files)
# Generated: 2025-10-03

set -e

DB_NAME="n8n-mcp-db"
MAX_SIZE_KB=100

echo "🚀 Importing data to Cloudflare D1 (safe mode)..."
echo "⚠️  Skipping files larger than ${MAX_SIZE_KB}KB"
echo ""

# Check if database exists
if ! wrangler d1 list | grep -q "$DB_NAME"; then
  echo "❌ Database '$DB_NAME' not found!"
  echo "Create it first: wrangler d1 create $DB_NAME"
  exit 1
fi

# Track skipped files
SKIPPED_NODES=()
IMPORTED_NODES=0
SKIPPED_TEMPLATES=()
IMPORTED_TEMPLATES=0

# Import nodes (skip large files)
echo "📦 Importing nodes..."
for i in $(seq -f "%02g" 1 525); do
  FILE="data/d1-migration/import-nodes-$i.sql"
  SIZE_KB=$(du -k "$FILE" | cut -f1)

  if [ "$SIZE_KB" -gt "$MAX_SIZE_KB" ]; then
    echo "  ⏭️  Skipping node $i (${SIZE_KB}KB > ${MAX_SIZE_KB}KB)"
    SKIPPED_NODES+=("$i")
  else
    echo "  ✓ Importing node $i (${SIZE_KB}KB)..."
    wrangler d1 execute $DB_NAME --remote --file="$FILE" > /dev/null 2>&1
    IMPORTED_NODES=$((IMPORTED_NODES + 1))
  fi
done

echo ""
echo "📦 Importing templates..."
for i in $(seq -f "%02g" 1 57); do
  FILE="data/d1-migration/import-templates-$i.sql"
  SIZE_KB=$(du -k "$FILE" | cut -f1)

  if [ "$SIZE_KB" -gt "$MAX_SIZE_KB" ]; then
    echo "  ⏭️  Skipping template $i (${SIZE_KB}KB > ${MAX_SIZE_KB}KB)"
    SKIPPED_TEMPLATES+=("$i")
  else
    echo "  ✓ Importing template $i (${SIZE_KB}KB)..."
    wrangler d1 execute $DB_NAME --remote --file="$FILE" > /dev/null 2>&1
    IMPORTED_TEMPLATES=$((IMPORTED_TEMPLATES + 1))
  fi
done

# Verify import
echo ""
echo "✅ Import complete! Verifying..."
echo ""
wrangler d1 execute $DB_NAME --remote --command "SELECT COUNT(*) as node_count FROM nodes"
wrangler d1 execute $DB_NAME --remote --command "SELECT COUNT(*) as template_count FROM templates"

echo ""
echo "📊 Summary:"
echo "  Nodes imported: $IMPORTED_NODES"
echo "  Nodes skipped: ${#SKIPPED_NODES[@]}"
echo "  Templates imported: $IMPORTED_TEMPLATES"
echo "  Templates skipped: ${#SKIPPED_TEMPLATES[@]}"

if [ ${#SKIPPED_NODES[@]} -gt 0 ]; then
  echo ""
  echo "⚠️  Skipped node files: ${SKIPPED_NODES[@]}"
  echo "    These need to be imported via D1 HTTP API or Worker"
fi

if [ ${#SKIPPED_TEMPLATES[@]} -gt 0 ]; then
  echo ""
  echo "⚠️  Skipped template files: ${SKIPPED_TEMPLATES[@]}"
  echo "    These need to be imported via D1 HTTP API or Worker"
fi

echo ""
echo "🎉 Migration successful (with skipped files)!"
