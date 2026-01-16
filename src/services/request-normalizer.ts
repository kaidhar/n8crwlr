/**
 * Request Normalizer Service
 *
 * Converts natural language automation requests into structured n8n workflow specifications.
 * Uses pattern-based approach for 80%+ of requests, avoiding LLM dependency.
 *
 * @example
 * Input: "Send a Slack message when a webhook is received"
 * Output: {
 *   intent: "webhook_to_notification",
 *   confidence: 0.95,
 *   trigger: { type: "webhook", service: "nodes-base.webhook" },
 *   actions: [{ type: "notification", service: "nodes-base.slack", operation: "post" }]
 * }
 */

import { NodeRepository } from '../database/node-repository';
import { NodeSimilarityService } from './node-similarity-service';
import { TaskTemplates } from './task-templates';

export interface NormalizedRequest {
  intent: string;
  confidence: number;
  trigger?: NodeSpec;
  conditions?: NodeSpec[];
  actions?: NodeSpec[];
  transforms?: NodeSpec[];
  requiresLLM: boolean;
  rawRequest: string;
  suggestions?: string[];
}

export interface NodeSpec {
  type: 'trigger' | 'condition' | 'action' | 'transform' | 'notification' | 'error_handler';
  service?: string;
  operation?: string;
  nodeType?: string;
  displayName?: string;
  parameters?: Record<string, any>;
  confidence: number;
}

interface IntentPattern {
  pattern: RegExp;
  intent: string;
  confidence: number;
  category: 'trigger' | 'condition' | 'action' | 'transform';
}

interface ServicePattern {
  keywords: string[];
  nodeType: string;
  displayName: string;
  operations?: Record<string, string[]>;
}

export class RequestNormalizer {
  private readonly repository: NodeRepository;
  private readonly similarityService: NodeSimilarityService;

  // Intent classification patterns
  private readonly intentPatterns: IntentPattern[] = [
    // Webhook-based patterns
    { pattern: /(?:when|whenever|if).*webhook.*(?:receive|trigger|call)/i, intent: 'webhook_trigger', confidence: 0.95, category: 'trigger' },
    { pattern: /receive.*webhook/i, intent: 'webhook_trigger', confidence: 0.9, category: 'trigger' },

    // Schedule-based patterns
    { pattern: /(?:every|schedule|cron|daily|hourly|weekly)/i, intent: 'scheduled_trigger', confidence: 0.9, category: 'trigger' },
    { pattern: /run.*(?:at|every)/i, intent: 'scheduled_trigger', confidence: 0.85, category: 'trigger' },

    // Manual trigger
    { pattern: /(?:manual|button|click|start)/i, intent: 'manual_trigger', confidence: 0.8, category: 'trigger' },

    // Conditional patterns
    { pattern: /(?:if|when|check|condition|based on)/i, intent: 'conditional_logic', confidence: 0.85, category: 'condition' },
    { pattern: /(?:filter|only if|exclude|include)/i, intent: 'filter_data', confidence: 0.9, category: 'condition' },

    // Action patterns - Notifications
    { pattern: /send.*(?:slack|message|notification)/i, intent: 'send_notification', confidence: 0.95, category: 'action' },
    { pattern: /send.*email/i, intent: 'send_email', confidence: 0.95, category: 'action' },
    { pattern: /notify|alert/i, intent: 'send_notification', confidence: 0.8, category: 'action' },

    // Action patterns - HTTP
    { pattern: /(?:call|request|fetch|get|post|put).*(?:api|http|endpoint|url)/i, intent: 'http_request', confidence: 0.9, category: 'action' },
    { pattern: /api.*call/i, intent: 'http_request', confidence: 0.9, category: 'action' },

    // Action patterns - Database
    { pattern: /(?:query|insert|update|delete|store|save).*(?:database|db|table|record)/i, intent: 'database_operation', confidence: 0.9, category: 'action' },
    { pattern: /database.*(?:query|insert|update)/i, intent: 'database_operation', confidence: 0.9, category: 'action' },

    // Transform patterns
    { pattern: /(?:transform|convert|parse|format|map|change)/i, intent: 'transform_data', confidence: 0.85, category: 'transform' },
    { pattern: /(?:merge|combine|join|aggregate)/i, intent: 'merge_data', confidence: 0.85, category: 'transform' },
  ];

