/**
 * Prompt Analyzer - Extracts metadata from natural language workflow prompts
 * Used for workflow dump files that contain prompt/answer pairs
 */

import { logger } from './logger';

export interface PromptMetadata {
  category: string;
  complexity: 'simple' | 'moderate' | 'advanced';
  estimatedSetupMinutes: number;
  requiredServices: string[];
  useCases: string[];
  tags: string[];
}

/**
 * Analyzes a natural language prompt to extract metadata
 * @param prompt - The natural language description of the workflow
 * @returns Extracted metadata
 */
export function analyzePrompt(prompt: string): PromptMetadata {
  const lowerPrompt = prompt.toLowerCase();

  return {
    category: inferCategory(lowerPrompt),
    complexity: inferComplexity(prompt),
    estimatedSetupMinutes: estimateSetupTime(lowerPrompt),
    requiredServices: extractServices(lowerPrompt),
    useCases: extractUseCases(prompt),
    tags: extractTags(lowerPrompt),
  };
}

/**
 * Infer the category from prompt keywords
 */
function inferCategory(lowerPrompt: string): string {
  const categories: Record<string, string[]> = {
    ai: [
      'ai', 'openai', 'anthropic', 'langchain', 'embeddings', 'vector',
      'rag', 'agent', 'llm', 'gpt', 'claude', 'chat model', 'memory'
    ],
    'data-processing': [
      'process', 'transform', 'parse', 'extract', 'filter', 'aggregate',
      'map', 'reduce', 'split', 'merge', 'clean'
    ],
    automation: [
      'automate', 'schedule', 'trigger', 'cron', 'webhook', 'monitor',
      'poll', 'watch', 'alert', 'notify'
    ],
    integration: [
      'sync', 'connect', 'integrate', 'api', 'crm', 'erp', 'database',
      'spreadsheet', 'sheet'
    ],
    communication: [
      'email', 'slack', 'discord', 'telegram', 'sms', 'message', 'notification',
      'send', 'post'
    ],
    'e-commerce': [
      'shopify', 'woocommerce', 'stripe', 'payment', 'order', 'product',
      'inventory', 'customer'
    ],
    marketing: [
      'mailchimp', 'hubspot', 'campaign', 'lead', 'subscriber', 'analytics',
      'tracking', 'conversion'
    ],
    'project-management': [
      'jira', 'trello', 'asana', 'notion', 'task', 'ticket', 'issue',
      'project', 'board'
    ],
  };

  for (const [category, keywords] of Object.entries(categories)) {
    if (keywords.some(keyword => lowerPrompt.includes(keyword))) {
      return category;
    }
  }

  return 'general';
}

/**
 * Infer complexity based on prompt length and structure
 */
function inferComplexity(prompt: string): 'simple' | 'moderate' | 'advanced' {
  const words = prompt.split(/\s+/).length;
  const sentenceCount = (prompt.match(/[.!?]+/g) || []).length;

  // Check for complexity indicators
  const complexityIndicators = {
    advanced: [
      'concurrent', 'parallel', 'nested', 'recursive', 'conditional branching',
      'error handling', 'retry logic', 'rate limiting', 'batch processing',
      'sub-workflow', 'multiple api', 'aggregat', 'transform'
    ],
    moderate: [
      'then', 'after', 'once', 'when', 'if', 'else', 'loop', 'iterate',
      'multiple', 'several', 'various'
    ],
  };

  const lowerPrompt = prompt.toLowerCase();

  // Check for advanced indicators
  if (complexityIndicators.advanced.some(indicator => lowerPrompt.includes(indicator))) {
    return 'advanced';
  }

  // Check for moderate indicators or medium length
  if (
    complexityIndicators.moderate.some(indicator => lowerPrompt.includes(indicator)) ||
    words > 50 ||
    sentenceCount > 3
  ) {
    return 'moderate';
  }

  return 'simple';
}

/**
 * Estimate setup time based on complexity and service count
 */
function estimateSetupTime(lowerPrompt: string): number {
  const services = extractServices(lowerPrompt);
  const serviceCount = services.length;

  // Base time
  let minutes = 10;

  // Add time per service
  minutes += serviceCount * 5;

  // Add time for specific complex operations
  if (lowerPrompt.includes('embeddings') || lowerPrompt.includes('vector')) {
    minutes += 15;
  }
  if (lowerPrompt.includes('agent') || lowerPrompt.includes('rag')) {
    minutes += 10;
  }
  if (lowerPrompt.includes('database') || lowerPrompt.includes('sql')) {
    minutes += 10;
  }

  return Math.min(minutes, 60); // Cap at 60 minutes
}

