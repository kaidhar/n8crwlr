/**
 * Cloudflare Worker Entry Point for n8n-MCP
 *
 * This Worker provides HTTP/WebSocket endpoints for the MCP server,
 * allowing global access to n8n documentation and workflow tools.
 */

import { CloudflareD1Adapter } from '../database/cloudflare-adapter';
import { authenticateRequest } from './auth';
import { handleWebSocketUpgrade } from './websocket';
import { WorkerMCPHandler, MCPRequest } from './mcp-handler';

export interface Env {
  // Cloudflare D1 Database binding
  DB: D1Database;

  // Environment variables
  N8N_API_URL?: string;
  N8N_API_TOKEN?: string;
  MCP_API_KEY?: string;

  // KV namespace for rate limiting (optional)
  RATE_LIMIT?: KVNamespace;
}

export default {
  async fetch(request: Request, env: Env, ctx: ExecutionContext): Promise<Response> {
    const url = new URL(request.url);

    // CORS headers for all responses
    const corsHeaders = {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type, Authorization, x-mcp-api-key, x-n8n-api-url, x-n8n-api-key',
    };

    // Handle preflight requests
    if (request.method === 'OPTIONS') {
      return new Response(null, {
        status: 204,
        headers: corsHeaders,
      });
    }

    // Handle WebSocket upgrade requests
    const upgradeHeader = request.headers.get('Upgrade');
    if (upgradeHeader === 'websocket') {
      return await handleWebSocketUpgrade(request, env);
    }

    try {
      // Route: Health check
      if (url.pathname === '/health' || url.pathname === '/') {
        return new Response(JSON.stringify({
          status: 'healthy',
          service: 'n8n-mcp-worker',
          version: '2.14.12',
          timestamp: new Date().toISOString(),
        }), {
          status: 200,
          headers: {
            ...corsHeaders,
            'Content-Type': 'application/json',
          },
        });
      }

      // Route: SSE endpoint for Claude Desktop (no auth in URL, use query param)
      if (url.pathname === '/sse') {
        return await handleSSEConnection(request, env, corsHeaders);
      }

      // Route: MCP endpoint (requires authentication)
      if (url.pathname === '/mcp' || url.pathname.startsWith('/mcp/')) {
        // Authenticate request
        const authResult = await authenticateRequest(request, env);
        if (!authResult.authenticated) {
          return new Response(JSON.stringify({
            error: 'Unauthorized',
            message: authResult.error || 'Invalid or missing API key',
          }), {
            status: 401,
            headers: {
              ...corsHeaders,
              'Content-Type': 'application/json',
            },
          });
        }

        // Initialize D1 database adapter
        const dbAdapter = new CloudflareD1Adapter(env.DB);

        // Handle MCP requests - pass auth result for credentials
        return await handleMCPRequest(request, env, dbAdapter, corsHeaders, authResult);
      }

      // Route: API documentation
      if (url.pathname === '/docs') {
        return new Response(JSON.stringify({
          endpoints: {
            '/': 'Health check and service info',
            '/health': 'Health check endpoint',
            '/mcp': 'MCP server endpoint (requires authentication)',
            '/ws': 'WebSocket endpoint for streaming MCP communication',
            '/docs': 'This API documentation',
          },
          authentication: {
            type: 'Bearer token',
            header: 'Authorization: Bearer YOUR_API_KEY',
            websocket: 'Send {"type":"auth","token":"YOUR_API_KEY"} after connecting',
          },
          protocols: {
            http: 'JSON-RPC 2.0 over HTTP POST',
            websocket: 'JSON-RPC 2.0 over WebSocket with auth handshake',
          },
          version: '2.14.12',
        }), {
          status: 200,
          headers: {
            ...corsHeaders,
            'Content-Type': 'application/json',
          },
        });
      }

      // 404 for unknown routes
      return new Response(JSON.stringify({
        error: 'Not Found',
        message: `Route ${url.pathname} not found`,
      }), {
        status: 404,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json',
        },
      });

    } catch (error) {
      console.error('Worker error:', error);

      return new Response(JSON.stringify({
        error: 'Internal Server Error',
        message: error instanceof Error ? error.message : 'Unknown error',
      }), {
        status: 500,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json',
        },
      });
    }
  },
};

/**
 * Handle SSE connection for Claude Desktop via mcp-remote
 *
 * This endpoint is compatible with the npx mcp-remote package.
 * It accepts POST requests with JSON-RPC messages and returns
 * streaming SSE responses.
 */