  // Service detection patterns
  private readonly servicePatterns: ServicePattern[] = [
    {
      keywords: ['slack'],
      nodeType: 'n8n-nodes-base.slack',
      displayName: 'Slack',
      operations: {
        send: ['send', 'post', 'message', 'notify'],
        get: ['get', 'read', 'fetch', 'retrieve'],
      },
    },
    {
      keywords: ['gmail', 'email', 'mail'],
      nodeType: 'n8n-nodes-base.gmail',
      displayName: 'Gmail',
      operations: {
        send: ['send', 'compose'],
        get: ['get', 'read', 'list'],
      },
    },
    {
      keywords: ['http', 'api', 'rest', 'endpoint'],
      nodeType: 'n8n-nodes-base.httpRequest',
      displayName: 'HTTP Request',
      operations: {
        get: ['get', 'fetch', 'retrieve'],
        post: ['post', 'create', 'send'],
        put: ['put', 'update'],
        delete: ['delete', 'remove'],
      },
    },
    {
      keywords: ['webhook'],
      nodeType: 'n8n-nodes-base.webhook',
      displayName: 'Webhook',
      operations: {
        receive: ['receive', 'listen', 'trigger'],
      },
    },
    {
      keywords: ['postgres', 'postgresql', 'database', 'db'],
      nodeType: 'n8n-nodes-base.postgres',
      displayName: 'Postgres',
      operations: {
        query: ['query', 'select', 'get'],
        insert: ['insert', 'create', 'add'],
        update: ['update', 'modify'],
        delete: ['delete', 'remove'],
      },
    },
    {
      keywords: ['google sheets', 'sheets', 'spreadsheet'],
      nodeType: 'n8n-nodes-base.googleSheets',
      displayName: 'Google Sheets',
      operations: {
        append: ['append', 'add', 'insert'],
        read: ['read', 'get', 'lookup'],
        update: ['update', 'modify'],
      },
    },
    {
      keywords: ['discord'],
      nodeType: 'n8n-nodes-base.discord',
      displayName: 'Discord',
      operations: {
        send: ['send', 'post', 'message'],
      },
    },
  ];

  constructor(repository: NodeRepository) {
    this.repository = repository;
    this.similarityService = new NodeSimilarityService(repository);
  }

  /**
   * Normalize a natural language automation request into structured format
   */
  normalize(request: string): NormalizedRequest {
    const normalized = request.toLowerCase().trim();

    // Step 1: Classify intent
    const intent = this.classifyIntent(normalized);

    // Step 2: Extract entities (services and operations)
    const entities = this.extractEntities(normalized);

    // Step 3: Match to workflow structure
    const structure = this.buildWorkflowStructure(intent, entities, normalized);

    // Step 4: Calculate overall confidence
    const confidence = this.calculateConfidence(intent, entities, structure);

    // Step 5: Determine if LLM is needed
    const requiresLLM = confidence < 0.7;

    return {
      intent: intent.intent,
      confidence,
      trigger: structure.trigger,
      conditions: structure.conditions,
      actions: structure.actions,
      transforms: structure.transforms,
      requiresLLM,
      rawRequest: request,
      suggestions: this.generateSuggestions(structure, confidence),
    };
  }

  /**
   * Classify the intent of the request
   */
  private classifyIntent(request: string): { intent: string; confidence: number; category: string } {
    let bestMatch = { intent: 'unknown', confidence: 0, category: 'action' };

    for (const pattern of this.intentPatterns) {
      if (pattern.pattern.test(request)) {
        if (pattern.confidence > bestMatch.confidence) {
          bestMatch = {
            intent: pattern.intent,
            confidence: pattern.confidence,
            category: pattern.category,
          };
        }
      }
    }

    return bestMatch;
  }

  /**
   * Extract service names and operations from request
   */
  private extractEntities(request: string): Array<{
    service: string;
    nodeType: string;
    displayName: string;
    operation?: string;
    confidence: number;
  }> {
    const entities: Array<{
      service: string;
      nodeType: string;
      displayName: string;
      operation?: string;
      confidence: number;
    }> = [];

    for (const servicePattern of this.servicePatterns) {
      for (const keyword of servicePattern.keywords) {
        if (request.includes(keyword)) {
          // Detect operation
          let operation: string | undefined;
          let operationConfidence = 0.5;

          if (servicePattern.operations) {
            for (const [op, keywords] of Object.entries(servicePattern.operations)) {
              for (const opKeyword of keywords) {
                if (request.includes(opKeyword)) {
                  operation = op;
                  operationConfidence = 0.9;
                  break;
                }
              }
              if (operation) break;
            }
          }

          entities.push({
            service: keyword,
            nodeType: servicePattern.nodeType,
            displayName: servicePattern.displayName,
            operation,
            confidence: operationConfidence,
          });
        }
      }
    }

    return entities;
  }