/**
 * Extract service names from the prompt
 */
function extractServices(lowerPrompt: string): string[] {
  const services: string[] = [];

  const servicePatterns: Record<string, string[]> = {
    openai: ['openai', 'gpt', 'chatgpt'],
    anthropic: ['anthropic', 'claude'],
    pinecone: ['pinecone'],
    weaviate: ['weaviate'],
    qdrant: ['qdrant'],
    supabase: ['supabase'],
    postgres: ['postgres', 'postgresql'],
    mysql: ['mysql'],
    mongodb: ['mongodb', 'mongo'],
    redis: ['redis'],
    slack: ['slack'],
    discord: ['discord'],
    telegram: ['telegram'],
    gmail: ['gmail', 'google mail'],
    sheets: ['google sheet', 'sheets', 'spreadsheet'],
    drive: ['google drive', 'gdrive'],
    notion: ['notion'],
    airtable: ['airtable'],
    stripe: ['stripe'],
    shopify: ['shopify'],
    hubspot: ['hubspot'],
    salesforce: ['salesforce'],
    jira: ['jira'],
    github: ['github'],
    gitlab: ['gitlab'],
  };

  for (const [service, patterns] of Object.entries(servicePatterns)) {
    if (patterns.some(pattern => lowerPrompt.includes(pattern))) {
      services.push(service);
    }
  }

  return [...new Set(services)]; // Remove duplicates
}

/**
 * Extract use cases from the prompt
 */
function extractUseCases(prompt: string): string[] {
  const useCases: string[] = [];
  const firstSentence = prompt.split(/[.!?]/)[0] || prompt;

  // Try to extract the main action/purpose
  const actionPatterns = [
    /(?:automate|create|build|set up|implement|generate)\s+(?:a\s+)?(.+?)(?:\.|$)/i,
    /(?:workflow|system|process)\s+(?:to|for)\s+(.+?)(?:\.|$)/i,
    /need\s+(?:a\s+)?(.+?)(?:\.|$)/i,
  ];

  for (const pattern of actionPatterns) {
    const match = firstSentence.match(pattern);
    if (match && match[1]) {
      useCases.push(match[1].trim());
      break;
    }
  }

  if (useCases.length === 0) {
    useCases.push('Workflow automation');
  }

  return useCases;
}

/**
 * Extract tags from the prompt
 */
function extractTags(lowerPrompt: string): string[] {
  const tags: string[] = [];

  const tagPatterns: Record<string, string[]> = {
    'webhook': ['webhook'],
    'scheduled': ['schedule', 'cron', 'daily', 'weekly', 'monthly'],
    'real-time': ['real-time', 'realtime', 'instant', 'immediate'],
    'batch': ['batch', 'bulk', 'multiple'],
    'error-handling': ['error', 'retry', 'fallback'],
    'ai': ['ai', 'llm', 'agent', 'rag'],
    'database': ['database', 'sql', 'postgres', 'mysql', 'mongodb'],
    'api': ['api', 'rest', 'graphql', 'endpoint'],
    'notification': ['notify', 'alert', 'message', 'email', 'slack'],
    'data-sync': ['sync', 'synchroniz', 'mirror', 'replicate'],
  };

  for (const [tag, patterns] of Object.entries(tagPatterns)) {
    if (patterns.some(pattern => lowerPrompt.includes(pattern))) {
      tags.push(tag);
    }
  }

  return tags;
}

/**
 * Clean and normalize prompt text for storage
 */
export function cleanPromptText(prompt: string): string {
  // Remove instructional prefixes
  let cleaned = prompt
    .replace(/^You are a powerful n8n expert\.\s*/i, '')
    .replace(/^Only return the JSON of the workflow\.\s*/i, '')
    .replace(/^Do not add any additional text\.\s*/i, '')
    .replace(/^I need a n8n workflow\s+/i, '')
    .replace(/^(?:Create|Build|Generate)\s+a\s+n8n\s+workflow\s+/i, '');

  // Normalize whitespace
  cleaned = cleaned.replace(/\s+/g, ' ').trim();

  // Capitalize first letter
  if (cleaned.length > 0) {
    cleaned = cleaned.charAt(0).toUpperCase() + cleaned.slice(1);
  }

  return cleaned;
}
