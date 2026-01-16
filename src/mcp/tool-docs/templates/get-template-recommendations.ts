import { ToolDocumentation } from '../types';

export const getTemplateRecommendationsDoc: ToolDocumentation = {
  name: 'get_template_recommendations',
  category: 'templates',
  essentials: {
    description: 'Get AI-curated template recommendations based on user skill and preferences. Smart filtering by complexity.',
    keyParameters: ['description', 'userSkillLevel', 'preferredNodes'],
    example: 'get_template_recommendations({description: "automate customer support", userSkillLevel: "beginner"})',
    performance: 'Fast (<150ms) - Combines search + intelligent filtering',
    tips: [
      'Specify user skill level for appropriate complexity',
      'Use preferredNodes to boost templates with favorite tools',
      'Results are scored and ranked by relevance',
      'Beginner level shows only simple workflows'
    ]
  },
  full: {
    description: `Get intelligent template recommendations tailored to user skill level and preferences. This tool combines prompt-based search with smart filtering to recommend workflows that match the user's capabilities and preferred tools. It's the best starting point for finding suitable templates.`,
    parameters: {
      description: {
        type: 'string',
        required: true,
        description: 'Natural language description of what the user wants to build. Examples: "automate customer emails", "sync data between systems", "build a chatbot"'
      },
      userSkillLevel: {
        type: 'string',
        required: false,
        description: 'User skill level: "beginner" (only simple workflows), "intermediate" (simple + moderate), "advanced" (all). Default: "intermediate"'
      },
      preferredNodes: {
        type: 'array',
        required: false,
        description: 'Array of node types the user prefers or has experience with. Templates using these nodes are ranked higher. Example: ["Slack", "OpenAI"]'
      },
      limit: {
        type: 'number',
        required: false,
        description: 'Maximum number of recommendations. Default 10, max 30'
      }
    },
    returns: `Returns an object containing:
- recommendations: Ranked array of recommended templates
  - id: Template ID for retrieval
  - name: Workflow name
  - description: What the workflow does
  - complexity: simple/moderate/advanced (filtered by skill level)
  - estimatedSetupMinutes: Setup time estimate
  - nodes: Array of all nodes used
  - matchScore: Relevance score (higher = better match)
  - preferredNodeMatches: Count of user's preferred nodes present
- userProfile: Echo of skill level and preferences
- searchDescription: The processed description
- totalRecommendations: Number of recommendations returned`,
    examples: [
      'get_template_recommendations({description: "send notifications", userSkillLevel: "beginner"}) - Simple notification workflows',
      'get_template_recommendations({description: "AI chatbot", userSkillLevel: "intermediate", preferredNodes: ["OpenAI"]}) - Moderate AI workflows with OpenAI',
      'get_template_recommendations({description: "data processing", userSkillLevel: "advanced"}) - Advanced data workflows',
      'get_template_recommendations({description: "email automation", preferredNodes: ["Gmail", "Slack"]}) - Email workflows favoring Gmail/Slack',
      'get_template_recommendations({description: "webhook handler", userSkillLevel: "beginner", limit: 5}) - Top 5 simple webhook workflows'
    ],
    useCases: [
      'Personalized template recommendations for users',
      'Skill-appropriate workflow suggestions',
      'Learning path recommendations (start simple)',
      'Leverage user\'s existing tool knowledge',
      'Quick-start templates for new users'
    ],
    performance: `Good performance with intelligent filtering:
- Initial search: <50ms (FTS5)
- Filtering + scoring: <100ms
- Total: <150ms for most queries
- Results ranked by relevance and skill match`,
    bestPractices: [
      'Always specify userSkillLevel for better matches',
      'Use preferredNodes to leverage existing knowledge',
      'Start beginners with simple workflows to build confidence',
      'Review estimatedSetupMinutes for time expectations',
      'Check preferredNodeMatches to see tool alignment'
    ],
    pitfalls: [
      'Beginner level may return very few results for niche queries',
      'PreferredNodes boosts but doesn\'t guarantee those nodes',
      'Scoring is heuristic-based, not ML-powered',
      'Complexity filtering may exclude relevant workflows',
      'Recommendations don\'t account for credential availability'
    ],
    relatedTools: ['search_templates_by_prompt', 'find_templates_by_nodes', 'get_template', 'get_templates_for_task']
  }
};
