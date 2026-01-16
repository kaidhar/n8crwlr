import { ToolDocumentation } from '../types';

export const getAdvancedTemplatesDoc: ToolDocumentation = {
  name: 'get_advanced_templates',
  category: 'templates',
  essentials: {
    description: 'Get 50 advanced templates. Complex workflows (10+ nodes) with loops, error handling, AI agents. Production-ready examples.',
    keyParameters: ['limit', 'offset'],
    example: 'get_advanced_templates({limit: 20})',
    performance: 'Fast (<50ms) - indexed query',
    tips: [
      'Best for experienced n8n users',
      'All templates have 10+ nodes (complex workflows)',
      'Include advanced patterns: loops, batching, error handling',
      'Production-ready examples with best practices'
    ]
  },
  full: {
    description: `Returns 50 advanced templates curated for complex use cases and production readiness. Selection criteria:
- Node count: 10+ nodes (complex workflows)
- Complexity: Advanced patterns and techniques
- Advanced nodes: Code, loops, batching, error handling, AI agents
- Error handling: Includes error recovery patterns
- Production patterns: Best practices for reliability

Perfect for:
- Experienced n8n users
- Production deployments
- Complex automation requirements
- Learning advanced patterns
- Studying workflow architecture
- Building scalable automations`,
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
  - description: Detailed workflow explanation
  - author: Creator information
  - nodes: Array of node types (10+ nodes)
  - views: Popularity metric
  - created: Creation date
  - url: Link to template on n8n.io
- total: Total number of advanced templates (50)
- limit: Number of items returned
- offset: Current pagination offset
- hasMore: Boolean indicating if more results available`,
    examples: [
      'get_advanced_templates({limit: 10}) - Get first 10 advanced templates',
      'get_advanced_templates() - Get all 50 production-ready workflows'
    ],
    useCases: [
      'Building complex production workflows',
      'Learning advanced workflow patterns',
      'Implementing error handling strategies',
      'Using loops and batching effectively',
      'AI agent implementation examples',
      'Scalable automation architectures',
      'Multi-step data processing pipelines'
    ],
    performance: `Optimized performance with indexed queries:
- Query time: <20ms (indexed on collection column)
- Decompression: <30ms per template
- Total response time: <50ms for 10 templates
- No network calls (local database)`,
    bestPractices: [
      'Review workflow architecture before importing',
      'Understand error handling patterns used',
      'Test thoroughly before production deployment',
      'Study loop and batching implementations',
      'Adapt patterns to your specific use case',
      'Document customizations for team'
    ],
    pitfalls: [
      'Complex workflows require more setup time',
      'May need multiple credential configurations',
      'Requires understanding of advanced n8n concepts',
      'Not suitable for beginners without guidance',
      'Higher resource usage for execution',
      'More maintenance overhead than simple workflows'
    ],
    relatedTools: ['get_featured_templates', 'get_beginner_templates', 'get_ai_templates', 'get_template', 'list_collections']
  }
};
