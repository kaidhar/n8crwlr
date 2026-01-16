#!/bin/bash
# Generate Claude Desktop config with base64 credentials

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "=== Claude Desktop Config Generator for n8n-MCP ==="
echo

# Prompt for credentials
read -p "Enter MCP API Key (default: Sweety-1990): " MCP_KEY
MCP_KEY=${MCP_KEY:-Sweety-1990}

read -p "Enter your n8n URL (e.g., https://your-n8n.com): " N8N_URL

read -p "Enter your n8n API Key: " N8N_KEY

if [ -z "$N8N_URL" ] || [ -z "$N8N_KEY" ]; then
  echo "Error: n8n URL and API Key are required!"
  exit 1
fi

echo
echo "Creating credentials JSON..."

# Create credentials JSON
CREDENTIALS=$(cat <<EOF
{"mcpApiKey":"$MCP_KEY","n8nApiUrl":"$N8N_URL","n8nApiKey":"$N8N_KEY"}
EOF
)

# Encode to base64
BASE64_TOKEN=$(echo -n "$CREDENTIALS" | base64 -w 0)

echo -e "${GREEN}✓ Base64 token generated${NC}"
echo

# Create config file
CONFIG_FILE="claude_desktop_config.json"

cat > "$CONFIG_FILE" <<EOF
{
  "mcpServers": {
    "n8n-mcp": {
      "url": "https://mcp.fast-n8n.com/sse",
      "transport": "http",
      "headers": {
        "Authorization": "Bearer $BASE64_TOKEN"
      }
    }
  }
}
EOF

echo -e "${GREEN}✓ Config file created: $CONFIG_FILE${NC}"
echo

# Show the config
echo "Generated configuration:"
echo "----------------------------------------"
cat "$CONFIG_FILE"
echo "----------------------------------------"
echo

# Provide instructions
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Copy the generated file to your Claude Desktop config location:"
echo
echo "   macOS:"
echo "   cp $CONFIG_FILE ~/Library/Application\\ Support/Claude/claude_desktop_config.json"
echo
echo "   Linux:"
echo "   cp $CONFIG_FILE ~/.config/Claude/claude_desktop_config.json"
echo
echo "   Windows (PowerShell):"
echo "   Copy-Item $CONFIG_FILE \$env:APPDATA\\Claude\\claude_desktop_config.json"
echo
echo "2. Restart Claude Desktop"
echo
echo "3. Look for the 🔌 icon to see available MCP tools"
echo
echo "4. Test with: 'What n8n nodes are available for HTTP requests?'"
echo

# Save credentials for reference (without exposing in terminal)
cat > "credentials-backup.txt" <<EOF
MCP API Key: $MCP_KEY
n8n URL: $N8N_URL
n8n API Key: $N8N_KEY
Base64 Token: $BASE64_TOKEN

Generated: $(date)
EOF

echo -e "${GREEN}✓ Credentials backed up to: credentials-backup.txt${NC}"
echo -e "${YELLOW}⚠️  Keep this file secure and delete after copying!${NC}"
