/**
 * Authentication Middleware for Cloudflare Worker
 *
 * Provides Bearer token authentication for MCP endpoints
 */

import type { Env } from './index';

export interface AuthResult {
  authenticated: boolean;
  error?: string;
  clientId?: string;
  rateLimit?: {
    remaining: number;
    resetAt: number;
  };
  credentials?: {
    mcpApiKey: string;
    n8nApiUrl: string;
    n8nApiKey: string;
  };
}

/**
 * Authenticate incoming request using Bearer token
 * Supports two formats:
 * 1. Simple API key: Bearer <api-key>
 * 2. Base64-encoded credentials: Bearer <base64-encoded-json>
 */
export async function authenticateRequest(
  request: Request,
  env: Env
): Promise<AuthResult> {
  // Extract Authorization header (Bearer token)
  const authHeader = request.headers.get('Authorization');

  // Also check for legacy x-mcp-api-key header (used by mcp-remote)
  const legacyApiKey = request.headers.get('x-mcp-api-key');

  // If neither header is present, reject
  if (!authHeader && !legacyApiKey) {
    return {
      authenticated: false,
      error: 'Missing Authorization or x-mcp-api-key header',
    };
  }

  // Handle legacy x-mcp-api-key header (mcp-remote compatibility)
  if (legacyApiKey && !authHeader) {
    const validApiKey = env.MCP_API_KEY;

    if (!validApiKey) {
      console.warn('MCP_API_KEY not configured - running in open mode');
      // Extract n8n credentials from custom headers
      const n8nApiUrl = request.headers.get('x-n8n-api-url');
      const n8nApiKey = request.headers.get('x-n8n-api-key');

      return {
        authenticated: true,
        clientId: 'anonymous',
        credentials: n8nApiUrl && n8nApiKey ? {
          mcpApiKey: legacyApiKey,
          n8nApiUrl,
          n8nApiKey,
        } : undefined,
      };
    }

    if (legacyApiKey !== validApiKey) {
      return {
        authenticated: false,
        error: 'Invalid API key',
      };
    }

    // Extract n8n credentials from custom headers
    const n8nApiUrl = request.headers.get('x-n8n-api-url');
    const n8nApiKey = request.headers.get('x-n8n-api-key');

    // Check rate limiting
    const rateLimitResult = await checkRateLimit(request, env, legacyApiKey);
    if (!rateLimitResult.allowed) {
      return {
        authenticated: false,
        error: `Rate limit exceeded. Try again in ${rateLimitResult.retryAfter} seconds`,
      };
    }

    return {
      authenticated: true,
      clientId: generateClientId(legacyApiKey),
      credentials: n8nApiUrl && n8nApiKey ? {
        mcpApiKey: legacyApiKey,
        n8nApiUrl,
        n8nApiKey,
      } : undefined,
      rateLimit: {
        remaining: rateLimitResult.remaining,
        resetAt: rateLimitResult.resetAt,
      },
    };
  }

  // Handle Authorization Bearer token
  if (!authHeader) {
    return {
      authenticated: false,
      error: 'Missing Authorization header',
    };
  }

  // Parse Bearer token
  const match = authHeader.match(/^Bearer\s+(.+)$/i);
  if (!match) {
    return {
      authenticated: false,
      error: 'Invalid Authorization format. Expected: Bearer TOKEN',
    };
  }

  const token = match[1];

  // Try to decode as base64 JSON credentials first
  try {
    const decoded = atob(token);
    const credentials = JSON.parse(decoded);

    // Validate that it has the expected structure
    if (credentials.mcpApiKey && credentials.n8nApiUrl && credentials.n8nApiKey) {
      // Validate MCP API key against environment
      const validApiKey = env.MCP_API_KEY;

      if (!validApiKey) {
        console.warn('MCP_API_KEY not configured - running in open mode');
        return {
          authenticated: true,
          clientId: generateClientId(credentials.mcpApiKey),
          credentials: {
            mcpApiKey: credentials.mcpApiKey,
            n8nApiUrl: credentials.n8nApiUrl,
            n8nApiKey: credentials.n8nApiKey,
          },
        };
      }

      if (credentials.mcpApiKey !== validApiKey) {
        return {
          authenticated: false,
          error: 'Invalid MCP API key in credentials',
        };
      }

      // Optional: Check rate limiting
      const rateLimitResult = await checkRateLimit(request, env, credentials.mcpApiKey);
      if (!rateLimitResult.allowed) {
        return {
          authenticated: false,
          error: `Rate limit exceeded. Try again in ${rateLimitResult.retryAfter} seconds`,
        };
      }

      return {
        authenticated: true,
        clientId: generateClientId(credentials.mcpApiKey),
        credentials: {
          mcpApiKey: credentials.mcpApiKey,
          n8nApiUrl: credentials.n8nApiUrl,
          n8nApiKey: credentials.n8nApiKey,
        },
        rateLimit: {
          remaining: rateLimitResult.remaining,
          resetAt: rateLimitResult.resetAt,
        },
      };
    }
  } catch (e) {
    // Not base64 or not JSON - treat as simple API key
  }

  // Fall back to simple API key validation
  const validApiKey = env.MCP_API_KEY;

  if (!validApiKey) {
    // No API key configured - allow in development mode
    console.warn('MCP_API_KEY not configured - running in open mode');
    return {
      authenticated: true,
      clientId: 'anonymous',
    };
  }

  // Simple token comparison
  if (token !== validApiKey) {
    return {
      authenticated: false,
      error: 'Invalid API key',
    };
  }

  // Optional: Check rate limiting
  const rateLimitResult = await checkRateLimit(request, env, token);
  if (!rateLimitResult.allowed) {
    return {
      authenticated: false,
      error: `Rate limit exceeded. Try again in ${rateLimitResult.retryAfter} seconds`,
    };
  }

  return {
    authenticated: true,
    clientId: generateClientId(token),
    rateLimit: {
      remaining: rateLimitResult.remaining,
      resetAt: rateLimitResult.resetAt,
    },
  };
}

