/**
 * Temporary Cloudflare Worker for importing large nodes to D1
 * Bypasses wrangler CLI size limits by using D1 bindings directly
 */

interface Env {
  DB: D1Database;
}

const LARGE_NODES = [
  { file: '02', size: '136K' },
  { file: '56', size: '112K' },
  { file: '123', size: '147K' },
  { file: '124', size: '211K' },
  { file: '179', size: '234K' },
  { file: '242', size: '230K' },
  { file: '275', size: '699K' },
  { file: '294', size: '114K' },
  { file: '309', size: '126K' },
  { file: '327', size: '185K' },
  { file: '345', size: '112K' },
  { file: '374', size: '207K' },
  { file: '393', size: '248K' },
  { file: '407', size: '124K' },
  { file: '423', size: '318K' },
];

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const url = new URL(request.url);

    // CORS headers
    const corsHeaders = {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type',
    };

    if (request.method === 'OPTIONS') {
      return new Response(null, { headers: corsHeaders });
    }

    // GET / - Show status
    if (url.pathname === '/' && request.method === 'GET') {
      const nodeCount = await env.DB.prepare('SELECT COUNT(*) as count FROM nodes').first();

      return new Response(JSON.stringify({
        status: 'ready',
        currentNodes: nodeCount?.count || 0,
        pendingImports: LARGE_NODES,
        endpoints: {
          status: 'GET /',
          import: 'POST /import',
          importAll: 'POST /import-all',
        },
      }, null, 2), {
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      });
    }

    // POST /import - Import single node
    if (url.pathname === '/import' && request.method === 'POST') {
      try {
        const body = await request.json();
        const { node_type, package_name, display_name, description, category,
                development_style, is_ai_tool, is_ai_agent, ai_node_type,
                is_trigger, is_webhook, is_versioned, version, documentation,
                properties_schema, operations, credentials_required, outputs,
                output_names, updated_at } = body;

        const result = await env.DB.prepare(`
          INSERT OR REPLACE INTO nodes (
            node_type, package_name, display_name, description, category,
            development_style, is_ai_tool, is_ai_agent, ai_node_type,
            is_trigger, is_webhook, is_versioned, version, documentation,
            properties_schema, operations, credentials_required, outputs,
            output_names, updated_at
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `).bind(
          node_type, package_name, display_name, description, category,
          development_style, is_ai_tool, is_ai_agent, ai_node_type,
          is_trigger, is_webhook, is_versioned, version, documentation,
          properties_schema, operations, credentials_required, outputs,
          output_names, updated_at
        ).run();

        return new Response(JSON.stringify({
          success: true,
          node_type,
          result,
        }), {
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        });
      } catch (error: any) {
        return new Response(JSON.stringify({
          success: false,
          error: error.message,
        }), {
          status: 500,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        });
      }
    }

    return new Response('Not Found', { status: 404, headers: corsHeaders });
  },
};
