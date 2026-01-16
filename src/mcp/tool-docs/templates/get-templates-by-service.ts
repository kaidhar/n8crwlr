import { ToolDocumentation } from '../types';

export const getTemplatesByServiceDoc: ToolDocumentation = {
  name: 'get_templates_by_service',
  category: 'templates',
  essentials: {
    description: 'Get templates for specific service (Slack, Google Sheets, etc.). Find integration examples for popular services.',
    keyParameters: ['service', 'limit'],
    example: 'get_templates_by_service({service: "slack", limit: 20})',
    performance: 'Fast (<50ms) - indexed query',
    tips: [
      'Available services: slack, google-sheets, airtable, discord, notion, github, gmail',
      'Each service has 10-20 curated templates',
      'Best for learning service-specific integration patterns',
      'Templates sorted by popularity and simplicity'
    ]
  },
  full: {
    description: `Returns curated templates for a specific service integration. Each service collection contains 10-20 templates showing various use cases and patterns for that service.

Available services:
- slack: Slack messaging and notifications (20 templates)
- google-sheets: Google Sheets data operations (20 templates)
- airtable: Airtable database operations (15 templates)
- discord: Discord bot and messaging (10 templates)
- notion: Notion workspace integration (15 templates)
- github: GitHub repository operations (15 templates)
- gmail: Gmail email automation (15 templates)

Selection criteria:
- Primary focus on specified service
- Practical, common use cases
- Clear documentation
- Mix of simple and moderate complexity
- Production-ready patterns`,
    parameters: {
      service: {
        type: 'string',
        required: true,
        description: 'Service name: slack, google-sheets, airtable, discord, notion, github, or gmail'
      },
      limit: {
        type: 'number',
        required: false,
        description: 'Maximum templates to return (default: 20)',
        default: 20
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
  - description: Integration use case
  - author: Creator information
  - nodes: Array of node types (includes service nodes)
  - views: Popularity metric
  - created: Creation date
  - url: Link to template on n8n.io
- total: Total number of templates for this service
- limit: Number of items returned
- offset: Current pagination offset
- hasMore: Boolean indicating if more results available`,
    examples: [
      'get_templates_by_service({service: "slack", limit: 10}) - Get 10 Slack templates',
      'get_templates_by_service({service: "google-sheets"}) - Get all Google Sheets templates',
      'get_templates_by_service({service: "notion", limit: 5}) - Get 5 Notion templates'
    ],
    useCases: [
      'Learn service-specific integration patterns',
      'Find examples for your integration project',
      'Discover common use cases for a service',
      'Compare different approaches to same service',
      'Quick start guide for service integration',
      'Study authentication patterns',
      'Understand API usage best practices'
    ],
    performance: `Optimized performance with indexed queries:
- Query time: <20ms (indexed on collection column)
- Decompression: <30ms per template
- Total response time: <50ms for 10 templates
- No network calls (local database)`,
    bestPractices: [
      'Review service credentials needed before starting',
      'Check API rate limits for the service',
      'Test with sample data first',
      'Study error handling in templates',
      'Understand service-specific quirks',
      'Review template creation dates for API changes',
      'Combine with get_node_info for detailed node docs'
    ],
    pitfalls: [
      'Service APIs may have changed since template creation',
      'Requires service-specific credentials',
      'Rate limits may affect template execution',
      'Some services have regional restrictions',
      'Free tier limitations may apply',
      'API versioning can affect compatibility'
    ],
    relatedTools: ['get_featured_templates', 'list_collections', 'get_template', 'get_node_info', 'search_nodes']
  }
};
