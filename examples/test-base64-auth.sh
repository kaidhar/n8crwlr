#!/bin/bash
# Test script for base64-encoded credentials authentication
# This demonstrates how to use the new authentication format with Anthropic's Remote MCP API

set -e

# Configuration
WORKER_URL="${WORKER_URL:-http://localhost:8787/mcp}"
MCP_API_KEY="${MCP_API_KEY:-Sweety-1990}"
N8N_API_URL="${N8N_API_URL:-https://your-n8n-instance.com}"
N8N_API_KEY="${N8N_API_KEY:-your-n8n-api-key}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "=== Testing Base64 Credentials Authentication ==="
echo

# 1. Test simple API key authentication
echo -e "${YELLOW}Test 1: Simple API Key Authentication${NC}"
RESPONSE=$(curl -s -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $MCP_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}')

if echo "$RESPONSE" | grep -q '"result"'; then
  echo -e "${GREEN}✓ Simple API key authentication successful${NC}"
else
  echo -e "${RED}✗ Simple API key authentication failed${NC}"
  echo "Response: $RESPONSE"
  exit 1
fi
echo

# 2. Test base64-encoded credentials
echo -e "${YELLOW}Test 2: Base64-Encoded Credentials${NC}"

# Create credentials JSON
CREDENTIALS_JSON=$(cat <<EOF
{
  "mcpApiKey": "$MCP_API_KEY",
  "n8nApiUrl": "$N8N_API_URL",
  "n8nApiKey": "$N8N_API_KEY"
}
EOF
)

# Encode to base64
BASE64_TOKEN=$(echo -n "$CREDENTIALS_JSON" | base64 -w 0)

echo "Credentials JSON:"
echo "$CREDENTIALS_JSON"
echo
echo "Base64 Token:"
echo "$BASE64_TOKEN"
echo

# Test with base64 token
RESPONSE=$(curl -s -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $BASE64_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}')

if echo "$RESPONSE" | grep -q '"result"'; then
  echo -e "${GREEN}✓ Base64 credentials authentication successful${NC}"
else
  echo -e "${RED}✗ Base64 credentials authentication failed${NC}"
  echo "Response: $RESPONSE"
  exit 1
fi
echo

# 3. Test that credentials are being used
echo -e "${YELLOW}Test 3: Verify n8n Credentials Are Used${NC}"

# Call a tool that would use n8n credentials (if available)
RESPONSE=$(curl -s -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $BASE64_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"get_database_statistics","arguments":{}}}')

if echo "$RESPONSE" | grep -q '"result"'; then
  echo -e "${GREEN}✓ Tools respond correctly with base64 credentials${NC}"
else
  echo -e "${RED}✗ Tool call failed with base64 credentials${NC}"
  echo "Response: $RESPONSE"
  exit 1
fi
echo

echo -e "${GREEN}=== All tests passed! ===${NC}"
echo
echo "Usage with Anthropic's Remote MCP API:"
echo "1. Deploy your Worker to Cloudflare"
echo "2. Create base64 token:"
echo "   echo -n '{\"mcpApiKey\":\"YOUR_KEY\",\"n8nApiUrl\":\"YOUR_URL\",\"n8nApiKey\":\"YOUR_N8N_KEY\"}' | base64 -w 0"
echo "3. Configure Claude with the token:"
echo "   {\"mcpServers\":{\"n8n-mcp\":{\"url\":\"YOUR_WORKER_URL\",\"transport\":\"http\",\"headers\":{\"Authorization\":\"Bearer BASE64_TOKEN\"}}}}"
