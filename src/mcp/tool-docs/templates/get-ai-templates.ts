import { ToolDocumentation } from '../types';

export const getAITemplatesDoc: ToolDocumentation = {
  name: 'get_ai_templates',
  category: 'templates',
  essentials: {
    description: 'Get 30 AI automation templates. Uses OpenAI, LangChain, AI agents. Learn AI integration patterns and prompt engineering.',
    keyParameters: ['limit', 'offset'],
    example: 'get_ai_templates({limit: 20})',
    performance: 'Fast (<50ms) - indexed query',
    tips: [
      'Best for AI/LLM integration examples',
      'Includes OpenAI, LangChain, AI agents',
      'Shows memory and tool usage patterns',
      'Great for learning prompt engineering in workflows'
    ]
  },
  full: {
    description: `Returns 30 AI automation templates curated for artificial intelligence and LLM integration. Selection criteria:
- AI nodes: OpenAI, LangChain chat models, AI agents
- Agent patterns: Tool usage, memory, workflow agents
- Prompt engineering: Good examples of prompt design
- Memory management: Buffer windows, conversation history
- Tool integration: Combining AI with other services

Perfect for:
- Building AI-powered automations
- Learning LangChain integration in n8n
- Understanding AI agent patterns
- Prompt engineering examples
- RAG (Retrieval Augmented Generation) workflows
- Chatbot and assistant implementations`,
    parameters: {
      limit: {
        type: 'number',
        required: false,
        description: 'Maximum templates to return (default: 30, max: 30)',
        default: 30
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
  - description: AI workflow explanation
  - author: Creator information
  - nodes: Array of node types (includes AI nodes)
  - views: Popularity metric
  - created: Creation date
  - url: Link to template on n8n.io
- total: Total number of AI templates (30)
- limit: Number of items returned
- offset: Current pagination offset
- hasMore: Boolean indicating if more results available`,
    examples: [
      'get_ai_templates({limit: 10}) - Get first 10 AI automation templates',
      'get_ai_templates() - Get all 30 AI-powered workflows'
    ],
    useCases: [
      'Building chatbots and AI assistants',
      'Implementing RAG systems with n8n',
      'AI agent workflows with tools',
      'Automated content generation',
      'Sentiment analysis and classification',
      'Document processing with AI',
      'Multi-step AI reasoning workflows',
      'Learning LangChain patterns in n8n'
    ],
    performance: `Optimized performance with indexed queries:
- Query time: <20ms (indexed on collection and ai_nodes)
- Decompression: <30ms per template
- Total response time: <50ms for 10 templates
- No network calls (local database)`,
    bestPractices: [
      'Review API costs before running AI workflows',
      'Test prompts with small datasets first',
      'Understand token limits for LLM models',
      'Implement error handling for API failures',
      'Use memory wisely to manage costs',
      'Consider rate limits for AI services',
      'Monitor and log AI responses for quality'
    ],
    pitfalls: [
      'AI workflows can be expensive (API costs)',
      'Requires OpenAI or other AI service credentials',
      'Prompts may need tuning for your use case',
      'Token limits can cause truncation',
      'Rate limiting may affect execution',
      'Results can be non-deterministic',
      'Cold start times for agent initialization'
    ],
    relatedTools: ['get_featured_templates', 'get_advanced_templates', 'list_ai_tools', 'get_template', 'list_collections']
  }
};
