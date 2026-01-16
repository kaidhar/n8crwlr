/**
 * Node Parameter Fixer Service
 *
 * Automatically validates and fixes incomplete node configurations
 * Ensures all nodes have proper parameters before workflow creation
 *
 * Part of MOAT Phase 2 Enhancement: Prevent broken nodes at creation time
 */

import { WorkflowNode } from '../types/n8n-api';
import { logger } from '../utils/logger';

export interface NodeValidationResult {
  valid: boolean;
  nodeId: string;
  nodeName: string;
  nodeType: string;
  issues: string[];
  fixes: string[];
  fixedParameters?: any;
}

export interface NodeFixReport {
  totalNodes: number;
  validNodes: number;
  fixedNodes: number;
  unfixableNodes: number;
  details: NodeValidationResult[];
}

/**
 * Default parameter templates for common n8n nodes
 */
const NODE_PARAMETER_TEMPLATES: Record<string, any> = {
  // Switch Node (v3.x)
  'n8n-nodes-base.switch': {
    mode: 'rules',
    rules: {
      values: [
        {
          outputKey: 'output_0',
          renameOutput: true,
          conditions: {
            options: {
              caseSensitive: true,
              leftValue: '',
              typeValidation: 'strict'
            },
            conditions: [
              {
                id: 'condition_1',
                leftValue: '={{ $json.value }}',
                rightValue: '',
                operator: {
                  type: 'string',
                  operation: 'equals'
                }
              }
            ],
            combinator: 'and'
          }
        }
      ]
    },
    options: {}
  },

  // IF Node (v2.x)
  'n8n-nodes-base.if': {
    conditions: {
      options: {
        caseSensitive: true,
        leftValue: '',
        typeValidation: 'strict'
      },
      conditions: [
        {
          id: 'condition_1',
          leftValue: '={{ $json.value }}',
          rightValue: '',
          operator: {
            type: 'boolean',
            operation: 'true'
          }
        }
      ],
      combinator: 'and'
    }
  },

  // Filter Node
  'n8n-nodes-base.filter': {
    conditions: {
      options: {
        caseSensitive: true,
        leftValue: '',
        typeValidation: 'strict'
      },
      conditions: [
        {
          id: 'filter_1',
          leftValue: '={{ $json.value }}',
          rightValue: '',
          operator: {
            type: 'boolean',
            operation: 'true'
          }
        }
      ],
      combinator: 'and'
    }
  },

  // Set Node
  'n8n-nodes-base.set': {
    mode: 'manual',
    duplicateItem: false,
    assignments: {
      assignments: [
        {
          id: 'assignment_1',
          name: 'value',
          value: '',
          type: 'string'
        }
      ]
    },
    options: {}
  },

  // HTTP Request Node
  'n8n-nodes-base.httpRequest': {
    url: '',
    method: 'GET',
    authentication: 'none',
    options: {}
  },

  // Webhook Node
  'n8n-nodes-base.webhook': {
    httpMethod: 'POST',
    path: 'webhook',
    responseMode: 'onReceived',
    options: {}
  },

  // Code Node
  'n8n-nodes-base.code': {
    mode: 'runOnceForAllItems',
    language: 'javaScript',  // Note: must be 'javaScript' with lowercase 'j', capital 'S'
    jsCode: '// Process data\nreturn $input.all();'
  },

  // Aggregate Node
  'n8n-nodes-base.aggregate': {
    aggregate: 'aggregateIndividualFields',
    fieldsToAggregate: {
      fieldToAggregate: [
        {
          fieldToAggregate: '',
          renameField: false,
          aggregation: 'sum'
        }
      ]
    },
    options: {}
  },

  // Sort Node
  'n8n-nodes-base.sort': {
    sortFieldsUi: {
      sortField: [
        {
          fieldName: '',
          order: 'ascending'
        }
      ]
    }
  },

  // Limit Node
  'n8n-nodes-base.limit': {
    maxItems: 1,
    keepMissing: false
  },

  // Merge Node
  'n8n-nodes-base.merge': {
    mode: 'append',
    options: {}
  },

  // Respond to Webhook
  'n8n-nodes-base.respondToWebhook': {
    respondWith: 'text',
    responseBody: '={{ $json }}',
    options: {}
  },

  // Google Sheets (v4.4)
  'n8n-nodes-base.googleSheets': {
    resource: 'sheet',
    operation: 'read',
    documentId: {
      __rl: true,
      mode: 'id',
      value: ''
    },
    sheetName: {
      __rl: true,
      mode: 'name',
      value: 'Sheet1'
    },
    options: {}
  },

  // OpenAI (LangChain)
  '@n8n/n8n-nodes-langchain.lmChatOpenAi': {
    modelName: 'gpt-3.5-turbo',
    options: {}
  },

  // AI Agent (LangChain)
  '@n8n/n8n-nodes-langchain.agent': {
    promptType: 'define',
    text: '={{ $json.input }}',
    hasOutputParser: false,
    options: {}
  },

  // Slack
  'n8n-nodes-base.slack': {
    resource: 'message',
    operation: 'post',
    channel: '#general',
    text: '={{ $json.message }}',
    otherOptions: {}
  },

  // Email Send
  'n8n-nodes-base.emailSend': {
    fromEmail: '',
    toEmail: '',
    subject: '',
    emailType: 'text',
    message: '',
    options: {}
  },

  // Edit Fields (Set v3+)
  'n8n-nodes-base.editFields': {
    mode: 'manual',
    assignments: {
      assignments: [
        {
          id: 'assignment_1',
          name: 'value',
          value: '',
          type: 'string'
        }
      ]
    },
    options: {}
  },

  // PHASE 1: Core Infrastructure Nodes

  // Execute Workflow
  'n8n-nodes-base.executeWorkflow': {
    mode: 'list',
    workflowId: '',
    source: 'database',
    options: {}
  },

  // Wait
  'n8n-nodes-base.wait': {
    resume: 'afterTimeInterval',
    amount: 1,
    unit: 'minutes',
    options: {}
  },

  // Schedule Trigger
  'n8n-nodes-base.scheduleTrigger': {
    rule: {
      interval: [{
        field: 'cronExpression',
        expression: '0 0 * * *'
      }]
    },
    triggerTimes: {
      mode: 'everyX',
      value: 1,
      unit: 'hours'
    }
  },

  // Manual Trigger
  'n8n-nodes-base.manualTrigger': {
    options: {}
  },

  // Error Trigger
  'n8n-nodes-base.errorTrigger': {
    options: {}
  },

  // PHASE 2: Data Transformation Nodes

  // Item Lists
  'n8n-nodes-base.itemLists': {
    operation: 'splitOutItems',
    fieldToSplitOut: '',
    include: 'noOtherFields',
    options: {}
  },

  // Remove Duplicates
  'n8n-nodes-base.removeDuplicates': {
    compare: 'allFieldsExceptSelected',
    fieldsToExclude: {
      fields: []
    },
    options: {}
  },

  // Move Binary Data
  'n8n-nodes-base.moveBinaryData': {
    mode: 'binaryToJson',
    options: {
      encoding: 'utf8'
    }
  },

  // Split In Batches
  'n8n-nodes-base.splitInBatches': {
    batchSize: 10,
    options: {}
  },

  // Function (Legacy Code Node)
  'n8n-nodes-base.function': {
    functionCode: '// Legacy code node\nreturn items;'
  },

  // PHASE 3: HTTP & API Nodes

  // GraphQL
  'n8n-nodes-base.graphql': {
    url: '',
    operation: 'query',
    query: '',
    variables: {},
    options: {}
  },

  // SSE Trigger
  'n8n-nodes-base.sseTrigger': {
    url: '',
    options: {}
  },

  // RSS Feed Read
  'n8n-nodes-base.rssFeedRead': {
    url: '',
    options: {}
  },

  // PHASE 4: Database Nodes

  // Postgres
  'n8n-nodes-base.postgres': {
    operation: 'executeQuery',
    query: '',
    options: {}
  },

  // MySQL
  'n8n-nodes-base.mysql': {
    operation: 'executeQuery',
    query: '',
    options: {}
  },

  // MongoDB
  'n8n-nodes-base.mongoDb': {
    operation: 'find',
    collection: '',
    query: '{}',
    options: {}
  },

  // Redis
  'n8n-nodes-base.redis': {
    operation: 'get',
    key: '',
    options: {}
  },

  // SQLite
  'n8n-nodes-base.sqlite': {
    operation: 'executeQuery',
    query: '',
    options: {}
  },

  // Microsoft SQL
  'n8n-nodes-base.microsoftSql': {
    operation: 'executeQuery',
    query: '',
    options: {}
  },

  // PHASE 5: Cloud Storage Nodes

  // Google Drive
  'n8n-nodes-base.googleDrive': {
    resource: 'file',
    operation: 'upload',
    name: '',
    options: {}
  },

  // Dropbox
  'n8n-nodes-base.dropbox': {
    resource: 'file',
    operation: 'upload',
    path: '',
    options: {}
  },

  // AWS S3
  'n8n-nodes-base.awsS3': {
    resource: 'file',
    operation: 'upload',
    bucketName: '',
    fileName: '',
    options: {}
  },

  // Azure Blob Storage
  'n8n-nodes-base.microsoftAzureBlobStorage': {
    operation: 'upload',
    containerName: '',
    blobName: '',
    options: {}
  },

  // FTP
  'n8n-nodes-base.ftp': {
    protocol: 'sftp',
    operation: 'upload',
    path: '',
    options: {}
  },

  // Box
  'n8n-nodes-base.box': {
    resource: 'file',
    operation: 'upload',
    name: '',
    parentId: '0',
    options: {}
  },

  // PHASE 6: Communication Nodes

  // Discord
  'n8n-nodes-base.discord': {
    resource: 'message',
    operation: 'send',
    channelId: '',
    content: '',
    options: {}
  },

  // Telegram
  'n8n-nodes-base.telegram': {
    resource: 'message',
    operation: 'sendMessage',
    chatId: '',
    text: '',
    additionalFields: {}
  },

  // Microsoft Teams
  'n8n-nodes-base.microsoftTeams': {
    resource: 'message',
    operation: 'create',
    teamId: '',
    channelId: '',
    messageText: '',
    options: {}
  },

  // Gmail
  'n8n-nodes-base.gmail': {
    resource: 'message',
    operation: 'send',
    to: '',
    subject: '',
    message: '',
    options: {}
  },

  // Twilio
  'n8n-nodes-base.twilio': {
    resource: 'sms',
    operation: 'send',
    from: '',
    to: '',
    message: '',
    options: {}
  },

  // SendGrid
  'n8n-nodes-base.sendGrid': {
    resource: 'mail',
    operation: 'send',
    toEmail: '',
    subject: '',
    fromEmail: '',
    text: '',
    options: {}
  },

  // PHASE 7: Productivity & CRM Nodes

  // Airtable
  'n8n-nodes-base.airtable': {
    operation: 'list',
    application: '',
    table: '',
    options: {}
  },

  // Notion
  'n8n-nodes-base.notion': {
    resource: 'database',
    operation: 'get',
    databaseId: '',
    options: {}
  },

  // HubSpot
  'n8n-nodes-base.hubspot': {
    resource: 'contact',
    operation: 'get',
    contactId: '',
    additionalFields: {}
  },

  // Salesforce
  'n8n-nodes-base.salesforce': {
    resource: 'contact',
    operation: 'get',
    contactId: '',
    options: {}
  },

  // Pipedrive
  'n8n-nodes-base.pipedrive': {
    resource: 'person',
    operation: 'get',
    personId: '',
    options: {}
  },

  // Google Calendar
  'n8n-nodes-base.googleCalendar': {
    resource: 'event',
    operation: 'get',
    calendarId: 'primary',
    eventId: '',
    options: {}
  },

  // Microsoft Excel
  'n8n-nodes-base.microsoftExcel': {
    resource: 'worksheet',
    operation: 'getAll',
    workbookId: '',
    options: {}
  },

  // PHASE 8: AI & LangChain Nodes

  // AI Chain
  '@n8n/n8n-nodes-langchain.chainLlm': {
    promptType: 'define',
    text: '',
    options: {}
  },

  // Vector Store (Qdrant)
  '@n8n/n8n-nodes-langchain.vectorStoreQdrant': {
    mode: 'insert',
    qdrantCollection: '',
    options: {}
  },

  // Vector Store (Pinecone)
  '@n8n/n8n-nodes-langchain.vectorStorePinecone': {
    mode: 'insert',
    pineconeIndex: '',
    options: {}
  },

  // Embeddings (OpenAI)
  '@n8n/n8n-nodes-langchain.embeddingsOpenAi': {
    modelName: 'text-embedding-ada-002',
    options: {}
  },

  // Text Splitter
  '@n8n/n8n-nodes-langchain.textSplitterRecursiveCharacterTextSplitter': {
    chunkSize: 1000,
    chunkOverlap: 200,
    options: {}
  },

  // Memory (Buffer)
  '@n8n/n8n-nodes-langchain.memoryBufferMemory': {
    sessionKey: 'chat_history',
    options: {}
  },

  // Tool Agent
  '@n8n/n8n-nodes-langchain.toolAgent': {
    promptType: 'define',
    text: '',
    options: {}
  },

  // PHASE 9: E-commerce & Payment Nodes

  // Stripe
  'n8n-nodes-base.stripe': {
    resource: 'charge',
    operation: 'create',
    amount: 0,
    currency: 'usd',
    source: '',
    additionalFields: {}
  },

  // PayPal
  'n8n-nodes-base.payPal': {
    resource: 'payment',
    operation: 'get',
    paymentId: '',
    options: {}
  },

  // WooCommerce
  'n8n-nodes-base.wooCommerce': {
    resource: 'product',
    operation: 'get',
    productId: '',
    options: {}
  },

  // Shopify
  'n8n-nodes-base.shopify': {
    resource: 'product',
    operation: 'get',
    productId: '',
    options: {}
  },

  // Square
  'n8n-nodes-base.square': {
    resource: 'payment',
    operation: 'get',
    paymentId: '',
    options: {}
  },

  // PHASE 10: Integration Nodes

  // GitHub
  'n8n-nodes-base.github': {
    resource: 'issue',
    operation: 'get',
    owner: '',
    repository: '',
    issueNumber: 0,
    options: {}
  },

  // GitLab
  'n8n-nodes-base.gitlab': {
    resource: 'issue',
    operation: 'get',
    projectId: '',
    issueId: 0,
    options: {}
  },

  // Jira
  'n8n-nodes-base.jira': {
    resource: 'issue',
    operation: 'get',
    issueKey: '',
    options: {}
  },

  // Trello
  'n8n-nodes-base.trello': {
    resource: 'card',
    operation: 'get',
    cardId: '',
    additionalFields: {}
  },

  // Asana
  'n8n-nodes-base.asana': {
    resource: 'task',
    operation: 'get',
    taskId: '',
    options: {}
  },

  // Linear
  'n8n-nodes-base.linear': {
    resource: 'issue',
    operation: 'get',
    issueId: '',
    options: {}
  },

  // Todoist
  'n8n-nodes-base.todoist': {
    resource: 'task',
    operation: 'get',
    taskId: '',
    options: {}
  }
};

