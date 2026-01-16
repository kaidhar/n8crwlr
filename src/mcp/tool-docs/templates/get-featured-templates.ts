import { ToolDocumentation } from '../types';

export const getFeaturedTemplatesDoc: ToolDocumentation = {
  name: 'get_featured_templates',
  category: 'templates',
  essentials: {
    description: 'Get top 50 curated templates. Handpicked for quality, diversity, and practical value. Start here for best examples.',
    keyParameters: ['limit', 'offset'],
    example: 'get_featured_templates({limit: 20})',
    performance: 'Fast (<50ms) - indexed query',
    tips: [
      'Start with featured templates when exploring workflows',
      'These templates are curated for quality and diversity',
      'Covers wide range of use cases and complexity levels',
      'Updated during database rebuild process'
    ]
  },
  full: {
    description: `Returns the top 50 curated templates selected for their quality, practical value, and diversity. These templates are handpicked based on:
- Popularity (view count and verified authors)
- Node diversity (covering many use cases)
- Complexity balance (mix of simple and advanced)
- Common patterns (using widely-used nodes)
- Production readiness (well-tested workflows)

The featured collection is automatically curated during database updates and provides the best starting point for discovering n8n workflows.`,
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
  - description: What the workflow does
  - author: Creator information
  - nodes: Array of node types used
  - views: Popularity metric
  - created: Creation date
  - url: Link to template on n8n.io
- total: Total number of featured templates
- limit: Number of items returned
- offset: Current pagination offset
- hasMore: Boolean indicating if more results available`,
    examples: [
      'get_featured_templates({limit: 10}) - Get first 10 featured templates',
      'get_featured_templates({limit: 20, offset: 20}) - Get next 20 templates',
      'get_featured_templates() - Get all 50 featured templates'
    ],
    useCases: [
      'Discover best-in-class workflow examples',
      'Find inspiration for automation projects',
      'Learn workflow patterns from quality examples',
      'Quick start guide to n8n capabilities',
      'Browse diverse use cases efficiently'
    ],
    performance: `Optimized performance with indexed queries:
- Query time: <20ms (indexed on featured column)
- Decompression: <30ms per template
- Total response time: <50ms for 10 templates
- No network calls (local database)`,
    bestPractices: [
      'Start with featured templates before searching',
      'Use pagination for better performance',
      'Combine with get_template to get full workflow JSON',
      'Check node types before selecting template',
      'Use limit parameter to reduce response size'
    ],
    pitfalls: [
      'Featured list is static between database rebuilds',
      'Some featured templates may be complex for beginners',
      'Template popularity doesn\'t guarantee compatibility',
      'Featured templates cover broad use cases, not specialized ones'
    ],
    relatedTools: ['get_beginner_templates', 'get_advanced_templates', 'get_ai_templates', 'get_template', 'list_collections']
  }
};
