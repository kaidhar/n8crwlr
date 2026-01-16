#!/bin/bash
# Resume D1 Import from node 364
set -e

DB_NAME="n8n-mcp-db"
MAX_SIZE_KB=100

echo "🔄 Resuming D1 import from node 364..."
echo ""

SKIPPED_NODES=()
IMPORTED_NODES=0
SKIPPED_TEMPLATES=()
IMPORTED_TEMPLATES=0

# Resume nodes from 364
echo "📦 Resuming nodes import..."
for i in $(seq -f "%02g" 364 525); do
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
echo "📦 Importing all templates..."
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
echo "  Nodes imported (this run): $IMPORTED_NODES"
echo "  Nodes skipped: ${#SKIPPED_NODES[@]}"
echo "  Templates imported: $IMPORTED_TEMPLATES"
echo "  Templates skipped: ${#SKIPPED_TEMPLATES[@]}"

if [ ${#SKIPPED_NODES[@]} -gt 0 ]; then
  echo ""
  echo "⚠️  Skipped node files: ${SKIPPED_NODES[@]}"
fi

if [ ${#SKIPPED_TEMPLATES[@]} -gt 0 ]; then
  echo ""
  echo "⚠️  Skipped template files: ${SKIPPED_TEMPLATES[@]}"
fi

echo ""
echo "🎉 Resume successful!"