export class NodeParameterFixer {
  /**
   * Validate and fix all nodes in a workflow
   */
  validateAndFixNodes(nodes: WorkflowNode[]): NodeFixReport {
    const results: NodeValidationResult[] = [];
    let validNodes = 0;
    let fixedNodes = 0;
    let unfixableNodes = 0;

    for (const node of nodes) {
      // Skip sticky notes - they don't need parameter validation
      if (node.type === 'n8n-nodes-base.stickyNote') {
        validNodes++;
        continue;
      }

      const result = this.validateAndFixNode(node);
      results.push(result);

      if (result.valid && result.fixes.length === 0) {
        validNodes++;
      } else if (result.valid && result.fixes.length > 0) {
        fixedNodes++;
        // Apply the fixes
        node.parameters = result.fixedParameters || node.parameters;
      } else {
        unfixableNodes++;
      }
    }

    return {
      totalNodes: nodes.length,
      validNodes,
      fixedNodes,
      unfixableNodes,
      details: results
    };
  }

  /**
   * Get template for node, trying both with and without n8n- prefix
   * Database stores as "nodes-base.X" but workflows use "n8n-nodes-base.X"
   */
  private getTemplateForNode(nodeType: string): any | null {
    // Try exact match first
    if (NODE_PARAMETER_TEMPLATES[nodeType]) {
      return NODE_PARAMETER_TEMPLATES[nodeType];
    }

    // Try without n8n- prefix
    const withoutPrefix = nodeType.replace(/^n8n-/, '');
    if (NODE_PARAMETER_TEMPLATES[withoutPrefix]) {
      return NODE_PARAMETER_TEMPLATES[withoutPrefix];
    }

    // Try with n8n- prefix
    const withPrefix = nodeType.startsWith('n8n-') ? nodeType : `n8n-${nodeType}`;
    if (NODE_PARAMETER_TEMPLATES[withPrefix]) {
      return NODE_PARAMETER_TEMPLATES[withPrefix];
    }

    return null;
  }