async function handleSSEConnection(
  request: Request,
  env: Env,
  corsHeaders: Record<string, string>
): Promise<Response> {
  // Only accept POST method (required by mcp-remote)
  if (request.method !== 'POST') {
    return new Response('Method not allowed', {
      status: 405,
      headers: corsHeaders
    });
  }

  // Authenticate request - reuse the same auth logic
  const authResult = await authenticateRequest(request, env);
  if (!authResult.authenticated) {
    return new Response(JSON.stringify({
      error: 'Unauthorized',
      message: authResult.error || 'Invalid or missing API key',
    }), {
      status: 401,
      headers: {
        ...corsHeaders,
        'Content-Type': 'application/json',
      },
    });
  }

  // Create streaming response (SSE format)
  const { readable, writable } = new TransformStream();
  const writer = writable.getWriter();
  const encoder = new TextEncoder();

  // Process request in background and stream response
  (async () => {
    try {
      const body = await request.text();
      if (!body) {
        await writer.close();
        return;
      }

      const mcpRequest = JSON.parse(body) as MCPRequest;

      // Extract n8n credentials - prioritize from auth result (base64 credentials), then headers, then env
      const n8nApiUrl = authResult.credentials?.n8nApiUrl ||
                        request.headers.get('x-n8n-api-url') ||
                        env.N8N_API_URL;
      const n8nApiKey = authResult.credentials?.n8nApiKey ||
                        request.headers.get('x-n8n-api-key') ||
                        env.N8N_API_TOKEN;

      // Initialize database adapter and handler
      const dbAdapter = new CloudflareD1Adapter(env.DB);
      const handler = new WorkerMCPHandler(dbAdapter, { n8nApiUrl, n8nApiKey });

      // Process MCP request
      const response = await handler.handleRequest(mcpRequest);

      // Write SSE response only if there's a response (notifications return null)
      if (response !== null) {
        await writer.write(encoder.encode(`data: ${JSON.stringify(response)}\n\n`));
      }
    } catch (error) {
      // Return error in JSON-RPC format
      const errorResponse = {
        jsonrpc: '2.0',
        id: null,
        error: {
          code: -32603,
          message: 'Internal error',
          data: error instanceof Error ? error.message : 'Unknown error'
        }
      };
      await writer.write(encoder.encode(`data: ${JSON.stringify(errorResponse)}\n\n`));
    } finally {
      // Always close the stream after writing
      await writer.close();
    }
  })();

  // Return streaming response immediately
  return new Response(readable, {
    headers: {
      ...corsHeaders,
      'Content-Type': 'text/event-stream',
      'Cache-Control': 'no-cache',
      'Connection': 'keep-alive',
    },
  });
}

/**
 * Handle MCP protocol requests
 */
async function handleMCPRequest(
  request: Request,
  env: Env,
  dbAdapter: CloudflareD1Adapter,
  corsHeaders: Record<string, string>,
  authResult: Awaited<ReturnType<typeof authenticateRequest>>
): Promise<Response> {
  try {
    // Parse request body
    const body = await request.json() as MCPRequest;

    // Validate JSON-RPC format
    if (body.jsonrpc !== '2.0') {
      return new Response(JSON.stringify({
        jsonrpc: '2.0',
        id: body.id || null,
        error: {
          code: -32600,
          message: 'Invalid Request: jsonrpc must be "2.0"',
        },
      }), {
        status: 400,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json',
        },
      });
    }

    // Extract n8n credentials - prioritize from auth result (base64 credentials), then headers, then env
    const n8nApiUrl = authResult.credentials?.n8nApiUrl ||
                      request.headers.get('x-n8n-api-url') ||
                      env.N8N_API_URL;
    const n8nApiKey = authResult.credentials?.n8nApiKey ||
                      request.headers.get('x-n8n-api-key') ||
                      env.N8N_API_TOKEN;

    // Initialize MCP handler
    const handler = new WorkerMCPHandler(dbAdapter, { n8nApiUrl, n8nApiKey });

    // Handle request
    const response = await handler.handleRequest(body);

    // If no response (notification), return 204 No Content
    if (response === null) {
      return new Response(null, {
        status: 204,
        headers: corsHeaders,
      });
    }

    // Return response
    const statusCode = response.error ? 400 : 200;
    return new Response(JSON.stringify(response), {
      status: statusCode,
      headers: {
        ...corsHeaders,
        'Content-Type': 'application/json',
      },
    });

  } catch (error) {
    return new Response(JSON.stringify({
      jsonrpc: '2.0',
      id: null,
      error: {
        code: -32700,
        message: 'Parse error',
        data: error instanceof Error ? error.message : 'Unknown error',
      },
    }), {
      status: 400,
      headers: {
        ...corsHeaders,
        'Content-Type': 'application/json',
      },
    });
  }
}
