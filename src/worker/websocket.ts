/**
 * WebSocket Handler for Cloudflare Worker
 *
 * Provides WebSocket support for streaming MCP protocol messages.
 * Enables real-time bidirectional communication with Claude Desktop.
 */

import type { Env } from './index';
import { CloudflareD1Adapter } from '../database/cloudflare-adapter';

export interface WebSocketSession {
  id: string;
  socket: WebSocket;
  clientId: string;
  authenticated: boolean;
  createdAt: number;
  lastActivity: number;
}

/**
 * Handle WebSocket upgrade request
 */
export async function handleWebSocketUpgrade(
  request: Request,
  env: Env
): Promise<Response> {
  // Verify WebSocket upgrade request
  const upgradeHeader = request.headers.get('Upgrade');
  if (upgradeHeader !== 'websocket') {
    return new Response('Expected Upgrade: websocket', { status: 426 });
  }

  // Create WebSocket pair
  const pair = new WebSocketPair();
  const [client, server] = Object.values(pair);

  // Accept the WebSocket connection
  server.accept();

  // Initialize session
  const session: WebSocketSession = {
    id: crypto.randomUUID(),
    socket: server,
    clientId: 'pending',
    authenticated: false,
    createdAt: Date.now(),
    lastActivity: Date.now(),
  };

  // Set up WebSocket event handlers
  setupWebSocketHandlers(server, session, env);

  // Return WebSocket upgrade response
  return new Response(null, {
    status: 101,
    webSocket: client,
  });
}

/**
 * Set up WebSocket event handlers
 */
function setupWebSocketHandlers(
  socket: WebSocket,
  session: WebSocketSession,
  env: Env
): void {
  // Handle incoming messages
  socket.addEventListener('message', async (event) => {
    try {
      session.lastActivity = Date.now();

      const message = JSON.parse(event.data as string);

      // Handle authentication message
      if (message.type === 'auth') {
        const authResult = await authenticateWebSocket(message.token, env);

        if (authResult.authenticated) {
          session.authenticated = true;
          session.clientId = authResult.clientId;

          socket.send(JSON.stringify({
            type: 'auth_success',
            sessionId: session.id,
            clientId: session.clientId,
          }));
        } else {
          socket.send(JSON.stringify({
            type: 'auth_error',
            error: authResult.error,
          }));
          socket.close(1008, 'Authentication failed');
        }
        return;
      }

      // Require authentication for other messages
      if (!session.authenticated) {
        socket.send(JSON.stringify({
          type: 'error',
          error: 'Not authenticated',
          message: 'Send auth message first',
        }));
        return;
      }

      // Handle MCP protocol messages
      if (message.jsonrpc === '2.0') {
        await handleMCPMessage(socket, message, env);
      } else {
        socket.send(JSON.stringify({
          type: 'error',
          error: 'Invalid message format',
          message: 'Expected JSON-RPC 2.0 message',
        }));
      }

    } catch (error) {
      console.error('WebSocket message error:', error);
      socket.send(JSON.stringify({
        type: 'error',
        error: 'Message processing failed',
        message: error instanceof Error ? error.message : 'Unknown error',
      }));
    }
  });

  // Handle connection close
  socket.addEventListener('close', (event) => {
    console.log(`WebSocket closed: ${session.id}`, {
      code: event.code,
      reason: event.reason,
      wasClean: event.wasClean,
    });
  });

  // Handle errors
  socket.addEventListener('error', (event) => {
    console.error('WebSocket error:', event);
  });

  // Send welcome message
  socket.send(JSON.stringify({
    type: 'welcome',
    message: 'n8n-MCP WebSocket Server',
    version: '2.14.12',
    protocolVersion: '2024-11-05',
    sessionId: session.id,
    timestamp: new Date().toISOString(),
  }));
}

/**
 * Authenticate WebSocket connection
 */
async function authenticateWebSocket(
  token: string,
  env: Env
): Promise<{ authenticated: boolean; clientId: string; error?: string }> {
  const validApiKey = env.MCP_API_KEY;

  if (!validApiKey) {
    console.warn('MCP_API_KEY not configured - WebSocket running in open mode');
    return {
      authenticated: true,
      clientId: 'anonymous',
    };
  }

  if (token !== validApiKey) {
    return {
      authenticated: false,
      clientId: '',
      error: 'Invalid API key',
    };
  }

  return {
    authenticated: true,
    clientId: generateClientId(token),
  };
}

/**
 * Handle MCP protocol message over WebSocket
 */