  /**
   * Validate and fix a single node
   */
  private validateAndFixNode(node: WorkflowNode): NodeValidationResult {
    const issues: string[] = [];
    const fixes: string[] = [];
    let fixedParameters = { ...node.parameters };

    // Check if parameters exist
    if (!node.parameters || Object.keys(node.parameters).length === 0) {
      issues.push('Node has empty parameters object');

      // Try to apply default template (try both with and without n8n- prefix)
      const template = this.getTemplateForNode(node.type);
      if (template) {
        fixedParameters = { ...template };
        fixes.push(`Applied default parameter template for ${node.type}`);
      } else {
        return {
          valid: false,
          nodeId: node.id,
          nodeName: node.name,
          nodeType: node.type,
          issues: [...issues, `No parameter template available for ${node.type}`],
          fixes: []
        };
      }
    }

    // Node-specific validation and fixing
    const nodeSpecificResult = this.fixNodeSpecificParameters(node.type, fixedParameters);
    issues.push(...nodeSpecificResult.issues);
    fixes.push(...nodeSpecificResult.fixes);
    fixedParameters = nodeSpecificResult.fixedParameters;

    return {
      valid: true,
      nodeId: node.id,
      nodeName: node.name,
      nodeType: node.type,
      issues,
      fixes,
      fixedParameters: fixes.length > 0 ? fixedParameters : undefined
    };
  }

