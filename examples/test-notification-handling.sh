#!/bin/bash
# Test script for JSON-RPC notification handling
# Tests that the MCP server correctly handles notifications without id field

set -e

# Configuration
WORKER_URL="${WORKER_URL:-http://localhost:8787/mcp}"
MCP_API_KEY="${MCP_API_KEY:-Sweety-1990}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "=== Testing JSON-RPC Notification Handling ==="
echo

# 1. Test initialize request (has id, should return response)
echo -e "${YELLOW}Test 1: Initialize Request (with id)${NC}"
RESPONSE=$(curl -s -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $MCP_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"test","version":"1.0"}}}')

echo "Response: $RESPONSE"

if echo "$RESPONSE" | grep -q '"id":1'; then
  echo -e "${GREEN}✓ Initialize request returned response with id${NC}"
else
  echo -e "${RED}✗ Initialize request failed${NC}"
  exit 1
fi
echo

# 2. Test notifications/initialized (no id, should return 204 No Content)
echo -e "${YELLOW}Test 2: Initialized Notification (no id)${NC}"
HTTP_CODE=$(curl -s -o /tmp/notification_response.txt -w "%{http_code}" -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $MCP_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"notifications/initialized"}')

echo "HTTP Status Code: $HTTP_CODE"
echo "Response Body: $(cat /tmp/notification_response.txt)"

if [ "$HTTP_CODE" = "204" ]; then
  echo -e "${GREEN}✓ Notification returned 204 No Content (correct)${NC}"
else
  echo -e "${RED}✗ Notification returned $HTTP_CODE (expected 204)${NC}"
  exit 1
fi
echo

# 3. Test notifications/cancelled (no id)
echo -e "${YELLOW}Test 3: Cancelled Notification (no id)${NC}"
HTTP_CODE=$(curl -s -o /tmp/notification_response2.txt -w "%{http_code}" -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $MCP_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"notifications/cancelled","params":{"requestId":"abc123","reason":"User cancelled"}}')

echo "HTTP Status Code: $HTTP_CODE"
echo "Response Body: $(cat /tmp/notification_response2.txt)"

if [ "$HTTP_CODE" = "204" ]; then
  echo -e "${GREEN}✓ Cancelled notification returned 204 No Content${NC}"
else
  echo -e "${RED}✗ Cancelled notification returned $HTTP_CODE (expected 204)${NC}"
  exit 1
fi
echo

# 4. Test unknown notification (should still return 204)
echo -e "${YELLOW}Test 4: Unknown Notification (no id)${NC}"
HTTP_CODE=$(curl -s -o /tmp/notification_response3.txt -w "%{http_code}" -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $MCP_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"notifications/custom","params":{"data":"test"}}')

echo "HTTP Status Code: $HTTP_CODE"
echo "Response Body: $(cat /tmp/notification_response3.txt)"

if [ "$HTTP_CODE" = "204" ]; then
  echo -e "${GREEN}✓ Unknown notification returned 204 No Content${NC}"
else
  echo -e "${RED}✗ Unknown notification returned $HTTP_CODE (expected 204)${NC}"
  exit 1
fi
echo

# 5. Test request with id=null (treated as notification)
echo -e "${YELLOW}Test 5: Request with id=null (treated as notification)${NC}"
HTTP_CODE=$(curl -s -o /tmp/notification_response4.txt -w "%{http_code}" -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $MCP_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":null,"method":"notifications/initialized"}')

echo "HTTP Status Code: $HTTP_CODE"
echo "Response Body: $(cat /tmp/notification_response4.txt)"

if [ "$HTTP_CODE" = "204" ]; then
  echo -e "${GREEN}✓ Request with id=null returned 204 No Content${NC}"
else
  echo -e "${RED}✗ Request with id=null returned $HTTP_CODE (expected 204)${NC}"
  exit 1
fi
echo

# 6. Test that regular requests still work
echo -e "${YELLOW}Test 6: Regular Request Still Works (with id)${NC}"
RESPONSE=$(curl -s -X POST "$WORKER_URL" \
  -H "Authorization: Bearer $MCP_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}')

echo "Response length: ${#RESPONSE} characters"

if echo "$RESPONSE" | grep -q '"id":2' && echo "$RESPONSE" | grep -q '"result"'; then
  echo -e "${GREEN}✓ Regular requests still return proper responses${NC}"
else
  echo -e "${RED}✗ Regular request failed${NC}"
  echo "Response: $RESPONSE"
  exit 1
fi
echo

echo -e "${GREEN}=== All notification tests passed! ===${NC}"
echo
echo "Summary:"
echo "✓ Requests with id field return JSON-RPC responses"
echo "✓ Notifications without id field return 204 No Content"
echo "✓ Known notifications (initialized, cancelled) handled"
echo "✓ Unknown notifications gracefully ignored"
echo "✓ Regular requests continue to work normally"
echo
echo "The MCP server now correctly handles Anthropic's notifications/initialized message!"
