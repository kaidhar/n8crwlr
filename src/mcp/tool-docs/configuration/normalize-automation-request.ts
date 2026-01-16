import { ToolDocumentation } from '../types';

export const normalizeAutomationRequestDoc: ToolDocumentation = {
  name: 'normalize_automation_request',
  category: 'configuration',
  essentials: {
    description: 'Convert natural language automation request into structured workflow specification. Returns trigger, actions, conditions with confidence scores. No LLM needed for 80%+ of requests.',
    keyParameters: ['request'],
    example: 'normalize_automation_request({request: "Send Slack message when webhook received"})',
    performance: '<100ms pattern-based',
    tips: [
      'Use specific service names (Slack, Gmail, HTTP)',
      'Include trigger words (when, every, schedule)',
      'Mention operations (send, get, post, query)',
      'Returns confidence score + requiresLLM flag'
    ]
  },
  full: {
    description: 'Converts natural language automation requests into structured n8n workflow specifications using pattern-based intent classification and entity extraction. Handles 80%+ of requests without LLM, with automatic fallback flag for complex cases. Returns structured workflow components (trigger, conditions, actions, transforms) with confidence scores and suggestions.',
    parameters: {
      request: {
        type: 'string',
        required: true,
        description: 'Natural language description of automation (e.g., "Send Slack message when webhook is received")'
      }
    },
    returns: `{
  intent: string (e.g., "webhook_to_notification"),
  confidence: number (0-1),
  trigger?: { type, service, nodeType, displayName, confidence },
  conditions?: [{ type, nodeType, displayName, confidence }],
  actions?: [{ type, service, nodeType, displayName, operation, confidence }],
  transforms?: [{ type, nodeType, displayName, confidence }],
  requiresLLM: boolean (true if confidence < 0.7),
  rawRequest: string,
  suggestions?: [string] (helpful tips)
}`,
    examples: [
      `normalize_automation_request({
  request: "Send a Slack message when a webhook is received"
})
→ {
  intent: "webhook_to_notification",
  confidence: 0.95,
  trigger: { type: "trigger", nodeType: "n8n-nodes-base.webhook", displayName: "Webhook" },
  actions: [{ type: "notification", nodeType: "n8n-nodes-base.slack", operation: "post" }],
  requiresLLM: false
}`,
      `normalize_automation_request({
  request: "Query database every hour and send email if results found"
})
→ {
  intent: "scheduled_trigger",
  confidence: 0.88,
  trigger: { type: "trigger", nodeType: "n8n-nodes-base.scheduleTrigger" },
  actions: [
    { type: "action", nodeType: "n8n-nodes-base.postgres", operation: "query" },
    { type: "notification", nodeType: "n8n-nodes-base.gmail", operation: "send" }
  ],
  conditions: [{ type: "condition", nodeType: "n8n-nodes-base.if" }],
  requiresLLM: false
}`,
      `normalize_automation_request({
  request: "Call the weather API"
})
→ {
  intent: "http_request",
  confidence: 0.82,
  actions: [{ type: "action", nodeType: "n8n-nodes-base.httpRequest" }],
  requiresLLM: false,
  suggestions: ["Add a trigger (webhook, schedule, or manual) to start the workflow"]
}`
    ],
    useCases: [
      'Preprocessing user requests before workflow creation',
      'Intent classification for automation assistants',
      'Extracting structured data from natural language',
      'Determining if LLM is needed for complex requests',
      'Providing workflow suggestions to users'
    ],
    performance: 'Pattern-based: <100ms for 80%+ of requests. No external API calls or LLM required.',
    bestPractices: [
      'Use specific service names: "Slack" instead of "chat app"',
      'Include trigger keywords: "when", "every", "schedule", "on"',
      'Mention operations explicitly: "send", "get", "post", "query"',
      'Check confidence score - if <0.7, request may be too complex',
      'Use requiresLLM flag to decide if LLM fallback is needed',
      'Review suggestions array for missing components',
      'Combine with get_templates_for_task for full workflow scaffold'
    ],
    pitfalls: [
      'Vague requests reduce confidence (e.g., "do something with data")',
      'Uncommon service names may not be detected',
      'Complex multi-step logic may need LLM (confidence <0.7)',
      'Entity extraction favors popular services',
      'Does not validate if service is actually available'
    ],
    relatedTools: [
      'get_templates_for_task',
      'list_tasks',
      'search_nodes',
      'n8n_create_workflow',
      'validate_workflow'
    ]
  }
};