  /**
   * Fix node-specific parameter issues
   */
  private fixNodeSpecificParameters(nodeType: string, parameters: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixedParams = { ...parameters };

    // Normalize node type to always have n8n- prefix for switch statement
    // Database stores as "nodes-base.X" but we need "n8n-nodes-base.X"
    const normalizedType = nodeType.startsWith('n8n-') ? nodeType : `n8n-${nodeType}`;

    switch (normalizedType) {
      case 'n8n-nodes-base.switch':
        return this.fixSwitchNode(fixedParams);

      case 'n8n-nodes-base.if':
        return this.fixIfNode(fixedParams);

      case 'n8n-nodes-base.filter':
        return this.fixFilterNode(fixedParams);

      case 'n8n-nodes-base.set':
        return this.fixSetNode(fixedParams);

      case 'n8n-nodes-base.httpRequest':
        return this.fixHttpRequestNode(fixedParams);

      case 'n8n-nodes-base.webhook':
        return this.fixWebhookNode(fixedParams);

      case 'n8n-nodes-base.aggregate':
        return this.fixAggregateNode(fixedParams);

      case 'n8n-nodes-base.sort':
        return this.fixSortNode(fixedParams);

      case 'n8n-nodes-base.googleSheets':
        return this.fixGoogleSheetsNode(fixedParams);

      case 'n8n-nodes-base.editFields':
        return this.fixEditFieldsNode(fixedParams);

      // Phase 1: Infrastructure
      case 'n8n-nodes-base.executeWorkflow':
      case 'n8n-nodes-base.wait':
      case 'n8n-nodes-base.scheduleTrigger':
      case 'n8n-nodes-base.manualTrigger':
      case 'n8n-nodes-base.errorTrigger':
      case 'n8n-nodes-base.respondToWebhook':
        return this.fixInfrastructureNode(nodeType, fixedParams);

      // Phase 2: Data Transformation
      case 'n8n-nodes-base.code':         // Modern Code node
      case 'n8n-nodes-base.function':     // Legacy Function node
      case 'n8n-nodes-base.itemLists':
      case 'n8n-nodes-base.removeDuplicates':
      case 'n8n-nodes-base.moveBinaryData':
      case 'n8n-nodes-base.splitInBatches':
      case 'n8n-nodes-base.limit':
      case 'n8n-nodes-base.merge':
        return this.fixDataTransformNode(nodeType, fixedParams);

      // Phase 3: HTTP/API
      case 'n8n-nodes-base.graphql':
      case 'n8n-nodes-base.sseTrigger':
      case 'n8n-nodes-base.rssFeedRead':
        return this.fixHttpApiNode(nodeType, fixedParams);

      // Phase 4: Database
      case 'n8n-nodes-base.postgres':
      case 'n8n-nodes-base.mysql':
      case 'n8n-nodes-base.mongoDb':
      case 'n8n-nodes-base.redis':
      case 'n8n-nodes-base.sqlite':
      case 'n8n-nodes-base.microsoftSql':
        return this.fixDatabaseNode(nodeType, fixedParams);

      // Phase 5: Storage
      case 'n8n-nodes-base.googleDrive':
      case 'n8n-nodes-base.dropbox':
      case 'n8n-nodes-base.awsS3':
      case 'n8n-nodes-base.microsoftAzureBlobStorage':
      case 'n8n-nodes-base.ftp':
      case 'n8n-nodes-base.box':
        return this.fixStorageNode(nodeType, fixedParams);

      // Phase 6: Communication
      case 'n8n-nodes-base.discord':
      case 'n8n-nodes-base.telegram':
      case 'n8n-nodes-base.microsoftTeams':
      case 'n8n-nodes-base.gmail':
      case 'n8n-nodes-base.twilio':
      case 'n8n-nodes-base.sendGrid':
      case 'n8n-nodes-base.slack':
      case 'n8n-nodes-base.emailSend':
        return this.fixCommunicationNode(nodeType, fixedParams);

      // Phase 7: Productivity/CRM
      case 'n8n-nodes-base.airtable':
      case 'n8n-nodes-base.notion':
      case 'n8n-nodes-base.hubspot':
      case 'n8n-nodes-base.salesforce':
      case 'n8n-nodes-base.pipedrive':
      case 'n8n-nodes-base.googleCalendar':
      case 'n8n-nodes-base.microsoftExcel':
        return this.fixProductivityNode(nodeType, fixedParams);

      // Phase 8: AI/LangChain
      case '@n8n/n8n-nodes-langchain.chainLlm':
      case '@n8n/n8n-nodes-langchain.lmChatOpenAi':
      case '@n8n/n8n-nodes-langchain.agent':
      case '@n8n/n8n-nodes-langchain.vectorStoreQdrant':
      case '@n8n/n8n-nodes-langchain.vectorStorePinecone':
      case '@n8n/n8n-nodes-langchain.embeddingsOpenAi':
      case '@n8n/n8n-nodes-langchain.textSplitterRecursiveCharacterTextSplitter':
      case '@n8n/n8n-nodes-langchain.memoryBufferMemory':
      case '@n8n/n8n-nodes-langchain.toolAgent':
        return this.fixAiLangChainNode(nodeType, fixedParams);

      // Phase 9: E-commerce
      case 'n8n-nodes-base.stripe':
      case 'n8n-nodes-base.payPal':
      case 'n8n-nodes-base.wooCommerce':
      case 'n8n-nodes-base.shopify':
      case 'n8n-nodes-base.square':
        return this.fixEcommerceNode(nodeType, fixedParams);

      // Phase 10: Integration
      case 'n8n-nodes-base.github':
      case 'n8n-nodes-base.gitlab':
      case 'n8n-nodes-base.jira':
      case 'n8n-nodes-base.trello':
      case 'n8n-nodes-base.asana':
      case 'n8n-nodes-base.linear':
      case 'n8n-nodes-base.todoist':
        return this.fixIntegrationNode(nodeType, fixedParams);

      default:
        // For unknown nodes, just ensure basic structure
        if (!fixedParams.options) {
          fixedParams.options = {};
          fixes.push('Added missing options object');
        }
        return { issues, fixes, fixedParameters: fixedParams };
    }
  }

