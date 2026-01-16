import { ToolDocumentation } from '../types';

export const searchTemplatesByPromptDoc: ToolDocumentation = {
  name: 'search_templates_by_prompt',
  category: 'templates',
  essentials: {
    description: 'Search 2,297+ templates by natural language prompt. Includes training dataset with rich context. Example: "send Slack when data changes".',
    keyParameters: ['prompt', 'complexity', 'maxSetupMinutes'],
    example: 'search_templates_by_prompt({prompt: "send Slack message when spreadsheet changes", complexity: "simple"})',
    performance: 'Very Fast (<50ms) - FTS5 full-text search on prompts',
    tips: [
      'Use natural language: "I want to..." or "Workflow that..."',
      'Specify tools/services: "using OpenAI", "with Postgres"',
      'Filter by complexity: simple/moderate/advanced',
      'Results include prompt context from training data'
    ]
  },
  full: {
    description: `Search workflow templates using natural language prompts. This tool searches across 2,297+ templates (399 from n8n.io + 1,898 from training dataset) using the original natural language descriptions. It provides better matching than keyword search because it understands workflow intent and context.`,
    parameters: {
      prompt: {
        type: 'string',
        required: true,
        description: 'Natural language description of what you want to build. Examples: "send Slack notification when database changes", "process incoming webhooks and store in Airtable", "AI chatbot with memory"'
      },
      complexity: {
        type: 'string',
        required: false,
        description: 'Filter by workflow complexity: "simple" (1-5 nodes), "moderate" (6-15 nodes), or "advanced" (15+ nodes). Default: all'
      },
      maxSetupMinutes: {
        type: 'number',
        required: false,
        description: 'Maximum estimated setup time in minutes. Filters out complex workflows requiring extensive configuration.'
      },
      requiredNodes: {
        type: 'array',
        required: false,
        description: 'Array of node types that MUST be included. Example: ["Slack", "HTTP Request"]. All specified nodes must be present.'
      },
      limit: {
        type: 'number',
        required: false,
        description: 'Maximum number of results. Default 20, max 100'
      }
    },
    returns: `Returns an object containing:
- templates: Array of matching templates with rich metadata
  - id: Template ID for retrieval
  - name: Workflow name
  - description: What the workflow does
  - prompt: Original natural language prompt (training dataset only)
  - complexity: simple/moderate/advanced
  - nodeCount: Number of nodes in workflow
  - estimatedSetupMinutes: Setup time estimate
  - requiredServices: External services needed (OpenAI, Postgres, etc.)
  - useCases: Categorized use cases
  - tags: Searchable tags
  - nodes: Array of all nodes used
  - source: 'n8n_io' or 'training_dataset'
- totalFound: Total matching templates
- searchContext: The processed search prompt`,
    examples: [
      'search_templates_by_prompt({prompt: "send Slack message when spreadsheet changes"}) - Find Google Sheets to Slack workflows',
      'search_templates_by_prompt({prompt: "AI chatbot with conversation memory", complexity: "moderate"}) - Find moderate AI chat workflows',
      'search_templates_by_prompt({prompt: "process webhook and save to database", maxSetupMinutes: 15}) - Quick webhook-to-DB workflows',
      'search_templates_by_prompt({prompt: "email automation", requiredNodes: ["Gmail", "OpenAI"]}) - Gmail workflows with AI',
      'search_templates_by_prompt({prompt: "schedule daily report"}) - Scheduled reporting workflows'
    ],
    useCases: [
      'Find workflows by describing what you want to build',
      'Discover templates matching your use case',
      'Get workflows filtered by complexity level',
      'Find quick-setup templates for rapid prototyping',
      'Explore AI workflows with specific capabilities'
    ],
    performance: `Excellent performance with FTS5 prompt indexing:
- Full-text search across 2,297 templates: <50ms
- Searches prompts, names, descriptions, and tags
- Relevance-based ranking
- Complexity and setup time filtering
- Source awareness (n8n.io vs training dataset)`,
    bestPractices: [
      'Use descriptive sentences: "I want to build..."',
      'Mention specific tools/services you plan to use',
      'Start with simple complexity for learning',
      'Check estimatedSetupMinutes for time expectations',
      'Review requiredServices to ensure you have access'
    ],
    pitfalls: [
      'Training dataset templates may lack full documentation',
      'Some templates require specific credentials/services',
      'Complexity is estimated - actual setup may vary',
      'Not all templates have been tested in production',
      'Prompt search is keyword-based, not semantic'
    ],
    relatedTools: ['find_templates_by_nodes', 'get_template_recommendations', 'get_template', 'search_templates']
  }
};