  /**
   * Build workflow structure from intent and entities
   */
  private buildWorkflowStructure(
    intent: { intent: string; confidence: number; category: string },
    entities: Array<{
      service: string;
      nodeType: string;
      displayName: string;
      operation?: string;
      confidence: number;
    }>,
    request: string
  ): {
    trigger?: NodeSpec;
    conditions?: NodeSpec[];
    actions?: NodeSpec[];
    transforms?: NodeSpec[];
  } {
    const structure: {
      trigger?: NodeSpec;
      conditions?: NodeSpec[];
      actions?: NodeSpec[];
      transforms?: NodeSpec[];
    } = {
      conditions: [],
      actions: [],
      transforms: [],
    };

    // Identify trigger
    if (intent.intent === 'webhook_trigger') {
      structure.trigger = {
        type: 'trigger',
        service: 'webhook',
        nodeType: 'n8n-nodes-base.webhook',
        displayName: 'Webhook',
        confidence: intent.confidence,
      };
    } else if (intent.intent === 'scheduled_trigger') {
      structure.trigger = {
        type: 'trigger',
        service: 'schedule',
        nodeType: 'n8n-nodes-base.scheduleTrigger',
        displayName: 'Schedule Trigger',
        confidence: intent.confidence,
      };
    } else if (intent.intent === 'manual_trigger') {
      structure.trigger = {
        type: 'trigger',
        service: 'manual',
        nodeType: 'n8n-nodes-base.manualTrigger',
        displayName: 'Manual Trigger',
        confidence: intent.confidence,
      };
    }

    // Identify conditions
    if (intent.intent === 'conditional_logic' || intent.intent === 'filter_data') {
      structure.conditions = [
        {
          type: 'condition',
          nodeType: intent.intent === 'filter_data' ? 'n8n-nodes-base.filter' : 'n8n-nodes-base.if',
          displayName: intent.intent === 'filter_data' ? 'Filter' : 'IF',
          confidence: intent.confidence,
        },
      ];
    }

    // Map entities to actions/transforms
    for (const entity of entities) {
      const nodeSpec: NodeSpec = {
        type: 'action',
        service: entity.service,
        nodeType: entity.nodeType,
        displayName: entity.displayName,
        operation: entity.operation,
        confidence: entity.confidence,
      };

      // Classify as action or transform
      if (intent.category === 'transform' || entity.nodeType.includes('set') || entity.nodeType.includes('merge')) {
        nodeSpec.type = 'transform';
        structure.transforms!.push(nodeSpec);
      } else {
        structure.actions!.push(nodeSpec);
      }
    }

    // Add notification if intent suggests it
    if (intent.intent === 'send_notification' || intent.intent === 'send_email') {
      const hasNotificationNode = entities.some(e =>
        e.nodeType.includes('slack') || e.nodeType.includes('gmail') || e.nodeType.includes('discord')
      );

      if (!hasNotificationNode) {
        // Suggest Slack as default notification
        structure.actions!.push({
          type: 'notification',
          service: 'slack',
          nodeType: 'n8n-nodes-base.slack',
          displayName: 'Slack',
          operation: 'post',
          confidence: 0.6,
        });
      }
    }

    // Add HTTP Request if API call detected but no specific service
    if (intent.intent === 'http_request' && entities.length === 0) {
      structure.actions!.push({
        type: 'action',
        service: 'http',
        nodeType: 'n8n-nodes-base.httpRequest',
        displayName: 'HTTP Request',
        confidence: 0.8,
      });
    }

    return structure;
  }

  /**
   * Calculate overall confidence score
   */
  private calculateConfidence(
    intent: { intent: string; confidence: number },
    entities: any[],
    structure: any
  ): number {
    let score = intent.confidence * 0.4; // Intent weight: 40%

    // Entity detection weight: 40%
    if (entities.length > 0) {
      const avgEntityConfidence = entities.reduce((sum, e) => sum + e.confidence, 0) / entities.length;
      score += avgEntityConfidence * 0.4;
    } else {
      score += 0.2; // Partial score if no entities but structure exists
    }

    // Structure completeness weight: 20%
    let structureScore = 0;
    if (structure.trigger) structureScore += 0.5;
    if (structure.actions && structure.actions.length > 0) structureScore += 0.5;
    score += structureScore * 0.2;

    return Math.min(score, 1.0);
  }

  /**
   * Generate helpful suggestions based on normalized result
   */
  private generateSuggestions(structure: any, confidence: number): string[] {
    const suggestions: string[] = [];

    if (!structure.trigger) {
      suggestions.push('Add a trigger (webhook, schedule, or manual) to start the workflow');
    }

    if (!structure.actions || structure.actions.length === 0) {
      suggestions.push('Add at least one action (HTTP Request, Slack, Email, etc.)');
    }

    if (confidence < 0.7) {
      suggestions.push('Request may be too complex for pattern matching - consider using more specific service names');
      suggestions.push('Example: Instead of "send notification", use "send Slack message"');
    }

    return suggestions;
  }

  /**
   * Get workflow template suggestions based on normalized request
   */
  getTemplateSuggestions(normalized: NormalizedRequest): Array<{
    task: string;
    description: string;
    confidence: number;
  }> {
    const suggestions: Array<{
      task: string;
      description: string;
      confidence: number;
    }> = [];

    // Match intent to task templates
    const intentToTaskMap: Record<string, string[]> = {
      webhook_trigger: ['receive_webhook', 'webhook_to_slack', 'webhook_processing'],
      http_request: ['post_json_request', 'get_api_data', 'api_pagination'],
      send_notification: ['send_slack_message', 'send_discord_message'],
      send_email: ['send_email'],
      database_operation: ['query_database', 'insert_record'],
      transform_data: ['transform_json', 'filter_data'],
    };

    const tasks = intentToTaskMap[normalized.intent] || [];

    for (const taskName of tasks) {
      try {
        const template = TaskTemplates.getTaskTemplate(taskName);
        if (template) {
          suggestions.push({
            task: taskName,
            description: template.description,
            confidence: normalized.confidence,
          });
        }
      } catch {
        // Task not found, skip
      }
    }

    return suggestions;
  }
}
