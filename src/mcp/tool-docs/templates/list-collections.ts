import { ToolDocumentation } from '../types';

export const listCollectionsDoc: ToolDocumentation = {
  name: 'list_collections',
  category: 'templates',
  essentials: {
    description: 'List all available template collections. Shows what curated collections exist and how many templates in each.',
    keyParameters: [],
    example: 'list_collections({})',
    performance: 'Very fast (<10ms) - simple query',
    tips: [
      'Use to discover available collections',
      'Shows collection names and template counts',
      'Helps choose which collection tool to use',
      'Collections include: featured, beginner, advanced, ai, service-specific'
    ]
  },
  full: {
    description: `Returns a list of all available template collections with their sizes. Collections are curated groups of templates organized by:
- Skill level: beginner, advanced
- Purpose: featured (top 50), ai (AI automation)
- Service: slack, google-sheets, airtable, discord, notion, github, gmail

Collections are automatically generated during database updates using curation algorithms that select templates based on quality, complexity, and use case.`,
    parameters: {},
    returns: `Returns an object containing:
- collections: Array of collection information:
  - name: Collection identifier (e.g., "featured", "beginner", "slack")
  - description: What the collection contains
  - count: Number of templates in collection
- total_collections: Total number of available collections`,
    examples: [
      'list_collections({}) - Get all available collections',
      'Then use: get_featured_templates(), get_beginner_templates(), etc.'
    ],
    useCases: [
      'Discover available template collections',
      'Choose appropriate collection for skill level',
      'Find service-specific collections',
      'Overview of template organization',
      'Decide which get_X_templates tool to use'
    ],
    performance: `Very fast performance:
- Query time: <5ms
- No decompression needed
- Total response time: <10ms
- Cached collection list`,
    bestPractices: [
      'Start with list_collections to see what is available',
      'Use featured collection for general exploration',
      'Use beginner collection when learning n8n',
      'Use service collections for specific integrations',
      'Check collection sizes to estimate browsing time'
    ],
    pitfalls: [
      'Collection contents are static between database rebuilds',
      'Template counts may change with database updates',
      'Collections overlap (same template can be in multiple collections)'
    ],
    relatedTools: ['get_featured_templates', 'get_beginner_templates', 'get_advanced_templates', 'get_ai_templates', 'get_templates_by_service']
  }
};
