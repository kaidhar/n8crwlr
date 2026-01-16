import { ToolDocumentation } from '../types';

export const findTemplatesByNodesDoc: ToolDocumentation = {
  name: 'find_templates_by_nodes',
  category: 'templates',
  essentials: {
    description: 'Find templates using specific node types. Can require ALL nodes or ANY nodes. Example: ["Slack", "HTTP Request"].',
    keyParameters: ['nodeTypes', 'matchAll'],
    example: 'find_templates_by_nodes({nodeTypes: ["Slack", "Webhook"], matchAll: true})',
    performance: 'Fast (<100ms) - Direct database query',
    tips: [
      'Use matchAll: true to require ALL specified nodes',
      'Use matchAll: false to find templates with ANY of the nodes',
      'Combine 2-3 key nodes for focused results',
      'Use full node names: "n8n-nodes-base.slack" or just "Slack"'
    ]
  },
  full: {
    description: `Find workflow templates that use specific combinations of node types. This tool is perfect when you know which nodes you want to use and need examples of how they work together. You can require all specified nodes (AND logic) or find templates with any of them (OR logic).`,
    parameters: {
      nodeTypes: {
        type: 'array',
        required: true,
        description: 'Array of node type names to search for. Can use short names ("Slack") or full names ("n8n-nodes-base.slack"). Examples: ["Slack", "HTTP Request"], ["OpenAI", "Pinecone"]'
      },
      matchAll: {
        type: 'boolean',
        required: false,
        description: 'If true, requires ALL specified nodes in the workflow (AND). If false, requires ANY node (OR). Default: true'
      },
      limit: {
        type: 'number',
        required: false,
        description: 'Maximum number of results. Default 20, max 100'
      }
    },
    returns: `Returns an object containing:
- templates: Array of matching templates
  - id: Template ID for retrieval
  - name: Workflow name
  - description: What the workflow does
  - nodes: Array of all nodes used (includes your search nodes)
  - complexity: simple/moderate/advanced
  - views: Popularity metric
  - source: 'n8n_io' or 'training_dataset'
- matchType: 'ALL' or 'ANY' based on matchAll parameter
- searchedNodes: The node types you searched for
- totalFound: Total matching templates`,
    examples: [
      'find_templates_by_nodes({nodeTypes: ["Slack", "Webhook"]}) - Workflows with BOTH Slack and Webhook',
      'find_templates_by_nodes({nodeTypes: ["OpenAI", "Pinecone"], matchAll: true}) - AI vector search workflows',
      'find_templates_by_nodes({nodeTypes: ["HTTP Request", "Code"], matchAll: false}) - Workflows with HTTP OR Code',
      'find_templates_by_nodes({nodeTypes: ["Gmail", "Google Sheets", "Slack"]}) - Multi-tool integrations',
      'find_templates_by_nodes({nodeTypes: ["Postgres", "Schedule Trigger"]}) - Scheduled database workflows'
    ],
    useCases: [
      'Find examples of specific node combinations',
      'Discover how to integrate two services together',
      'Learn node usage patterns from real workflows',
      'Find templates for your tech stack',
      'Explore workflows using favorite nodes'
    ],
    performance: `Good performance with indexed queries:
- Direct SQL LIKE queries: <100ms
- Sorted by popularity (views)
- Supports both short and full node names
- Results from 2,297+ templates`,
    bestPractices: [
      'Start with 2-3 key nodes for focused results',
      'Use matchAll: true for specific integrations',
      'Use matchAll: false to explore similar workflows',
      'Check node names with list_nodes first if unsure',
      'Review multiple results to see different approaches'
    ],
    pitfalls: [
      'Node name matching is substring-based (may over-match)',
      'Very specific combinations may return no results',
      'matchAll with many nodes often returns zero results',
      'Short node names may match unexpected variations',
      'Does not consider node configuration, only presence'
    ],
    relatedTools: ['search_templates_by_prompt', 'list_node_templates', 'get_template', 'list_nodes']
  }
};
