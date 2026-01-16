#!/bin/bash
# D1 Import with Retry Logic
set -e

DB_NAME="n8n-mcp-db"
MAX_SIZE_KB=100
MAX_RETRIES=3
RETRY_DELAY=10

echo "🔄 D1 Import with retry logic..."
echo "Max retries: $MAX_RETRIES, Delay: ${RETRY_DELAY}s"
echo ""

import_with_retry() {
  local file=$1
  local retries=0

  while [ $retries -lt $MAX_RETRIES ]; do
    if wrangler d1 execute $DB_NAME --remote --file="$file" > /dev/null 2>&1; then
      return 0
    else
      retries=$((retries + 1))
      if [ $retries -lt $MAX_RETRIES ]; then
        echo "    ↻ Retry $retries/$MAX_RETRIES after ${RETRY_DELAY}s..."
        sleep $RETRY_DELAY
      fi
    fi
  done

  return 1
}

SKIPPED_NODES=()
FAILED_NODES=()
IMPORTED_NODES=0
SKIPPED_TEMPLATES=()
FAILED_TEMPLATES=()
IMPORTED_TEMPLATES=0

# Import remaining nodes (365-525)
echo "📦 Importing remaining nodes (365-525)..."
for i in $(seq -f "%02g" 365 525); do
  FILE="data/d1-migration/import-nodes-$i.sql"
  SIZE_KB=$(du -k "$FILE" | cut -f1)

  if [ "$SIZE_KB" -gt "$MAX_SIZE_KB" ]; then
    echo "  ⏭️  Skip node $i (${SIZE_KB}KB)"
    SKIPPED_NODES+=("$i")
  else
    echo "  → Import node $i (${SIZE_KB}KB)..."
    if import_with_retry "$FILE"; then
      echo "    ✓ Success"
      IMPORTED_NODES=$((IMPORTED_NODES + 1))
    else
      echo "    ✗ Failed after $MAX_RETRIES retries"
      FAILED_NODES+=("$i")
    fi
  fi
done

# Import all templates
echo ""
echo "📦 Importing templates (1-57)..."
for i in $(seq -f "%02g" 1 57); do
  FILE="data/d1-migration/import-templates-$i.sql"
  SIZE_KB=$(du -k "$FILE" | cut -f1)

  if [ "$SIZE_KB" -gt "$MAX_SIZE_KB" ]; then
    echo "  ⏭️  Skip template $i (${SIZE_KB}KB)"
    SKIPPED_TEMPLATES+=("$i")
  else
    echo "  → Import template $i (${SIZE_KB}KB)..."
    if import_with_retry "$FILE"; then
      echo "    ✓ Success"
      IMPORTED_TEMPLATES=$((IMPORTED_TEMPLATES + 1))
    else
      echo "    ✗ Failed after $MAX_RETRIES retries"
      FAILED_TEMPLATES+=("$i")
    fi
  fi
done

# Verify
echo ""
echo "✅ Verifying..."
wrangler d1 execute $DB_NAME --remote --command "SELECT COUNT(*) as node_count FROM nodes"
wrangler d1 execute $DB_NAME --remote --command "SELECT COUNT(*) as template_count FROM templates"

echo ""
echo "📊 Summary:"
echo "  Nodes imported: $IMPORTED_NODES"
echo "  Nodes skipped (size): ${#SKIPPED_NODES[@]}"
echo "  Nodes failed: ${#FAILED_NODES[@]}"
echo "  Templates imported: $IMPORTED_TEMPLATES"
echo "  Templates skipped (size): ${#SKIPPED_TEMPLATES[@]}"
echo "  Templates failed: ${#FAILED_TEMPLATES[@]}"

if [ ${#FAILED_NODES[@]} -gt 0 ]; then
  echo ""
  echo "⚠️  Failed nodes: ${FAILED_NODES[@]}"
fi

if [ ${#FAILED_TEMPLATES[@]} -gt 0 ]; then
  echo ""
  echo "⚠️  Failed templates: ${FAILED_TEMPLATES[@]}"
fi

echo ""
echo "🎉 Import complete!"