  /**
   * Fix Switch node parameters
   */
  private fixSwitchNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    // Ensure mode is set
    if (!fixed.mode) {
      fixed.mode = 'rules';
      fixes.push('Set Switch mode to "rules"');
    }

    // Ensure rules structure exists
    if (!fixed.rules || !fixed.rules.values || !Array.isArray(fixed.rules.values)) {
      issues.push('Switch node missing routing rules');
      fixed.rules = {
        values: [
          {
            outputKey: 'output_0',
            renameOutput: true,
            conditions: {
              options: {
                caseSensitive: true,
                leftValue: '',
                typeValidation: 'strict'
              },
              conditions: [
                {
                  id: 'default_condition',
                  leftValue: '={{ $json.value }}',
                  rightValue: 'true',
                  operator: {
                    type: 'boolean',
                    operation: 'true'
                  }
                }
              ],
              combinator: 'and'
            }
          }
        ]
      };
      fixes.push('Created default routing rule (needs manual configuration)');
    }

    // Ensure options exists
    if (!fixed.options) {
      fixed.options = {};
      fixes.push('Added options object');
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix IF node parameters - Enhanced version with comprehensive validation
   */
  private fixIfNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    // Check if conditions object exists
    if (!fixed.conditions || typeof fixed.conditions !== 'object') {
      issues.push('IF node missing conditions');
      fixed.conditions = this.getDefaultIfConditions();
      fixes.push('Created default condition (needs manual configuration)');
      return { issues, fixes, fixedParameters: fixed };
    }

    // Ensure conditions array exists
    if (!Array.isArray(fixed.conditions.conditions)) {
      issues.push('IF node conditions.conditions must be an array');
      if (!fixed.conditions.conditions) {
        fixed.conditions.conditions = [{
          id: 'condition_1',
          leftValue: '={{ $json.value }}',
          rightValue: '',
          operator: {
            type: 'boolean',
            operation: 'true'
          }
        }];
        fixes.push('Added default condition array');
      }
    }

    // Check for empty conditions array
    if (fixed.conditions.conditions && fixed.conditions.conditions.length === 0) {
      issues.push('IF node has empty conditions array');
      fixed.conditions.conditions.push({
        id: 'condition_1',
        leftValue: '={{ $json.value }}',
        rightValue: '',
        operator: {
          type: 'boolean',
          operation: 'true'
        }
      });
      fixes.push('Added default condition to empty array');
    }

    // Ensure combinator exists
    if (!fixed.conditions.combinator) {
      fixed.conditions.combinator = 'and';
      fixes.push('Added default combinator "and"');
    }

    // Validate combinator value
    if (fixed.conditions.combinator !== 'and' && fixed.conditions.combinator !== 'or') {
      issues.push(`Invalid combinator "${fixed.conditions.combinator}". Must be "and" or "or"`);
      fixed.conditions.combinator = 'and';
      fixes.push('Corrected invalid combinator to "and"');
    }

    // Ensure options exist
    if (!fixed.conditions.options) {
      fixed.conditions.options = {
        caseSensitive: true,
        leftValue: '',
        typeValidation: 'strict'
      };
      fixes.push('Added default options');
    }

    // Validate each condition has required fields
    if (fixed.conditions.conditions && Array.isArray(fixed.conditions.conditions)) {
      fixed.conditions.conditions.forEach((condition: any, index: number) => {
        if (!condition.id) {
          condition.id = `condition_${index + 1}`;
          fixes.push(`Added missing id to condition ${index + 1}`);
        }

        if (!condition.operator || typeof condition.operator !== 'object') {
          condition.operator = {
            type: 'boolean',
            operation: 'true'
          };
          fixes.push(`Added default operator to condition ${index + 1}`);
        } else {
          // Validate operator type
          const validOperatorTypes = ['string', 'number', 'boolean', 'dateTime', 'array', 'object'];
          if (!condition.operator.type || !validOperatorTypes.includes(condition.operator.type)) {
            issues.push(`Condition ${index + 1} has invalid operator type: ${condition.operator.type || 'undefined'}`);
          }

          // Ensure operation exists
          if (!condition.operator.operation) {
            issues.push(`Condition ${index + 1} missing operator.operation`);
            condition.operator.operation = 'equals';
            fixes.push(`Added default operation "equals" to condition ${index + 1}`);
          }
        }

        // Ensure leftValue exists (can be empty string)
        if (condition.leftValue === undefined) {
          condition.leftValue = '={{ $json.value }}';
          fixes.push(`Added default leftValue to condition ${index + 1}`);
        }
      });
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Get default IF node conditions structure
   */
  private getDefaultIfConditions(): any {
    return {
      options: {
        caseSensitive: true,
        leftValue: '',
        typeValidation: 'strict'
      },
      conditions: [
        {
          id: 'condition_1',
          leftValue: '={{ $json.value }}',
          rightValue: '',
          operator: {
            type: 'boolean',
            operation: 'true'
          }
        }
      ],
      combinator: 'and'
    };
  }

  /**
   * Fix Filter node parameters
   */
  private fixFilterNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    return this.fixIfNode(params); // Same structure as IF node
  }

  /**
   * Fix Set node parameters
   */
  private fixSetNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.mode) {
      fixed.mode = 'manual';
      fixes.push('Set Set node mode to "manual"');
    }