/**
 * Check rate limiting using Cloudflare KV
 */
async function checkRateLimit(
  request: Request,
  env: Env,
  token: string
): Promise<{
  allowed: boolean;
  remaining: number;
  resetAt: number;
  retryAfter?: number;
}> {
  // If no KV namespace configured, skip rate limiting
  if (!env.RATE_LIMIT) {
    return {
      allowed: true,
      remaining: 1000,
      resetAt: Date.now() + 60000,
    };
  }

  // Rate limit: 1000 requests per minute per token
  const RATE_LIMIT = 1000;
  const WINDOW_MS = 60000; // 1 minute

  const clientId = generateClientId(token);
  const key = `rate_limit:${clientId}`;
  const now = Date.now();

  try {
    // Get current rate limit data from KV
    const data = await env.RATE_LIMIT.get(key, 'json') as {
      count: number;
      resetAt: number;
    } | null;

    if (!data || data.resetAt < now) {
      // No data or expired - create new window
      await env.RATE_LIMIT.put(
        key,
        JSON.stringify({
          count: 1,
          resetAt: now + WINDOW_MS,
        }),
        {
          expirationTtl: 120, // 2 minutes TTL
        }
      );

      return {
        allowed: true,
        remaining: RATE_LIMIT - 1,
        resetAt: now + WINDOW_MS,
      };
    }

    // Check if limit exceeded
    if (data.count >= RATE_LIMIT) {
      return {
        allowed: false,
        remaining: 0,
        resetAt: data.resetAt,
        retryAfter: Math.ceil((data.resetAt - now) / 1000),
      };
    }

    // Increment counter
    await env.RATE_LIMIT.put(
      key,
      JSON.stringify({
        count: data.count + 1,
        resetAt: data.resetAt,
      }),
      {
        expirationTtl: 120,
      }
    );

    return {
      allowed: true,
      remaining: RATE_LIMIT - data.count - 1,
      resetAt: data.resetAt,
    };

  } catch (error) {
    console.error('Rate limit check failed:', error);
    // On error, allow the request (fail open)
    return {
      allowed: true,
      remaining: RATE_LIMIT,
      resetAt: now + WINDOW_MS,
    };
  }
}

/**
 * Generate consistent client ID from token
 */
function generateClientId(token: string): string {
  // Simple hash function for client ID
  // In production, use a proper hashing library
  let hash = 0;
  for (let i = 0; i < token.length; i++) {
    const char = token.charCodeAt(i);
    hash = ((hash << 5) - hash) + char;
    hash = hash & hash; // Convert to 32bit integer
  }
  return `client_${Math.abs(hash)}`;
}

/**
 * Validate JWT token (future enhancement)
 */
export async function validateJWT(token: string, secret: string): Promise<boolean> {
  // TODO: Implement JWT validation
  // Use Web Crypto API for JWT verification
  // https://developers.cloudflare.com/workers/examples/signing-requests/
  return true;
}
