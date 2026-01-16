import { ToolDocumentation } from '../types';

export const getBeginnerTemplatesDoc: ToolDocumentation = {
  name: 'get_beginner_templates',
  category: 'templates',
  essentials: {
    description: 'Get 50 beginner-friendly templates. Simple workflows (2-5 nodes), clear documentation, common use cases. Perfect for learning.',
    keyParameters: ['limit', 'offset'],
    example: 'get_beginner_templates({limit: 20})',
    performance: 'Fast (<50ms) - indexed query',
    tips: [
      'Best collection for first-time n8n users',
      'All templates have 2-5 nodes (simple to understand)',
      'Focus on common nodes: webhook, HTTP, Slack, Sheets',
      'Avoid advanced patterns like loops and agents'
    ]
  },
  full: {
    description: `Returns 50 beginner-friendly templates curated for simplicity and educational value. Selection criteria:
- Node count: 2-5 nodes (simple workflows)
- Complexity: Simple patterns only
- Common nodes: webhook, HTTP Request, Slack, Email, Google Sheets
- Good documentation: Clear descriptions
- Avoid advanced concepts: No loops, batching, or AI agents

Perfect for:
- First-time n8n users
- Learning workflow basics
- Understanding node connections
- Building confidence with simple automations
- Teaching workflow concepts`,
    parameters: {
      limit: {
        type: 'number',
        required: false,
        description: 'Maximum templates to return (default: 50, max: 50)',
        default: 50
      },
      offset: {
        type: 'number',
        required: false,
        description: 'Number of templates to skip for pagination (default: 0)',
        default: 0
      }
    },
    returns: `Returns an object containing:
- items: Array of template information objects:
  - id: Template ID
  - name: Template name
  - description: Clear explanation of workflow
  - author: Creator information
  - nodes: Array of node types (2-5 nodes)
  - views: Popularity metric
  - created: Creation date
  - url: Link to template on n8n.io
- total: Total number of beginner templates (50)
- limit: Number of items returned
- offset: Current pagination offset
- hasMore: Boolean indicating if more results available`,
    examples: [
      'get_beginner_templates({limit: 10}) - Get first 10 beginner templates',
      'get_beginner_templates() - Get all 50 beginner-friendly workflows'
    ],
    useCases: [
      'First workflow for new n8n users',
      'Learning basic workflow patterns',
      'Understanding webhook-to-action patterns',
      'Simple API integration examples',
      'Quick wins for automation beginners',
      'Teaching workflow concepts to team'
    ],
    performance: `Optimized performance with indexed queries:
- Query time: <20ms (indexed on collection column)
- Decompression: <30ms per template
- Total response time: <50ms for 10 templates
- No network calls (local database)`,
    bestPractices: [
      'Start with beginner templates when new to n8n',
      'Study node connections in simple workflows first',
      'Test templates before customizing',
      'Move to advanced templates once comfortable',
      'Use as teaching examples for team onboarding'
    ],
    pitfalls: [
      'May seem too simple for experienced users',
      'Limited to common use cases only',
      'Avoid for complex automation requirements',
      'Does not cover advanced patterns like loops'
    ],
    relatedTools: ['get_featured_templates', 'get_advanced_templates', 'get_template', 'list_collections']
  }
};