    if (!fixed.assignments || !fixed.assignments.assignments) {
      issues.push('Set node missing field assignments');
      fixed.assignments = {
        assignments: [
          {
            id: 'assignment_1',
            name: 'value',
            value: '',
            type: 'string'
          }
        ]
      };
      fixes.push('Created default assignment (needs manual configuration)');
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix HTTP Request node parameters
   */
  private fixHttpRequestNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.url) {
      issues.push('HTTP Request node missing URL');
      fixed.url = 'https://example.com';
      fixes.push('Set placeholder URL (needs manual configuration)');
    }

    if (!fixed.method) {
      fixed.method = 'GET';
      fixes.push('Set HTTP method to GET');
    }

    if (!fixed.authentication) {
      fixed.authentication = 'none';
      fixes.push('Set authentication to none');
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix Webhook node parameters
   */
  private fixWebhookNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.httpMethod) {
      fixed.httpMethod = 'POST';
      fixes.push('Set HTTP method to POST');
    }

    if (!fixed.path) {
      fixed.path = 'webhook';
      fixes.push('Set webhook path to "webhook"');
    }

    if (!fixed.responseMode) {
      fixed.responseMode = 'onReceived';
      fixes.push('Set response mode to onReceived');
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix Aggregate node parameters
   */
  private fixAggregateNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.aggregate) {
      fixed.aggregate = 'aggregateIndividualFields';
      fixes.push('Set aggregate mode');
    }

