#!/usr/bin/env node

/**
 * MCP HTTP Proxy - Bridges HTTP MCP server to stdio
 *
 * This allows Claude Desktop to connect to HTTP-based MCP servers
 * via the stdio transport mechanism.
 */

const https = require('https');

const MCP_URL = process.env.MCP_URL || 'https://mcp.fast-n8n.com/mcp';
const API_KEY = process.env.MCP_API_KEY || 'Sweety-1990';

// Read from stdin
let buffer = '';

process.stdin.on('data', async (chunk) => {
  buffer += chunk.toString();

  // Check if we have a complete JSON-RPC message
  try {
    const message = JSON.parse(buffer);
    buffer = ''; // Clear buffer after successful parse

    // Forward to HTTP MCP server
    const response = await sendToMCPServer(message);

    // Write response to stdout
    process.stdout.write(JSON.stringify(response) + '\n');
  } catch (e) {
    // Not a complete message yet, keep buffering
    if (e instanceof SyntaxError) {
      return;
    }
    console.error('Error processing message:', e);
  }
});

async function sendToMCPServer(message) {
  return new Promise((resolve, reject) => {
    const postData = JSON.stringify(message);

    const options = {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(postData),
        'Authorization': `Bearer ${API_KEY}`
      }
    };

    const req = https.request(MCP_URL, options, (res) => {
      let data = '';

      res.on('data', (chunk) => {
        data += chunk;
      });

      res.on('end', () => {
        try {
          const response = JSON.parse(data);
          resolve(response);
        } catch (e) {
          reject(new Error(`Failed to parse response: ${e.message}`));
        }
      });
    });

    req.on('error', (error) => {
      reject(error);
    });

    req.write(postData);
    req.end();
  });
}

process.stdin.setEncoding('utf8');
process.stdin.resume();