async function handleMCPMessage(
  socket: WebSocket,
  message: any,
  env: Env
): Promise<void> {
  try {
    const { method, params, id } = message;

    // Initialize D1 adapter
    const dbAdapter = new CloudflareD1Adapter(env.DB);

    // Handle different MCP methods
    let result: any;

    switch (method) {
      case 'initialize':
        result = {
          protocolVersion: '2024-11-05',
          capabilities: {
            tools: {},
            resources: {},
          },
          serverInfo: {
            name: 'n8n-mcp-worker',
            version: '2.14.12',
          },
        };
        break;

      case 'tools/list':
        result = {
          tools: await listTools(dbAdapter),
        };
        break;

      case 'tools/call':
        result = await callTool(params, dbAdapter, env);
        break;

      case 'resources/list':
        result = {
          resources: [],
        };
        break;

      default:
        throw new Error(`Unknown method: ${method}`);
    }

    // Send response
    socket.send(JSON.stringify({
      jsonrpc: '2.0',
      id,
      result,
    }));

  } catch (error) {
    // Send error response
    socket.send(JSON.stringify({
      jsonrpc: '2.0',
      id: message.id || null,
      error: {
        code: -32603,
        message: 'Internal error',
        data: error instanceof Error ? error.message : 'Unknown error',
      },
    }));
  }
}

/**
 * List available MCP tools
 */
async function listTools(dbAdapter: CloudflareD1Adapter): Promise<any[]> {
  // Return basic tool list - full implementation will integrate with MCP server
  return [
    {
      name: 'list_nodes',
      description: 'List all available n8n nodes',
      inputSchema: {
        type: 'object',
        properties: {
          limit: { type: 'number', default: 100 },
          offset: { type: 'number', default: 0 },
        },
      },
    },
    {
      name: 'search_nodes',
      description: 'Search for n8n nodes by name or description',
      inputSchema: {
        type: 'object',
        properties: {
          query: { type: 'string' },
          limit: { type: 'number', default: 20 },
        },
        required: ['query'],
      },
    },
    {
      name: 'get_node_info',
      description: 'Get detailed information about a specific node',
      inputSchema: {
        type: 'object',
        properties: {
          nodeType: { type: 'string' },
        },
        required: ['nodeType'],
      },
    },
  ];
}

/**
 * Call MCP tool
 */
async function callTool(
  params: any,
  dbAdapter: CloudflareD1Adapter,
  env: Env
): Promise<any> {
  const { name, arguments: args } = params;

  switch (name) {
    case 'list_nodes':
      const nodes = await dbAdapter.listNodes(
        args.limit || 100,
        args.offset || 0
      );
      return {
        content: [
          {
            type: 'text',
            text: JSON.stringify(nodes, null, 2),
          },
        ],
      };

    case 'search_nodes':
      const results = await dbAdapter.searchNodes(
        args.query,
        args.limit || 20
      );
      return {
        content: [
          {
            type: 'text',
            text: JSON.stringify(results, null, 2),
          },
        ],
      };

    case 'get_node_info':
      const node = await dbAdapter.getNodeByType(args.nodeType);
      if (!node) {
        throw new Error(`Node not found: ${args.nodeType}`);
      }
      return {
        content: [
          {
            type: 'text',
            text: JSON.stringify(node, null, 2),
          },
        ],
      };

    default:
      throw new Error(`Unknown tool: ${name}`);
  }
}

/**
 * Generate consistent client ID from token
 */
function generateClientId(token: string): string {
  let hash = 0;
  for (let i = 0; i < token.length; i++) {
    const char = token.charCodeAt(i);
    hash = ((hash << 5) - hash) + char;
    hash = hash & hash;
  }
  return `client_${Math.abs(hash)}`;
}

/**
 * Durable Object for WebSocket session management (future enhancement)
 *
 * Cloudflare Durable Objects can be used for:
 * - Session persistence across Worker instances
 * - Multi-user collaboration
 * - Message broadcasting
 * - Session state management
 */
export class WebSocketSession_DO {
  private state: DurableObjectState;
  private sessions: Map<string, WebSocketSession>;

  constructor(state: DurableObjectState) {
    this.state = state;
    this.sessions = new Map();
  }

  async fetch(request: Request): Promise<Response> {
    // Handle WebSocket connections with persistent state
    // TODO: Implement in Phase 6.4
    return new Response('Durable Object WebSocket handler', { status: 501 });
  }

  /**
   * Broadcast message to all connected clients
   */
  broadcast(message: any): void {
    const data = JSON.stringify(message);
    for (const session of this.sessions.values()) {
      try {
        session.socket.send(data);
      } catch (error) {
        console.error('Broadcast error:', error);
      }
    }
  }

  /**
   * Clean up inactive sessions
   */
  cleanupInactiveSessions(timeoutMs: number = 300000): void {
    const now = Date.now();
    for (const [id, session] of this.sessions.entries()) {
      if (now - session.lastActivity > timeoutMs) {
        session.socket.close(1000, 'Session timeout');
        this.sessions.delete(id);
      }
    }
  }
}