    if (!fixed.fieldsToAggregate) {
      issues.push('Aggregate node missing field configuration');
      fixed.fieldsToAggregate = {
        fieldToAggregate: [
          {
            fieldToAggregate: 'value',
            renameField: false,
            aggregation: 'sum'
          }
        ]
      };
      fixes.push('Created default aggregation (needs manual configuration)');
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix Sort node parameters
   */
  private fixSortNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.sortFieldsUi || !fixed.sortFieldsUi.sortField) {
      issues.push('Sort node missing sort configuration');
      fixed.sortFieldsUi = {
        sortField: [
          {
            fieldName: 'value',
            order: 'ascending'
          }
        ]
      };
      fixes.push('Created default sort configuration (needs manual configuration)');
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix Google Sheets node parameters
   */
  private fixGoogleSheetsNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    // Ensure resource is set
    if (!fixed.resource) {
      fixed.resource = 'sheet';
      fixes.push('Set resource to "sheet"');
    }

    // Ensure operation is set
    if (!fixed.operation) {
      fixed.operation = 'read';
      fixes.push('Set operation to "read"');
    }

    // Validate documentId structure (v4.4+ uses __rl: true)
    if (!fixed.documentId) {
      issues.push('Google Sheets node missing document ID');
      fixed.documentId = {
        __rl: true,
        mode: 'id',
        value: ''
      };
      fixes.push('Set placeholder document ID (needs manual configuration)');
    } else if (typeof fixed.documentId === 'object') {
      // Ensure __rl flag is set for v4.4+
      if (!fixed.documentId.__rl) {
        fixed.documentId.__rl = true;
        fixes.push('Added __rl flag to documentId for v4.4 compatibility');
      }
      // Ensure mode is set
      if (!fixed.documentId.mode) {
        fixed.documentId.mode = 'id';
        fixes.push('Set documentId mode to "id"');
      }
    }

    // Validate sheetName structure
    if (!fixed.sheetName) {
      fixed.sheetName = {
        __rl: true,
        mode: 'name',
        value: 'Sheet1'
      };
      fixes.push('Set default sheet name to "Sheet1"');
    } else if (typeof fixed.sheetName === 'object') {
      // Ensure __rl flag is set
      if (!fixed.sheetName.__rl) {
        fixed.sheetName.__rl = true;
        fixes.push('Added __rl flag to sheetName for v4.4 compatibility');
      }
      // Ensure mode is set
      if (!fixed.sheetName.mode) {
        fixed.sheetName.mode = 'name';
        fixes.push('Set sheetName mode to "name"');
      }
    }

    // Operation-specific validation
    if (fixed.operation === 'update') {
      if (!fixed.columns) {
        issues.push('Google Sheets update operation missing columns configuration');
        fixed.columns = {
          mappingMode: 'defineBelow',
          value: {},
          matchingColumns: [],
          schema: []
        };
        fixes.push('Added default columns configuration (needs manual setup)');
      }
    } else if (fixed.operation === 'append') {
      if (!fixed.columns) {
        fixed.columns = {
          mappingMode: 'autoMapInputData',
          value: {},
          matchingColumns: [],
          schema: []
        };
        fixes.push('Set append to auto-map input data');
      }
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix Edit Fields node parameters (used for formatting/transforming data)
   */
  private fixEditFieldsNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.mode) {
      fixed.mode = 'manual';
      fixes.push('Set Edit Fields mode to "manual"');
    }

    if (!fixed.assignments || !fixed.assignments.assignments) {
      issues.push('Edit Fields node missing field assignments');
      fixed.assignments = {
        assignments: [
          {
            id: 'assignment_1',
            name: 'value',
            value: '',
            type: 'string'
          }
        ]
      };
      fixes.push('Created default assignment (needs manual configuration)');
    } else {
      // Validate and fix expression syntax in assignments
      const assignments = fixed.assignments.assignments;
      for (let i = 0; i < assignments.length; i++) {
        const assignment = assignments[i];
        if (assignment.value && typeof assignment.value === 'string') {
          const fixedValue = this.fixExpressionSyntax(assignment.value);
          if (fixedValue !== assignment.value) {
            assignment.value = fixedValue;
            fixes.push(`Fixed expression syntax in assignment "${assignment.name}"`);
          }
        }
      }
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 1: Fix Infrastructure Nodes
   */
  private fixInfrastructureNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (nodeType === 'n8n-nodes-base.executeWorkflow') {
      if (!fixed.mode) {
        fixed.mode = 'list';
        fixes.push('Set mode to "list"');
      }
      if (!fixed.workflowId && !fixed.source) {
        issues.push('Execute Workflow missing workflow selection');
      }
    } else if (nodeType === 'n8n-nodes-base.wait') {
      if (!fixed.resume) {
        fixed.resume = 'afterTimeInterval';
        fixes.push('Set resume mode to "afterTimeInterval"');
      }
      if (!fixed.amount) {
        fixed.amount = 1;
        fixes.push('Set wait amount to 1');
      }
      if (!fixed.unit) {
        fixed.unit = 'minutes';
        fixes.push('Set wait unit to "minutes"');
      }
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 2: Fix Data Transformation Nodes
   */
  private fixDataTransformNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    // Fix Code node language parameter (MUST be 'javaScript' not 'javascript' or 'JavaScript')
    if (nodeType === 'n8n-nodes-base.code') {
      if (!fixed.language || fixed.language === 'javascript' || fixed.language === 'JavaScript') {
        fixed.language = 'javaScript';
        if (params.language && params.language !== 'javaScript') {
          fixes.push(`Corrected language from "${params.language}" to "javaScript"`);
        }
      }
      if (!fixed.mode) {
        fixed.mode = 'runOnceForAllItems';
        fixes.push('Set mode to "runOnceForAllItems"');
      }
    }

    if (nodeType === 'n8n-nodes-base.splitInBatches') {
      if (!fixed.batchSize || fixed.batchSize <= 0) {
        fixed.batchSize = 10;
        fixes.push('Set batch size to 10');
      }
    } else if (nodeType === 'n8n-nodes-base.itemLists') {
      if (!fixed.operation) {
        fixed.operation = 'splitOutItems';
        fixes.push('Set operation to "splitOutItems"');
      }
      if (!fixed.fieldToSplitOut) {
        issues.push('Item Lists missing field to split');
      }
    }

    if (!fixed.options && nodeType !== 'n8n-nodes-base.function') {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 3: Fix HTTP/API Nodes
   */
  private fixHttpApiNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.url) {
      issues.push(`${nodeType} missing URL`);
      fixed.url = '';
    }

    if (nodeType === 'n8n-nodes-base.graphql' && !fixed.operation) {
      fixed.operation = 'query';
      fixes.push('Set operation to "query"');
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 4: Fix Database Nodes
   */
  private fixDatabaseNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (nodeType === 'n8n-nodes-base.mongoDb') {
      if (!fixed.operation) {
        fixed.operation = 'find';
        fixes.push('Set operation to "find"');
      }
      if (!fixed.collection) {
        issues.push('MongoDB missing collection name');
      }
    } else if (nodeType === 'n8n-nodes-base.redis') {
      if (!fixed.operation) {
        fixed.operation = 'get';
        fixes.push('Set operation to "get"');
      }
      if (!fixed.key) {
        issues.push('Redis missing key');
      }
    } else {
      // SQL databases
      if (!fixed.operation) {
        fixed.operation = 'executeQuery';
        fixes.push('Set operation to "executeQuery"');
      }
      if (!fixed.query) {
        issues.push('SQL node missing query');
      }
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 5: Fix Cloud Storage Nodes
   */
  private fixStorageNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.resource && nodeType !== 'n8n-nodes-base.ftp') {
      fixed.resource = 'file';
      fixes.push('Set resource to "file"');
    }

    if (!fixed.operation) {
      fixed.operation = 'upload';
      fixes.push('Set operation to "upload"');
    }

    // Validate required fields
    if (nodeType === 'n8n-nodes-base.awsS3' && !fixed.bucketName) {
      issues.push('AWS S3 missing bucket name');
    } else if (nodeType === 'n8n-nodes-base.microsoftAzureBlobStorage' && !fixed.containerName) {
      issues.push('Azure Blob Storage missing container name');
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 6: Fix Communication Nodes
   */
  private fixCommunicationNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.resource && nodeType !== 'n8n-nodes-base.twilio') {
      fixed.resource = nodeType === 'n8n-nodes-base.sendGrid' ? 'mail' : 'message';
      fixes.push(`Set resource to "${fixed.resource}"`);
    }

    if (!fixed.operation) {
      fixed.operation = nodeType === 'n8n-nodes-base.microsoftTeams' ? 'create' : 'send';
      fixes.push(`Set operation to "${fixed.operation}"`);
    }

    // Validate recipient fields
    if ((nodeType === 'n8n-nodes-base.gmail' || nodeType === 'n8n-nodes-base.sendGrid') && !fixed.toEmail && !fixed.to) {
      issues.push('Email node missing recipient');
    }

    if (!fixed.options && !fixed.additionalFields) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 7: Fix Productivity/CRM Nodes
   */
  private fixProductivityNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.resource && !fixed.operation) {
      if (nodeType === 'n8n-nodes-base.airtable') {
        fixed.operation = 'list';
        fixes.push('Set operation to "list"');
      } else {
        fixed.resource = nodeType === 'n8n-nodes-base.googleCalendar' ? 'event' :
                        nodeType === 'n8n-nodes-base.microsoftExcel' ? 'worksheet' :
                        nodeType === 'n8n-nodes-base.notion' ? 'database' : 'contact';
        fixes.push(`Set resource to "${fixed.resource}"`);
      }
    }

    if (!fixed.operation && nodeType !== 'n8n-nodes-base.airtable') {
      fixed.operation = 'get';
      fixes.push('Set operation to "get"');
    }

    if (!fixed.options && !fixed.additionalFields) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 8: Fix AI/LangChain Nodes
   */
  private fixAiLangChainNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (nodeType.includes('vectorStore')) {
      if (!fixed.mode) {
        fixed.mode = 'insert';
        fixes.push('Set mode to "insert"');
      }
    } else if (nodeType.includes('textSplitter')) {
      if (!fixed.chunkSize || fixed.chunkSize <= 0) {
        fixed.chunkSize = 1000;
        fixes.push('Set chunk size to 1000');
      }
      if (fixed.chunkOverlap === undefined) {
        fixed.chunkOverlap = 200;
        fixes.push('Set chunk overlap to 200');
      }
    } else if (nodeType.includes('embeddings')) {
      if (!fixed.modelName) {
        fixed.modelName = 'text-embedding-ada-002';
        fixes.push('Set model to "text-embedding-ada-002"');
      }
    }

    if (!fixed.options) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 9: Fix E-commerce/Payment Nodes
   */
  private fixEcommerceNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.resource) {
      fixed.resource = nodeType === 'n8n-nodes-base.stripe' ? 'charge' :
                      nodeType.includes('Commerce') ? 'product' : 'payment';
      fixes.push(`Set resource to "${fixed.resource}"`);
    }

    if (!fixed.operation) {
      fixed.operation = 'get';
      fixes.push('Set operation to "get"');
    }

    if (nodeType === 'n8n-nodes-base.stripe' && fixed.operation === 'create') {
      if (!fixed.currency) {
        fixed.currency = 'usd';
        fixes.push('Set currency to USD');
      }
    }

    if (!fixed.options && !fixed.additionalFields) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * PHASE 10: Fix Integration Nodes
   */
  private fixIntegrationNode(nodeType: string, params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.resource) {
      fixed.resource = nodeType === 'n8n-nodes-base.trello' ? 'card' :
                      nodeType === 'n8n-nodes-base.asana' || nodeType === 'n8n-nodes-base.todoist' ? 'task' : 'issue';
      fixes.push(`Set resource to "${fixed.resource}"`);
    }

    if (!fixed.operation) {
      fixed.operation = 'get';
      fixes.push('Set operation to "get"');
    }

    if (!fixed.options && !fixed.additionalFields) {
      fixed.options = {};
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix common expression syntax issues in n8n
   */
  private fixExpressionSyntax(expression: string): string {
    // Pattern: Mixed static text with {{ }} expressions
    // "Text {{ $json.field }}\n{{ $json.other }}" needs to become proper n8n expression

    let fixed = expression;

    // Check if expression has {{ }} markers
    if (fixed.includes('{{') && fixed.includes('}}')) {
      // Extract all {{ }} blocks and the text between them
      const parts: string[] = [];
      let lastIndex = 0;
      const regex = /\{\{([^}]+)\}\}/g;
      let match;

      while ((match = regex.exec(expression)) !== null) {
        // Add text before this match
        if (match.index > lastIndex) {
          const textBefore = expression.substring(lastIndex, match.index);
          if (textBefore) {
            parts.push(`'${textBefore.replace(/'/g, "\\'")}'`);
          }
        }

        // Add the expression content (without {{ }})
        let exprContent = match[1].trim();

        // Fix broken concatenation in the expression (e.g., 'Cost: + $node' -> 'Cost: ' + $node)
        // Pattern: '...: + $' or "...: + $" (missing closing quote before +)
        exprContent = exprContent.replace(
          /(['"])([^'"]*?:\s+)(\+\s+\$)/g,
          "$1$2$1 $3"
        );

        // If expression contains ternary, wrap it in parentheses for proper precedence
        if (exprContent.includes('?') && exprContent.includes(':')) {
          parts.push(`(${exprContent})`);
        } else {
          parts.push(exprContent);
        }

        lastIndex = match.index + match[0].length;
      }

      // Add any remaining text after the last match
      if (lastIndex < expression.length) {
        const textAfter = expression.substring(lastIndex);
        if (textAfter) {
          parts.push(`'${textAfter.replace(/'/g, "\\'")}'`);
        }
      }

      // Join all parts with + operator and wrap in ={{ }}
      if (parts.length > 0) {
        fixed = `={{ ${parts.join(' + ')} }}`;
      }
    }

    return fixed;
  }
}

// Export singleton
export const nodeParameterFixer = new NodeParameterFixer();
