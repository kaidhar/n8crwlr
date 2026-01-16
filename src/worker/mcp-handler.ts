/**
 * Workers-compatible MCP Protocol Handler
 *
 * Implements core MCP protocol methods for Cloudflare Workers environment.
 * Focuses on essential tools without Node.js dependencies.
 */

import { CloudflareD1Adapter } from '../database/cloudflare-adapter';

export interface MCPRequest {
  jsonrpc: '2.0';
  id?: string | number | null;
  method: string;
  params?: any;
}

export interface MCPResponse {
  jsonrpc: '2.0';
  id?: string | number | null;
  result?: any;
  error?: {
    code: number;
    message: string;
    data?: any;
  };
}

export interface MCPToolDefinition {
  name: string;
  description: string;
  inputSchema: {
    type: string;
    properties?: Record<string, any>;
    required?: string[];
  };
}

/**
 * Workflow Layout Engine - Ported from Node.js MCP server
 * Adds professional aesthetics with color-coded sticky notes
 */
interface NodePosition {
  x: number;
  y: number;
}

interface StickyNoteConfig {
  content: string;
  height: number;
  width: number;
  color: number;
  position: NodePosition;
}

interface WorkflowNode {
  id: string;
  name: string;
  type: string;
  position: [number, number];
  parameters?: any;
}

enum GroupColor {
  Red = 1,        // Error Handling
  Yellow = 2,     // Configuration & Setup
  Orange = 3,     // Conditions & Logic
  Green = 4,      // Actions & Output
  Blue = 5,       // Triggers & Input
  Purple = 6,     // Data Transform
  Gray = 7        // Notes & Documentation
}

class WorkflowLayoutEngine {
  private static readonly HORIZONTAL_NODE_SPACING = 280;
  private static readonly VERTICAL_NODE_SPACING = 200;
  private static readonly HORIZONTAL_GROUP_SPACING = 600;
  private static readonly STICKY_NOTE_PADDING = 120;
  private static readonly STICKY_NOTE_HEADER_HEIGHT = 150;
  private static readonly MAX_NODES_PER_COLUMN = 3;
  private static readonly GRID_SIZE = 20;
  private static readonly START_X = 240;
  private static readonly START_Y = 350;

  applyConnectionAwareLayout(
    nodes: WorkflowNode[],
    connections: Record<string, any>
  ): { nodes: WorkflowNode[]; stickyNotes: any[] } {
    if (nodes.length === 0) {
      return { nodes: [], stickyNotes: [] };
    }

    const nodeMap = new Map(nodes.map(n => [n.id, n]));
    const nodeLevels = this.calculateNodeLevels(nodes, connections, nodeMap);
    const positionedNodes = this.positionNodesInLevels(nodes, nodeLevels, connections, nodeMap);
    const stickyNotes = this.createStickyNotesForLevels(positionedNodes, nodeLevels);

    return { nodes: positionedNodes, stickyNotes };
  }

  private calculateNodeLevels(
    nodes: WorkflowNode[],
    connections: Record<string, any>,
    nodeMap: Map<string, WorkflowNode>
  ): Map<string, number> {
    const levels = new Map<string, number>();
    const queue: { nodeName: string; level: number }[] = [];
    const nameToNode = new Map(nodes.map(n => [n.name, n]));
    const incomingConnections = new Map<string, Set<string>>();

    nodes.forEach(n => incomingConnections.set(n.name, new Set()));

    Object.entries(connections).forEach(([sourceName, outputs]) => {
      if (!outputs || typeof outputs !== 'object') return;
      Object.values(outputs).forEach((outputArray: any) => {
        if (!Array.isArray(outputArray)) return;
        outputArray.forEach((connections: any) => {
          if (!Array.isArray(connections)) return;
          connections.forEach((conn: any) => {
            if (conn?.node) {
              const incoming = incomingConnections.get(conn.node) || new Set();
              incoming.add(sourceName);
              incomingConnections.set(conn.node, incoming);
            }
          });
        });
      });
    });

    nodes.forEach(node => {
      const incoming = incomingConnections.get(node.name) || new Set();
      if (incoming.size === 0 || this.isTriggerNode(node.type)) {
        queue.push({ nodeName: node.name, level: 0 });
        levels.set(node.name, 0);
      }
    });

    if (queue.length === 0 && nodes.length > 0) {
      queue.push({ nodeName: nodes[0].name, level: 0 });
      levels.set(nodes[0].name, 0);
    }

    const visited = new Set<string>();
    while (queue.length > 0) {
      const { nodeName, level } = queue.shift()!;
      if (visited.has(nodeName)) continue;
      visited.add(nodeName);

      const nodeConnections = connections[nodeName];
      if (nodeConnections && typeof nodeConnections === 'object') {
        Object.values(nodeConnections).forEach((outputArray: any) => {
          if (!Array.isArray(outputArray)) return;
          outputArray.forEach((connections: any) => {
            if (!Array.isArray(connections)) return;
            connections.forEach((conn: any) => {
              if (conn?.node) {
                const targetName = conn.node;
                const existingLevel = levels.get(targetName);
                const newLevel = level + 1;
                if (existingLevel === undefined || newLevel > existingLevel) {
                  levels.set(targetName, newLevel);
                  queue.push({ nodeName: targetName, level: newLevel });
                }
              }
            });
          });
        });
      }
    }

    nodes.forEach(node => {
      if (!levels.has(node.name)) {
        levels.set(node.name, 0);
      }
    });

    return levels;
  }

  private positionNodesInLevels(
    nodes: WorkflowNode[],
    nodeLevels: Map<string, number>,
    connections: Record<string, any>,
    nodeMap: Map<string, WorkflowNode>
  ): WorkflowNode[] {
    const levelGroups = new Map<number, WorkflowNode[]>();
    let maxLevel = 0;

    nodes.forEach(node => {
      const level = nodeLevels.get(node.name) || 0;
      maxLevel = Math.max(maxLevel, level);
      if (!levelGroups.has(level)) {
        levelGroups.set(level, []);
      }
      levelGroups.get(level)!.push(node);
    });

    const positionedNodes: WorkflowNode[] = [];
    let levelYOffsets = new Map<number, number>();

    for (let level = 0; level <= maxLevel; level++) {
      const nodesInLevel = levelGroups.get(level) || [];
      if (nodesInLevel.length === 0) continue;

      const x = WorkflowLayoutEngine.START_X + (level * WorkflowLayoutEngine.HORIZONTAL_GROUP_SPACING);
      let currentY = levelYOffsets.get(level) || WorkflowLayoutEngine.START_Y;

      nodesInLevel.forEach(node => {
        const snappedX = Math.round(x / WorkflowLayoutEngine.GRID_SIZE) * WorkflowLayoutEngine.GRID_SIZE;
        const snappedY = Math.round(currentY / WorkflowLayoutEngine.GRID_SIZE) * WorkflowLayoutEngine.GRID_SIZE;

        positionedNodes.push({
          ...node,
          position: [snappedX, snappedY] as [number, number]
        });

        currentY += WorkflowLayoutEngine.VERTICAL_NODE_SPACING;
      });

      levelYOffsets.set(level, currentY);
    }

    return positionedNodes;
  }

  private createStickyNotesForLevels(nodes: WorkflowNode[], nodeLevels: Map<string, number>): any[] {
    const levelGroups = new Map<number, WorkflowNode[]>();
    let maxLevel = 0;

    nodes.forEach(node => {
      const level = nodeLevels.get(node.name) || 0;
      maxLevel = Math.max(maxLevel, level);
      if (!levelGroups.has(level)) {
        levelGroups.set(level, []);
      }
      levelGroups.get(level)!.push(node);
    });

    const stickyNotes: any[] = [];
    const padding = 80;
    const headerHeight = 150;

    for (let level = 0; level <= maxLevel; level++) {
      const levelNodes = levelGroups.get(level);
      if (!levelNodes || levelNodes.length === 0) continue;

      let minX = Infinity, minY = Infinity;
      let maxX = -Infinity, maxY = -Infinity;

      levelNodes.forEach(node => {
        const [x, y] = node.position;
        minX = Math.min(minX, x);
        minY = Math.min(minY, y);
        maxX = Math.max(maxX, x + 200);
        maxY = Math.max(maxY, y + 100);
      });

      const stickyX = minX - padding;
      const stickyY = minY - padding - headerHeight;
      const stickyWidth = Math.max(maxX - minX + (padding * 2), 400);
      const stickyHeight = Math.max(maxY - minY + (padding * 2) + headerHeight, 400);

      const { title, summary, color } = this.generateLevelSummary(levelNodes, level);

      const stickyNote = {
        id: `sticky-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`,
        name: 'Sticky Note',
        type: 'n8n-nodes-base.stickyNote',
        typeVersion: 1,
        position: [stickyX, stickyY],
        parameters: {
          content: `## ${title}\n${summary}`,
          height: stickyHeight,
          width: stickyWidth,
          color: color
        }
      };

      stickyNotes.push(stickyNote);
    }

    return stickyNotes;
  }

  private generateLevelSummary(levelNodes: WorkflowNode[], level: number): { title: string; summary: string; color: number } {
    const triggerCount = levelNodes.filter(n => this.isTriggerNode(n.type)).length;
    const conditionCount = levelNodes.filter(n => this.isConditionNode(n.type)).length;
    const transformCount = levelNodes.filter(n => this.isTransformNode(n.type)).length;
    const actionCount = levelNodes.filter(n => this.isActionNode(n.type)).length;
    const notificationCount = levelNodes.filter(n => this.isNotificationNode(n.type)).length;
    const totalNodes = levelNodes.length;

    if (level === 0) {
      if (triggerCount > 0) {
        return { title: '🎯 Workflow Entry', summary: 'Receives incoming requests and initiates the workflow execution.', color: GroupColor.Blue };
      }
      return { title: '🎯 Workflow Start', summary: 'Begins workflow processing and prepares initial data.', color: GroupColor.Blue };
    }

    if (conditionCount > totalNodes / 2) {
      return { title: `🔀 Processing Layer ${level}`, summary: 'Routes through conditional logic and executes appropriate actions.', color: GroupColor.Orange };
    }

    if (actionCount > totalNodes / 2) {
      return { title: `📤 Data Transformation ${level}`, summary: 'Processes and transforms data, maps fields, and formats output.', color: GroupColor.Green };
    }

    if (transformCount > totalNodes / 2) {
      return { title: `🔄 Processing Layer ${level}`, summary: 'Processes workflow data and executes configured operations.', color: GroupColor.Purple };
    }

    if (notificationCount > totalNodes / 2) {
      return { title: `🔔 Notifications ${level}`, summary: 'Sends alerts and notifications to configured channels with workflow results.', color: GroupColor.Green };
    }

    return { title: `⚙️ Processing Layer ${level}`, summary: 'Processes workflow data and executes configured operations.', color: GroupColor.Purple };
  }

  private isTriggerNode(type: string): boolean {
    const triggerPatterns = ['trigger', 'webhook', 'schedule', 'manual', 'chat', 'form', 'cron', 'interval', 'mqtt', 'kafka'];
    const lowerType = type.toLowerCase();
    return triggerPatterns.some(pattern => lowerType.includes(pattern));
  }

  private isConditionNode(type: string): boolean {
    const conditionTypes = ['if', 'switch', 'filter', 'merge', 'compare'];
    const lowerType = type.toLowerCase();
    return conditionTypes.some(t => lowerType.includes(t));
  }

  private isTransformNode(type: string): boolean {
    const transformTypes = ['set', 'code', 'function', 'aggregate', 'sort', 'limit', 'removeDuplicates', 'split', 'merge', 'itemLists'];
    const lowerType = type.toLowerCase();
    return transformTypes.some(t => lowerType.includes(t));
  }

  private isActionNode(type: string): boolean {
    const actionTypes = ['httprequest', 'http', 'postgres', 'mysql', 'mongodb', 'redis', 'googlesheets', 'airtable', 'notion'];
    const lowerType = type.toLowerCase();
    return actionTypes.some(t => lowerType.includes(t));
  }

  private isNotificationNode(type: string): boolean {
    const notificationTypes = ['slack', 'discord', 'telegram', 'email', 'send', 'twilio', 'pushover', 'mattermost'];
    const lowerType = type.toLowerCase();
    return notificationTypes.some(t => lowerType.includes(t));
  }
}

// ============================================================================
// NODE PARAMETER FIXER SERVICE
// ============================================================================

interface NodeValidationResult {
  valid: boolean;
  nodeId: string;
  nodeName: string;
  nodeType: string;
  issues: string[];
  fixes: string[];
  fixedParameters?: any;
}

interface NodeFixReport {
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
    language: 'javaScript',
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

class NodeParameterFixer {
  /**
   * Validate and fix all nodes in a workflow
   */
  validateAndFixNodes(nodes: any[]): NodeFixReport {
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
  private validateAndFixNode(node: any): NodeValidationResult {
    const issues: string[] = [];
    const fixes: string[] = [];
    let fixedParameters = { ...node.parameters };

    // Check if parameters exist
    if (!node.parameters || Object.keys(node.parameters).length === 0) {
      issues.push('Node has empty parameters object');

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
      case 'n8n-nodes-base.code':
      case 'n8n-nodes-base.function':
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

    if (!fixed.mode) {
      fixed.mode = 'rules';
      fixes.push('Set Switch mode to "rules"');
    }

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

    if (!fixed.options) {
      fixed.options = {};
      fixes.push('Added options object');
    }

    return { issues, fixes, fixedParameters: fixed };
  }

  /**
   * Fix IF node parameters
   */
  private fixIfNode(params: any): {
    issues: string[];
    fixes: string[];
    fixedParameters: any;
  } {
    const issues: string[] = [];
    const fixes: string[] = [];
    const fixed = { ...params };

    if (!fixed.conditions || typeof fixed.conditions !== 'object') {
      issues.push('IF node missing conditions');
      fixed.conditions = this.getDefaultIfConditions();
      fixes.push('Created default condition (needs manual configuration)');
      return { issues, fixes, fixedParameters: fixed };
    }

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

    if (!fixed.conditions.combinator) {
      fixed.conditions.combinator = 'and';
      fixes.push('Added default combinator "and"');
    }

    if (fixed.conditions.combinator !== 'and' && fixed.conditions.combinator !== 'or') {
      issues.push(`Invalid combinator "${fixed.conditions.combinator}". Must be "and" or "or"`);
      fixed.conditions.combinator = 'and';
      fixes.push('Corrected invalid combinator to "and"');
    }

    if (!fixed.conditions.options) {
      fixed.conditions.options = {
        caseSensitive: true,
        leftValue: '',
        typeValidation: 'strict'
      };
      fixes.push('Added default options');
    }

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
          const validOperatorTypes = ['string', 'number', 'boolean', 'dateTime', 'array', 'object'];
          if (!condition.operator.type || !validOperatorTypes.includes(condition.operator.type)) {
            issues.push(`Condition ${index + 1} has invalid operator type: ${condition.operator.type || 'undefined'}`);
          }

          if (!condition.operator.operation) {
            issues.push(`Condition ${index + 1} missing operator.operation`);
            condition.operator.operation = 'equals';
            fixes.push(`Added default operation "equals" to condition ${index + 1}`);
          }
        }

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
    return this.fixIfNode(params);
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

    if (!fixed.resource) {
      fixed.resource = 'sheet';
      fixes.push('Set resource to "sheet"');
    }

    if (!fixed.operation) {
      fixed.operation = 'read';
      fixes.push('Set operation to "read"');
    }

    if (!fixed.documentId) {
      issues.push('Google Sheets node missing document ID');
      fixed.documentId = {
        __rl: true,
        mode: 'id',
        value: ''
      };
      fixes.push('Set placeholder document ID (needs manual configuration)');
    } else if (typeof fixed.documentId === 'object') {
      if (!fixed.documentId.__rl) {
        fixed.documentId.__rl = true;
        fixes.push('Added __rl flag to documentId for v4.4 compatibility');
      }
      if (!fixed.documentId.mode) {
        fixed.documentId.mode = 'id';
        fixes.push('Set documentId mode to "id"');
      }
    }

    if (!fixed.sheetName) {
      fixed.sheetName = {
        __rl: true,
        mode: 'name',
        value: 'Sheet1'
      };
      fixes.push('Set default sheet name to "Sheet1"');
    } else if (typeof fixed.sheetName === 'object') {
      if (!fixed.sheetName.__rl) {
        fixed.sheetName.__rl = true;
        fixes.push('Added __rl flag to sheetName for v4.4 compatibility');
      }
      if (!fixed.sheetName.mode) {
        fixed.sheetName.mode = 'name';
        fixes.push('Set sheetName mode to "name"');
      }
    }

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
   * Fix Edit Fields node parameters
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
    let fixed = expression;

    if (fixed.includes('{{') && fixed.includes('}}')) {
      const parts: string[] = [];
      let lastIndex = 0;
      const regex = /\{\{([^}]+)\}\}/g;
      let match;

      while ((match = regex.exec(expression)) !== null) {
        if (match.index > lastIndex) {
          const textBefore = expression.substring(lastIndex, match.index);
          if (textBefore) {
            parts.push(`'${textBefore.replace(/'/g, "\\'")}'`);
          }
        }

        let exprContent = match[1].trim();

        exprContent = exprContent.replace(
          /(['"])([^'"]*?:\s+)(\+\s+\$)/g,
          "$1$2$1 $3"
        );

        if (exprContent.includes('?') && exprContent.includes(':')) {
          parts.push(`(${exprContent})`);
        } else {
          parts.push(exprContent);
        }

        lastIndex = match.index + match[0].length;
      }

      if (lastIndex < expression.length) {
        const textAfter = expression.substring(lastIndex);
        if (textAfter) {
          parts.push(`'${textAfter.replace(/'/g, "\\'")}'`);
        }
      }

      if (parts.length > 0) {
        fixed = `={{ ${parts.join(' + ')} }}`;
      }
    }

    return fixed;
  }
}

// ============================================================================
// WORKFLOW AUTO-FIXER SERVICE
// ============================================================================

type FixConfidenceLevel = 'high' | 'medium' | 'low';
type FixType =
  | 'expression-format'
  | 'typeversion-correction'
  | 'error-output-config'
  | 'node-type-correction'
  | 'webhook-missing-path';

interface AutoFixConfig {
  applyFixes: boolean;
  fixTypes?: FixType[];
  confidenceThreshold?: FixConfidenceLevel;
  maxFixes?: number;
}

interface FixOperation {
  node: string;
  field: string;
  type: FixType;
  before: any;
  after: any;
  confidence: FixConfidenceLevel;
  description: string;
}

interface AutoFixResult {
  operations: any[];
  fixes: FixOperation[];
  summary: string;
  stats: {
    total: number;
    byType: Record<FixType, number>;
    byConfidence: Record<FixConfidenceLevel, number>;
  };
}

interface ExpressionFormatIssue {
  fieldPath: string;
  currentValue: any;
  correctedValue: any;
  issueType: string;
  explanation: string;
}

interface NodeFormatIssue extends ExpressionFormatIssue {
  nodeName: string;
  nodeId: string;
}

function isNodeFormatIssue(issue: ExpressionFormatIssue): issue is NodeFormatIssue {
  return 'nodeName' in issue && 'nodeId' in issue &&
         typeof (issue as any).nodeName === 'string' &&
         typeof (issue as any).nodeId === 'string';
}

interface NodeTypeError {
  type: 'error';
  nodeId?: string;
  nodeName?: string;
  message: string;
  suggestions?: Array<{
    nodeType: string;
    confidence: number;
    reason: string;
  }>;
}

class WorkflowAutoFixer {
  private readonly defaultConfig: AutoFixConfig = {
    applyFixes: false,
    confidenceThreshold: 'medium',
    maxFixes: 50
  };

  generateFixes(
    workflow: any,
    validationResult: any,
    formatIssues: ExpressionFormatIssue[] = [],
    config: Partial<AutoFixConfig> = {}
  ): AutoFixResult {
    const fullConfig = { ...this.defaultConfig, ...config };
    const operations: any[] = [];
    const fixes: FixOperation[] = [];

    const nodeMap = new Map<string, any>();
    workflow.nodes.forEach((node: any) => {
      nodeMap.set(node.name, node);
      nodeMap.set(node.id, node);
    });

    if (!fullConfig.fixTypes || fullConfig.fixTypes.includes('expression-format')) {
      this.processExpressionFormatFixes(formatIssues, nodeMap, operations, fixes);
    }

    if (!fullConfig.fixTypes || fullConfig.fixTypes.includes('typeversion-correction')) {
      this.processTypeVersionFixes(validationResult, nodeMap, operations, fixes);
    }

    if (!fullConfig.fixTypes || fullConfig.fixTypes.includes('error-output-config')) {
      this.processErrorOutputFixes(validationResult, nodeMap, workflow, operations, fixes);
    }

    if (!fullConfig.fixTypes || fullConfig.fixTypes.includes('node-type-correction')) {
      this.processNodeTypeFixes(validationResult, nodeMap, operations, fixes);
    }

    if (!fullConfig.fixTypes || fullConfig.fixTypes.includes('webhook-missing-path')) {
      this.processWebhookPathFixes(validationResult, nodeMap, operations, fixes);
    }

    const filteredFixes = this.filterByConfidence(fixes, fullConfig.confidenceThreshold);
    const filteredOperations = this.filterOperationsByFixes(operations, filteredFixes, fixes);

    const limitedFixes = filteredFixes.slice(0, fullConfig.maxFixes);
    const limitedOperations = this.filterOperationsByFixes(filteredOperations, limitedFixes, filteredFixes);

    const stats = this.calculateStats(limitedFixes);
    const summary = this.generateSummary(stats);

    return {
      operations: limitedOperations,
      fixes: limitedFixes,
      summary,
      stats
    };
  }

  private processExpressionFormatFixes(
    formatIssues: ExpressionFormatIssue[],
    nodeMap: Map<string, any>,
    operations: any[],
    fixes: FixOperation[]
  ): void {
    const fixesByNode = new Map<string, ExpressionFormatIssue[]>();

    for (const issue of formatIssues) {
      if (issue.issueType === 'missing-prefix') {
        if (!isNodeFormatIssue(issue)) {
          console.log('Expression format issue missing node information', {
            fieldPath: issue.fieldPath,
            issueType: issue.issueType
          });
          continue;
        }

        const nodeName = issue.nodeName;

        if (!fixesByNode.has(nodeName)) {
          fixesByNode.set(nodeName, []);
        }
        fixesByNode.get(nodeName)!.push(issue);
      }
    }

    for (const [nodeName, nodeIssues] of fixesByNode) {
      const node = nodeMap.get(nodeName);
      if (!node) continue;

      const updatedParameters = JSON.parse(JSON.stringify(node.parameters || {}));

      for (const issue of nodeIssues) {
        const fieldPath = issue.fieldPath.split('.');
        this.setNestedValue(updatedParameters, fieldPath, issue.correctedValue);

        fixes.push({
          node: nodeName,
          field: issue.fieldPath,
          type: 'expression-format',
          before: issue.currentValue,
          after: issue.correctedValue,
          confidence: 'high',
          description: issue.explanation
        });
      }

      const operation: any = {
        type: 'updateNode',
        nodeId: nodeName,
        updates: {
          parameters: updatedParameters
        }
      };
      operations.push(operation);
    }
  }

  private processTypeVersionFixes(
    validationResult: any,
    nodeMap: Map<string, any>,
    operations: any[],
    fixes: FixOperation[]
  ): void {
    for (const error of validationResult.errors) {
      if (error.message.includes('typeVersion') && error.message.includes('exceeds maximum')) {
        const versionMatch = error.message.match(/typeVersion (\d+(?:\.\d+)?) exceeds maximum supported version (\d+(?:\.\d+)?)/);
        if (versionMatch) {
          const currentVersion = parseFloat(versionMatch[1]);
          const maxVersion = parseFloat(versionMatch[2]);
          const nodeName = error.nodeName || error.nodeId;

          if (!nodeName) continue;

          const node = nodeMap.get(nodeName);
          if (!node) continue;

          fixes.push({
            node: nodeName,
            field: 'typeVersion',
            type: 'typeversion-correction',
            before: currentVersion,
            after: maxVersion,
            confidence: 'medium',
            description: `Corrected typeVersion from ${currentVersion} to maximum supported ${maxVersion}`
          });

          const operation: any = {
            type: 'updateNode',
            nodeId: nodeName,
            updates: {
              typeVersion: maxVersion
            }
          };
          operations.push(operation);
        }
      }
    }
  }

  private processErrorOutputFixes(
    validationResult: any,
    nodeMap: Map<string, any>,
    workflow: any,
    operations: any[],
    fixes: FixOperation[]
  ): void {
    for (const error of validationResult.errors) {
      if (error.message.includes('onError: \'continueErrorOutput\'') &&
          error.message.includes('no error output connections')) {
        const nodeName = error.nodeName || error.nodeId;
        if (!nodeName) continue;

        const node = nodeMap.get(nodeName);
        if (!node) continue;

        fixes.push({
          node: nodeName,
          field: 'onError',
          type: 'error-output-config',
          before: 'continueErrorOutput',
          after: undefined,
          confidence: 'medium',
          description: 'Removed onError setting due to missing error output connections'
        });

        const operation: any = {
          type: 'updateNode',
          nodeId: nodeName,
          updates: {
            onError: undefined
          }
        };
        operations.push(operation);
      }
    }
  }

  private processNodeTypeFixes(
    validationResult: any,
    nodeMap: Map<string, any>,
    operations: any[],
    fixes: FixOperation[]
  ): void {
    for (const error of validationResult.errors) {
      const nodeError = error as NodeTypeError;

      if (error.message?.includes('Unknown node type:') && nodeError.suggestions) {
        const highConfidenceSuggestion = nodeError.suggestions.find(s => s.confidence >= 0.9);

        if (highConfidenceSuggestion && nodeError.nodeId) {
          const node = nodeMap.get(nodeError.nodeId) || nodeMap.get(nodeError.nodeName || '');

          if (node) {
            fixes.push({
              node: node.name,
              field: 'type',
              type: 'node-type-correction',
              before: node.type,
              after: highConfidenceSuggestion.nodeType,
              confidence: 'high',
              description: `Fix node type: "${node.type}" → "${highConfidenceSuggestion.nodeType}" (${highConfidenceSuggestion.reason})`
            });

            const operation: any = {
              type: 'updateNode',
              nodeId: node.name,
              updates: {
                type: highConfidenceSuggestion.nodeType
              }
            };
            operations.push(operation);
          }
        }
      }
    }
  }

  private processWebhookPathFixes(
    validationResult: any,
    nodeMap: Map<string, any>,
    operations: any[],
    fixes: FixOperation[]
  ): void {
    for (const error of validationResult.errors) {
      if (error.message === 'Webhook path is required') {
        const nodeName = error.nodeName || error.nodeId;
        if (!nodeName) continue;

        const node = nodeMap.get(nodeName);
        if (!node) continue;

        if (!node.type?.includes('webhook')) continue;

        const webhookId = `${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;

        const currentTypeVersion = node.typeVersion || 1;
        const needsVersionUpdate = currentTypeVersion < 2.1;

        fixes.push({
          node: nodeName,
          field: 'path',
          type: 'webhook-missing-path',
          before: undefined,
          after: webhookId,
          confidence: 'high',
          description: needsVersionUpdate
            ? `Generated webhook path and ID: ${webhookId} (also updating typeVersion to 2.1)`
            : `Generated webhook path and ID: ${webhookId}`
        });

        const updates: Record<string, any> = {
          'parameters.path': webhookId,
          'webhookId': webhookId
        };

        if (needsVersionUpdate) {
          updates['typeVersion'] = 2.1;
        }

        const operation: any = {
          type: 'updateNode',
          nodeId: nodeName,
          updates
        };
        operations.push(operation);
      }
    }
  }

  private setNestedValue(obj: any, path: string[], value: any): void {
    if (!obj || typeof obj !== 'object') {
      throw new Error('Cannot set value on non-object');
    }

    if (path.length === 0) {
      throw new Error('Cannot set value with empty path');
    }

    try {
      let current = obj;

      for (let i = 0; i < path.length - 1; i++) {
        const key = path[i];

        if (key.includes('[')) {
          const matches = key.match(/^([^[]+)\[(\d+)\]$/);
          if (!matches) {
            throw new Error(`Invalid array notation: ${key}`);
          }

          const [, arrayKey, indexStr] = matches;
          const index = parseInt(indexStr, 10);

          if (isNaN(index) || index < 0) {
            throw new Error(`Invalid array index: ${indexStr}`);
          }

          if (!current[arrayKey]) {
            current[arrayKey] = [];
          }

          if (!Array.isArray(current[arrayKey])) {
            throw new Error(`Expected array at ${arrayKey}, got ${typeof current[arrayKey]}`);
          }

          while (current[arrayKey].length <= index) {
            current[arrayKey].push({});
          }

          current = current[arrayKey][index];
        } else {
          if (current[key] === null || current[key] === undefined) {
            current[key] = {};
          }

          if (typeof current[key] !== 'object' || Array.isArray(current[key])) {
            throw new Error(`Cannot traverse through ${typeof current[key]} at ${key}`);
          }

          current = current[key];
        }
      }

      const lastKey = path[path.length - 1];

      if (lastKey.includes('[')) {
        const matches = lastKey.match(/^([^[]+)\[(\d+)\]$/);
        if (!matches) {
          throw new Error(`Invalid array notation: ${lastKey}`);
        }

        const [, arrayKey, indexStr] = matches;
        const index = parseInt(indexStr, 10);

        if (isNaN(index) || index < 0) {
          throw new Error(`Invalid array index: ${indexStr}`);
        }

        if (!current[arrayKey]) {
          current[arrayKey] = [];
        }

        if (!Array.isArray(current[arrayKey])) {
          throw new Error(`Expected array at ${arrayKey}, got ${typeof current[arrayKey]}`);
        }

        while (current[arrayKey].length <= index) {
          current[arrayKey].push(null);
        }

        current[arrayKey][index] = value;
      } else {
        current[lastKey] = value;
      }
    } catch (error) {
      console.log('Failed to set nested value', {
        path: path.join('.'),
        error: error instanceof Error ? error.message : String(error)
      });
      throw error;
    }
  }

  private filterByConfidence(
    fixes: FixOperation[],
    threshold?: FixConfidenceLevel
  ): FixOperation[] {
    if (!threshold) return fixes;

    const levels: FixConfidenceLevel[] = ['high', 'medium', 'low'];
    const thresholdIndex = levels.indexOf(threshold);

    return fixes.filter(fix => {
      const fixIndex = levels.indexOf(fix.confidence);
      return fixIndex <= thresholdIndex;
    });
  }

  private filterOperationsByFixes(
    operations: any[],
    filteredFixes: FixOperation[],
    allFixes: FixOperation[]
  ): any[] {
    const fixedNodes = new Set(filteredFixes.map(f => f.node));
    return operations.filter(op => {
      if (op.type === 'updateNode') {
        return fixedNodes.has(op.nodeId || '');
      }
      return true;
    });
  }

  private calculateStats(fixes: FixOperation[]): AutoFixResult['stats'] {
    const stats: AutoFixResult['stats'] = {
      total: fixes.length,
      byType: {
        'expression-format': 0,
        'typeversion-correction': 0,
        'error-output-config': 0,
        'node-type-correction': 0,
        'webhook-missing-path': 0
      },
      byConfidence: {
        'high': 0,
        'medium': 0,
        'low': 0
      }
    };

    for (const fix of fixes) {
      stats.byType[fix.type]++;
      stats.byConfidence[fix.confidence]++;
    }

    return stats;
  }

  private generateSummary(stats: AutoFixResult['stats']): string {
    if (stats.total === 0) {
      return 'No fixes available';
    }

    const parts: string[] = [];

    if (stats.byType['expression-format'] > 0) {
      parts.push(`${stats.byType['expression-format']} expression format ${stats.byType['expression-format'] === 1 ? 'error' : 'errors'}`);
    }
    if (stats.byType['typeversion-correction'] > 0) {
      parts.push(`${stats.byType['typeversion-correction']} version ${stats.byType['typeversion-correction'] === 1 ? 'issue' : 'issues'}`);
    }
    if (stats.byType['error-output-config'] > 0) {
      parts.push(`${stats.byType['error-output-config']} error output ${stats.byType['error-output-config'] === 1 ? 'configuration' : 'configurations'}`);
    }
    if (stats.byType['node-type-correction'] > 0) {
      parts.push(`${stats.byType['node-type-correction']} node type ${stats.byType['node-type-correction'] === 1 ? 'correction' : 'corrections'}`);
    }
    if (stats.byType['webhook-missing-path'] > 0) {
      parts.push(`${stats.byType['webhook-missing-path']} webhook ${stats.byType['webhook-missing-path'] === 1 ? 'path' : 'paths'}`);
    }

    if (parts.length === 0) {
      return `Fixed ${stats.total} ${stats.total === 1 ? 'issue' : 'issues'}`;
    }

    return `Fixed ${parts.join(', ')}`;
  }
}

// ============================================================================
// NATIVE NODE SUGGESTER SERVICE
// ============================================================================

const CODE_NODE_ALTERNATIVES: Record<string, {
  nodeType: string;
  operation?: string;
  resource?: string;
  description: string;
  example?: string;
}> = {
  'filter_data': {
    nodeType: 'n8n-nodes-base.filter',
    description: 'Filter items based on conditions',
    example: 'Use Filter node with conditions instead of filtering in Code'
  },
  'transform_json': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Transform and map data fields',
    example: 'Use Set node to map/transform fields: {{ $json.oldField }} → newField'
  },
  'merge_data': {
    nodeType: 'n8n-nodes-base.merge',
    description: 'Combine data from multiple sources',
    example: 'Use Merge node to combine outputs from multiple branches'
  },
  'aggregate_data': {
    nodeType: 'n8n-nodes-base.aggregate',
    description: 'Group and aggregate data (sum, count, avg, etc.)',
    example: 'Use Aggregate node for groupBy, sum, count operations'
  },
  'deduplicate': {
    nodeType: 'n8n-nodes-base.removeDuplicates',
    description: 'Remove duplicate items',
    example: 'Use Remove Duplicates node instead of filtering in Code'
  },
  'sort_data': {
    nodeType: 'n8n-nodes-base.sort',
    description: 'Sort items by field(s)',
    example: 'Use Sort node with field name and direction'
  },
  'limit_items': {
    nodeType: 'n8n-nodes-base.limit',
    description: 'Limit number of items',
    example: 'Use Limit node to get first N items'
  },
  'split_batch': {
    nodeType: 'n8n-nodes-base.splitInBatches',
    description: 'Split items into batches for processing',
    example: 'Use Split In Batches for batch processing'
  },
  'conditional_logic': {
    nodeType: 'n8n-nodes-base.if',
    description: 'If/else conditional logic',
    example: 'Use IF node with conditions instead of if statements in Code'
  },
  'switch_case': {
    nodeType: 'n8n-nodes-base.switch',
    description: 'Switch/case routing logic',
    example: 'Use Switch node for multi-branch routing'
  },
  'loop_items': {
    nodeType: 'n8n-nodes-base.splitInBatches',
    description: 'Loop through items',
    example: 'Use Split In Batches for iterating over items'
  },
  'format_string': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Format strings with expressions',
    example: 'Use Set node with expressions: {{ $json.firstName + " " + $json.lastName }}'
  },
  'parse_json': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Parse JSON fields',
    example: 'Use Set node with {{ $json }} expression to access nested fields'
  },
  'extract_field': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Extract specific fields',
    example: 'Use Set node to extract: {{ $json.data.items[0].id }}'
  },
  'concatenate': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Concatenate strings',
    example: 'Use Set node with expression: {{ $json.field1 + " " + $json.field2 }}'
  },
  'uppercase_lowercase': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Change text case',
    example: 'Use Set node with: {{ $json.text.toUpperCase() }} or .toLowerCase()'
  },
  'trim_string': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Trim whitespace',
    example: 'Use Set node with: {{ $json.text.trim() }}'
  },
  'replace_text': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Replace text patterns',
    example: 'Use Set node with: {{ $json.text.replace("old", "new") }}'
  },
  'format_date': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Format dates',
    example: 'Use Set node with: {{ $now.toFormat("yyyy-MM-dd") }}'
  },
  'date_math': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Date calculations',
    example: 'Use Set node with: {{ $now.plus({days: 7}) }}'
  },
  'parse_date': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Parse date strings',
    example: 'Use Set node with: {{ DateTime.fromISO($json.dateString) }}'
  },
  'api_call': {
    nodeType: 'n8n-nodes-base.httpRequest',
    description: 'Make HTTP API calls',
    example: 'Use HTTP Request node for GET/POST/PUT/DELETE requests'
  },
  'webhook_receive': {
    nodeType: 'n8n-nodes-base.webhook',
    description: 'Receive webhook data',
    example: 'Use Webhook node as trigger'
  },
  'webhook_respond': {
    nodeType: 'n8n-nodes-base.respondToWebhook',
    description: 'Respond to webhook',
    example: 'Use Respond to Webhook node to send response'
  },
  'query_database': {
    nodeType: 'n8n-nodes-base.postgres',
    description: 'Query database',
    example: 'Use native database nodes (Postgres, MySQL, MongoDB, etc.)'
  },
  'insert_record': {
    nodeType: 'n8n-nodes-base.postgres',
    description: 'Insert database records',
    example: 'Use native database node with Insert operation'
  },
  'read_file': {
    nodeType: 'n8n-nodes-base.readBinaryFile',
    description: 'Read file contents',
    example: 'Use Read Binary File node'
  },
  'write_file': {
    nodeType: 'n8n-nodes-base.writeBinaryFile',
    description: 'Write file contents',
    example: 'Use Write Binary File node'
  },
  'parse_csv': {
    nodeType: 'n8n-nodes-base.spreadsheetFile',
    description: 'Parse CSV/Excel files',
    example: 'Use Spreadsheet File node to read CSV/Excel'
  },
  'ai_chat': {
    nodeType: '@n8n/n8n-nodes-langchain.agent',
    description: 'AI conversational agent',
    example: 'Use AI Agent node for intelligent conversations'
  },
  'extract_info': {
    nodeType: '@n8n/n8n-nodes-langchain.informationExtractor',
    description: 'Extract structured data from text',
    example: 'Use Information Extractor node for AI-powered extraction'
  },
  'classify_text': {
    nodeType: '@n8n/n8n-nodes-langchain.textClassifier',
    description: 'Classify text into categories',
    example: 'Use Text Classifier node for categorization'
  },
  'map_array': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Transform array items',
    example: 'n8n automatically iterates over items - use Set node to transform each'
  },
  'reduce_array': {
    nodeType: 'n8n-nodes-base.aggregate',
    description: 'Reduce array to single value',
    example: 'Use Aggregate node for sum, count, avg operations'
  },
  'find_item': {
    nodeType: 'n8n-nodes-base.filter',
    description: 'Find specific items',
    example: 'Use Filter node with conditions + Limit node'
  },
  'flatten_array': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Flatten nested arrays',
    example: 'Use Set node with expression: {{ $json.items.flat() }}'
  },
  'calculate': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Mathematical calculations',
    example: 'Use Set node with expressions: {{ $json.price * 1.2 }}'
  },
  'round_number': {
    nodeType: 'n8n-nodes-base.set',
    description: 'Round numbers',
    example: 'Use Set node with: {{ Math.round($json.value) }}'
  },
  'validate_data': {
    nodeType: 'n8n-nodes-base.if',
    description: 'Validate data meets conditions',
    example: 'Use IF node to check conditions and route accordingly'
  },
  'check_exists': {
    nodeType: 'n8n-nodes-base.if',
    description: 'Check if field exists',
    example: 'Use IF node with condition: {{ $json.field !== undefined }}'
  }
};

const CODE_PATTERNS: Array<{
  pattern: RegExp;
  suggestion: string;
  confidence: 'high' | 'medium' | 'low';
}> = [
  { pattern: /\.filter\(/i, suggestion: 'filter_data', confidence: 'high' },
  { pattern: /\.map\(/i, suggestion: 'map_array', confidence: 'high' },
  { pattern: /\.reduce\(/i, suggestion: 'reduce_array', confidence: 'medium' },
  { pattern: /\.find\(/i, suggestion: 'find_item', confidence: 'high' },
  { pattern: /\.sort\(/i, suggestion: 'sort_data', confidence: 'high' },
  { pattern: /\.slice\(/i, suggestion: 'limit_items', confidence: 'medium' },
  { pattern: /\.flat\(/i, suggestion: 'flatten_array', confidence: 'medium' },
  { pattern: /\.toUpperCase\(\)|\.toLowerCase\(\)/i, suggestion: 'uppercase_lowercase', confidence: 'high' },
  { pattern: /\.trim\(\)/i, suggestion: 'trim_string', confidence: 'high' },
  { pattern: /\.replace\(/i, suggestion: 'replace_text', confidence: 'high' },
  { pattern: /\+.*\+.*string|concat/i, suggestion: 'concatenate', confidence: 'medium' },
  { pattern: /JSON\.parse/i, suggestion: 'parse_json', confidence: 'high' },
  { pattern: /\$json\./i, suggestion: 'extract_field', confidence: 'medium' },
  { pattern: /^if\s*\(/m, suggestion: 'conditional_logic', confidence: 'high' },
  { pattern: /switch\s*\(/i, suggestion: 'switch_case', confidence: 'high' },
  { pattern: /fetch\(|axios\.|http\./i, suggestion: 'api_call', confidence: 'high' },
  { pattern: /new Date\(|Date\./i, suggestion: 'format_date', confidence: 'medium' },
  { pattern: /\.toISOString\(\)|\.toFormat\(/i, suggestion: 'format_date', confidence: 'high' },
  { pattern: /Math\.(round|floor|ceil)/i, suggestion: 'round_number', confidence: 'high' },
  { pattern: /\*|\+|-|\/\s*[\d.]/i, suggestion: 'calculate', confidence: 'low' },
  { pattern: /groupBy|aggregate|sum|count|average/i, suggestion: 'aggregate_data', confidence: 'high' },
  { pattern: /!==\s*undefined|typeof.*!==|hasOwnProperty/i, suggestion: 'validate_data', confidence: 'medium' }
];

interface CodeNodeSuggestion {
  nodeName: string;
  nodeId: string;
  suggestions: Array<{
    operationType: string;
    nativeNode: string;
    description: string;
    example: string;
    confidence: 'high' | 'medium' | 'low';
  }>;
  codeSnippet?: string;
}

class NativeNodeSuggester {
  analyzeWorkflow(nodes: any[]): CodeNodeSuggestion[] {
    const suggestions: CodeNodeSuggestion[] = [];

    for (const node of nodes) {
      if (node.type !== 'n8n-nodes-base.code') {
        continue;
      }

      const jsCode = node.parameters?.jsCode as string;
      if (!jsCode || typeof jsCode !== 'string') {
        continue;
      }

      const nodeSuggestions = this.analyzeCodeContent(jsCode);

      if (nodeSuggestions.length > 0) {
        suggestions.push({
          nodeName: node.name,
          nodeId: node.id,
          suggestions: nodeSuggestions,
          codeSnippet: jsCode.length > 200 ? jsCode.substring(0, 200) + '...' : jsCode
        });
      }
    }

    return suggestions;
  }

  private analyzeCodeContent(jsCode: string): Array<{
    operationType: string;
    nativeNode: string;
    description: string;
    example: string;
    confidence: 'high' | 'medium' | 'low';
  }> {
    const suggestions: Array<{
      operationType: string;
      nativeNode: string;
      description: string;
      example: string;
      confidence: 'high' | 'medium' | 'low';
    }> = [];

    const foundPatterns = new Set<string>();

    for (const { pattern, suggestion, confidence } of CODE_PATTERNS) {
      if (pattern.test(jsCode) && !foundPatterns.has(suggestion)) {
        foundPatterns.add(suggestion);

        const alternative = CODE_NODE_ALTERNATIVES[suggestion];
        if (alternative) {
          suggestions.push({
            operationType: suggestion,
            nativeNode: alternative.nodeType,
            description: alternative.description,
            example: alternative.example || '',
            confidence
          });
        }
      }
    }

    suggestions.sort((a, b) => {
      const confidenceOrder = { high: 3, medium: 2, low: 1 };
      return confidenceOrder[b.confidence] - confidenceOrder[a.confidence];
    });

    return suggestions;
  }

  getSuggestion(operationType: string): typeof CODE_NODE_ALTERNATIVES[string] | null {
    return CODE_NODE_ALTERNATIVES[operationType] || null;
  }

  getAllOperationTypes(): string[] {
    return Object.keys(CODE_NODE_ALTERNATIVES);
  }

  hasNativeAlternative(operationType: string): boolean {
    return operationType in CODE_NODE_ALTERNATIVES;
  }
}

/**
 * MCP Protocol Handler for Cloudflare Workers
 */
export class WorkerMCPHandler {
  private db: CloudflareD1Adapter;
  private clientInfo: any = null;
  private protocolVersion: string = '2024-11-05';
  private n8nApiUrl?: string;
  private n8nApiKey?: string;

  constructor(db: CloudflareD1Adapter, options?: { n8nApiUrl?: string; n8nApiKey?: string }) {
    this.db = db;
    this.n8nApiUrl = options?.n8nApiUrl;
    this.n8nApiKey = options?.n8nApiKey;
  }

  /**
   * Handle MCP protocol request
   */
  async handleRequest(request: MCPRequest): Promise<MCPResponse | null> {
    try {
      const { method, params, id } = request;

      // Handle notifications (no id field, no response expected)
      if (id === undefined || id === null) {
        return this.handleNotification(method, params);
      }

      switch (method) {
        case 'initialize':
          return this.handleInitialize(params, id);
        case 'tools/list':
          return this.handleListTools(id);
        case 'tools/call':
          return await this.handleCallTool(params, id);
        default:
          return this.errorResponse(id, -32601, `Method not found: ${method}`);
      }
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      return this.errorResponse(request.id, -32603, 'Internal error', errorMessage);
    }
  }

  /**
   * Handle MCP notifications (no response expected)
   */
  private handleNotification(method: string, params: any): null {
    // Log notification for debugging
    console.log(`Received notification: ${method}`, params ? JSON.stringify(params) : '');

    // Handle known notifications
    switch (method) {
      case 'notifications/initialized':
        // Client has initialized - no action needed
        console.log('Client initialized successfully');
        break;
      case 'notifications/cancelled':
        // Request was cancelled - no action needed
        console.log('Request cancelled by client');
        break;
      default:
        // Unknown notification - log and ignore
        console.log(`Unknown notification: ${method}`);
    }

    // Notifications don't return responses
    return null;
  }

  /**
   * Handle initialize request
   */
  private handleInitialize(params: any, id?: string | number | null): MCPResponse {
    this.clientInfo = params?.clientInfo || null;

    return {
      jsonrpc: '2.0',
      id,
      result: {
        protocolVersion: this.protocolVersion,
        capabilities: {
          tools: {},
        },
        serverInfo: {
          name: 'n8n-mcp-worker',
          version: '2.14.12',
        },
      },
    };
  }

  /**
   * Handle list tools request
   */
  private handleListTools(id?: string | number | null): MCPResponse {
    const tools: MCPToolDefinition[] = [
      // Core Discovery Tools
      {
        name: 'tools_documentation',
        description: 'Get usage documentation for MCP tools. Returns quick start guide or detailed docs for specific tools.',
        inputSchema: {
          type: 'object',
          properties: {
            topic: {
              type: 'string',
              description: 'Tool name (e.g., "search_nodes") or "overview" for general guide. Leave empty for quick reference.',
            },
            depth: {
              type: 'string',
              enum: ['essentials', 'full'],
              description: 'Level of detail. "essentials" (default) for quick reference, "full" for comprehensive docs.',
              default: 'essentials',
            },
          },
        },
      },
      {
        name: 'list_nodes',
        description: 'Browse available n8n nodes. Returns compact results by default (nodeType + displayName only). Use compact=false for full details. Filter by package, category, or AI capabilities.',
        inputSchema: {
          type: 'object',
          properties: {
            package: {
              type: 'string',
              description: '"n8n-nodes-base" (core) or "@n8n/n8n-nodes-langchain" (AI)',
            },
            category: {
              type: 'string',
              description: 'trigger|transform|output|input|AI',
            },
            isAITool: {
              type: 'boolean',
              description: 'Filter AI-capable nodes',
            },
            limit: {
              type: 'number',
              description: 'Max results (default 10)',
              default: 10,
            },
            compact: {
              type: 'boolean',
              description: 'Compact mode (nodeType + displayName only). Default true. Set false for full details.',
              default: true,
            },
          },
        },
      },
      {
        name: 'search_nodes',
        description: 'Search for n8n nodes by name, description, or functionality. Returns compact results by default (nodeType + displayName only). Use compact=false for full details.',
        inputSchema: {
          type: 'object',
          properties: {
            query: {
              type: 'string',
              description: 'Search query',
            },
            limit: {
              type: 'number',
              description: 'Max results (default 10)',
              default: 10,
            },
            compact: {
              type: 'boolean',
              description: 'Compact mode (nodeType + displayName only). Default true. Set false for full details.',
              default: true,
            },
          },
          required: ['query'],
        },
      },
      {
        name: 'get_node_info',
        description: 'Get node documentation and schema. Use format parameter to control detail level. For full schemas, use format="full".',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'Full node type (e.g., "nodes-base.httpRequest")',
            },
            format: {
              type: 'string',
              enum: ['minimal', 'standard', 'full'],
              description: 'Response format: "minimal" (name+version+operations, ~500 tokens, default), "standard" (essential properties, ~2K tokens), "full" (complete schema, ~34K tokens)',
              default: 'minimal',
            },
          },
          required: ['nodeType'],
        },
      },
      {
        name: 'list_ai_tools',
        description: 'Browse nodes that work as AI Agent tools. Returns compact results by default (nodeType + displayName only). Use compact=false for full details.',
        inputSchema: {
          type: 'object',
          properties: {
            limit: {
              type: 'number',
              description: 'Max results (default 20)',
              default: 20,
            },
            compact: {
              type: 'boolean',
              description: 'Compact mode (nodeType + displayName only). Default true. Set false for full details.',
              default: true,
            },
          },
        },
      },
      {
        name: 'get_node_documentation',
        description: 'Get human-readable documentation with examples and usage patterns. Covers 87% of nodes.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'Full type with prefix: "nodes-base.slack"',
            },
          },
          required: ['nodeType'],
        },
      },
      {
        name: 'get_database_statistics',
        description: 'Get database statistics including node counts.',
        inputSchema: {
          type: 'object',
          properties: {},
        },
      },
      {
        name: 'get_node_essentials',
        description: 'Get essential node configuration info. Use depth parameter to control detail level. Use this instead of get_node_info for faster responses.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'Full type: "nodes-base.httpRequest"',
            },
            depth: {
              type: 'string',
              enum: ['minimal', 'standard', 'full'],
              description: 'Response detail: "minimal" (name+operations, ~500 tokens), "standard" (essential params, ~2K tokens, default), "full" (all properties, ~9K tokens)',
              default: 'standard',
            },
          },
          required: ['nodeType'],
        },
      },
      {
        name: 'search_node_properties',
        description: 'Find specific properties in a node (auth, headers, body, etc). Returns paths and descriptions.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'Full type with prefix',
            },
            query: {
              type: 'string',
              description: 'Property to find: "auth", "header", "body", "json"',
            },
            maxResults: {
              type: 'number',
              description: 'Max results (default 20)',
              default: 20,
            },
          },
          required: ['nodeType', 'query'],
        },
      },
      {
        name: 'get_property_dependencies',
        description: 'Shows property dependencies and visibility rules. Example: sendBody=true reveals body fields.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'The node type to analyze (e.g., "nodes-base.httpRequest")',
            },
            config: {
              type: 'object',
              description: 'Optional partial configuration to check visibility impact',
            },
          },
          required: ['nodeType'],
        },
      },
      {
        name: 'list_tasks',
        description: 'List task templates by category: HTTP/API, Webhooks, Database, AI, Data Processing, Communication.',
        inputSchema: {
          type: 'object',
          properties: {
            category: {
              type: 'string',
              description: 'Filter by category (optional)',
            },
          },
        },
      },
      {
        name: 'get_node_for_task',
        description: 'Get ready-to-use pre-configured node for common tasks. Use list_tasks to see all available task templates.',
        inputSchema: {
          type: 'object',
          properties: {
            task: {
              type: 'string',
              description: 'Task name. See list_tasks for options.',
            },
          },
          required: ['task'],
        },
      },
      // Template System Tools
      {
        name: 'list_templates',
        description: 'List workflow templates with pagination. Includes name, description, views, node count.',
        inputSchema: {
          type: 'object',
          properties: {
            limit: {
              type: 'number',
              description: 'Number of results (1-100). Default 10.',
              default: 10,
            },
            offset: {
              type: 'number',
              description: 'Pagination offset. Default 0.',
              default: 0,
            },
            sortBy: {
              type: 'string',
              enum: ['views', 'created_at', 'name'],
              description: 'Sort field. Default: views.',
              default: 'views',
            },
          },
        },
      },
      {
        name: 'list_node_templates',
        description: 'Find templates using specific nodes. Use FULL node types like "n8n-nodes-base.slack".',
        inputSchema: {
          type: 'object',
          properties: {
            nodeTypes: {
              type: 'array',
              items: { type: 'string' },
              description: 'Array of node types',
            },
            limit: {
              type: 'number',
              description: 'Max results. Default 10.',
              default: 10,
            },
          },
          required: ['nodeTypes'],
        },
      },
      {
        name: 'get_template',
        description: 'Get template by ID. Choose mode: nodes_only, structure, or full workflow.',
        inputSchema: {
          type: 'object',
          properties: {
            templateId: {
              type: 'number',
              description: 'Template ID',
            },
            mode: {
              type: 'string',
              enum: ['nodes_only', 'structure', 'full'],
              description: 'Response detail level. Default: full.',
              default: 'full',
            },
          },
          required: ['templateId'],
        },
      },
      {
        name: 'search_templates',
        description: 'Search templates by name/description keywords. Returns paginated results.',
        inputSchema: {
          type: 'object',
          properties: {
            query: {
              type: 'string',
              description: 'Search keyword',
            },
            limit: {
              type: 'number',
              description: 'Max results. Default 20.',
              default: 20,
            },
          },
          required: ['query'],
        },
      },
      {
        name: 'search_templates_by_metadata',
        description: 'Search templates by AI-generated metadata. Filter by category, complexity, setup time.',
        inputSchema: {
          type: 'object',
          properties: {
            category: {
              type: 'string',
              description: 'Filter by category',
            },
            complexity: {
              type: 'string',
              enum: ['simple', 'medium', 'complex'],
              description: 'Filter by complexity',
            },
            maxSetupMinutes: {
              type: 'number',
              description: 'Maximum setup time',
            },
            limit: {
              type: 'number',
              description: 'Max results. Default 20.',
              default: 20,
            },
          },
        },
      },
      {
        name: 'normalize_automation_request',
        description: 'Convert natural language automation request into structured workflow spec. Returns trigger, actions, conditions with confidence.',
        inputSchema: {
          type: 'object',
          properties: {
            request: {
              type: 'string',
              description: 'Natural language automation description',
            },
          },
          required: ['request'],
        },
      },
      {
        name: 'get_templates_for_task',
        description: 'Curated templates by task. Returns paginated results sorted by popularity.',
        inputSchema: {
          type: 'object',
          properties: {
            task: {
              type: 'string',
              enum: [
                'ai_automation',
                'data_sync',
                'webhook_processing',
                'email_automation',
                'slack_integration',
                'data_transformation',
                'file_processing',
                'scheduling',
                'api_integration',
                'database_operations',
              ],
              description: 'The type of task',
            },
            limit: {
              type: 'number',
              description: 'Maximum results. Default 10.',
              default: 10,
            },
            offset: {
              type: 'number',
              description: 'Pagination offset. Default 0.',
              default: 0,
            },
          },
          required: ['task'],
        },
      },
      {
        name: 'get_featured_templates',
        description: 'Get top 50 curated templates. Handpicked for quality, diversity, and practical value.',
        inputSchema: {
          type: 'object',
          properties: {
            limit: {
              type: 'number',
              description: 'Maximum templates (1-50). Default 50.',
              default: 50,
            },
            offset: {
              type: 'number',
              description: 'Pagination offset. Default 0.',
              default: 0,
            },
          },
        },
      },
      {
        name: 'get_beginner_templates',
        description: 'Get 50 beginner-friendly templates. Simple workflows (2-5 nodes) with clear docs.',
        inputSchema: {
          type: 'object',
          properties: {
            limit: {
              type: 'number',
              description: 'Maximum templates (1-50). Default 50.',
              default: 50,
            },
            offset: {
              type: 'number',
              description: 'Pagination offset. Default 0.',
              default: 0,
            },
          },
        },
      },
      {
        name: 'get_advanced_templates',
        description: 'Get 50 advanced templates. Complex workflows (10+ nodes) with loops, error handling, AI agents.',
        inputSchema: {
          type: 'object',
          properties: {
            limit: {
              type: 'number',
              description: 'Maximum templates (1-50). Default 50.',
              default: 50,
            },
            offset: {
              type: 'number',
              description: 'Pagination offset. Default 0.',
              default: 0,
            },
          },
        },
      },
      {
        name: 'get_ai_templates',
        description: 'Get 30 AI automation templates. Uses OpenAI, LangChain, AI agents. Learn AI integration patterns.',
        inputSchema: {
          type: 'object',
          properties: {
            limit: {
              type: 'number',
              description: 'Maximum templates (1-30). Default 30.',
              default: 30,
            },
            offset: {
              type: 'number',
              description: 'Pagination offset. Default 0.',
              default: 0,
            },
          },
        },
      },
      {
        name: 'get_templates_by_service',
        description: 'Get templates for specific service (slack, google-sheets, airtable, discord, notion, github, gmail).',
        inputSchema: {
          type: 'object',
          properties: {
            service: {
              type: 'string',
              enum: ['slack', 'google-sheets', 'airtable', 'discord', 'notion', 'github', 'gmail'],
              description: 'Service name',
            },
            limit: {
              type: 'number',
              description: 'Maximum templates. Default 20.',
              default: 20,
            },
            offset: {
              type: 'number',
              description: 'Pagination offset. Default 0.',
              default: 0,
            },
          },
          required: ['service'],
        },
      },
      {
        name: 'list_collections',
        description: 'List all available template collections. Shows collection names and sizes.',
        inputSchema: {
          type: 'object',
          properties: {},
        },
      },
      {
        name: 'analyze_ai_workflow',
        description: 'Analyze workflows containing AI nodes. Identifies RAG patterns, agent configurations, and provides recommendations.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Complete workflow object with nodes and connections',
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'list_ai_nodes_by_type',
        description: 'List all available AI agent and AI-related nodes. Returns compact results by default (nodeType + displayName only). Use compact=false for full details.',
        inputSchema: {
          type: 'object',
          properties: {
            filterByType: {
              type: 'string',
              description: 'Optional AI node type filter (e.g., "ai_agent", "ai_vector_store")',
            },
            limit: {
              type: 'number',
              description: 'Max results (default 20)',
              default: 20,
            },
            compact: {
              type: 'boolean',
              description: 'Compact mode (nodeType + displayName only). Default true. Set false for full details.',
              default: true,
            },
          },
        },
      },
      {
        name: 'validate_sub_workflow_chain',
        description: 'Validate workflows that call other workflows (sub-workflows). Detects circular references and performance issues.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Parent workflow containing Execute Workflow nodes',
            },
            checkDepth: {
              type: 'boolean',
              description: 'Analyze sub-workflow nesting depth. Default true.',
              default: true,
            },
            maxDepth: {
              type: 'number',
              description: 'Maximum allowed depth. Default 10.',
              default: 10,
            },
          },
          required: ['workflow'],
        },
      },
      // Validation Tools
      {
        name: 'validate_node_operation',
        description: 'Validate individual node configuration. Returns detailed validation with errors, warnings, and fixes.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'Node type (e.g., "nodes-base.slack")',
            },
            config: {
              type: 'object',
              description: 'Configuration object',
            },
            profile: {
              type: 'string',
              enum: ['minimal', 'runtime', 'ai-friendly', 'strict'],
              description: 'Validation profile. Default: ai-friendly',
              default: 'ai-friendly',
            },
          },
          required: ['nodeType', 'config'],
        },
      },
      {
        name: 'validate_node_minimal',
        description: 'Quick validation - check required fields only.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'Node type',
            },
            config: {
              type: 'object',
              description: 'Config object',
            },
          },
          required: ['nodeType', 'config'],
        },
      },
      {
        name: 'get_node_as_tool_info',
        description: 'Get info on using any node as AI tool. Shows requirements and examples.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeType: {
              type: 'string',
              description: 'Node type with prefix',
            },
          },
          required: ['nodeType'],
        },
      },
      {
        name: 'validate_workflow',
        description: 'Complete workflow validation before deployment. Validates nodes, connections, and expressions.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Complete workflow JSON',
            },
            options: {
              type: 'object',
              properties: {
                validateNodes: {
                  type: 'boolean',
                  default: true,
                },
                validateConnections: {
                  type: 'boolean',
                  default: true,
                },
                validateExpressions: {
                  type: 'boolean',
                  default: true,
                },
              },
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'validate_workflow_connections',
        description: 'Validate workflow connections only. Fast structure check.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Workflow JSON',
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'validate_workflow_expressions',
        description: 'Validate n8n expressions syntax.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Workflow JSON',
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'find_templates_by_nodes',
        description: 'Find templates using specific node types. Can require ALL nodes or ANY nodes.',
        inputSchema: {
          type: 'object',
          properties: {
            nodeTypes: {
              type: 'array',
              items: { type: 'string' },
              description: 'Array of node type names. Examples: ["Slack", "HTTP Request"], ["OpenAI", "Pinecone"]',
            },
            matchAll: {
              type: 'boolean',
              description: 'If true, requires ALL nodes (AND). If false, requires ANY (OR). Default true.',
              default: true,
            },
            limit: {
              type: 'number',
              description: 'Maximum results. Default 20, max 100.',
              default: 20,
            },
          },
          required: ['nodeTypes'],
        },
      },
      {
        name: 'get_template_recommendations',
        description: 'Get AI-curated template recommendations based on user skill and preferences.',
        inputSchema: {
          type: 'object',
          properties: {
            description: {
              type: 'string',
              description: 'Natural language description. Examples: "automate customer emails", "sync data"',
            },
            userSkillLevel: {
              type: 'string',
              enum: ['beginner', 'intermediate', 'advanced'],
              description: 'User skill level. Default: intermediate',
              default: 'intermediate',
            },
            preferredNodes: {
              type: 'array',
              items: { type: 'string' },
              description: 'Preferred node types. Example: ["Slack", "OpenAI"]',
            },
            limit: {
              type: 'number',
              description: 'Maximum recommendations. Default 10, max 30.',
              default: 10,
            },
          },
          required: ['description'],
        },
      },
      {
        name: 'search_templates_by_prompt',
        description: 'Search 2,297+ templates by natural language prompt. Includes training dataset with rich context.',
        inputSchema: {
          type: 'object',
          properties: {
            prompt: {
              type: 'string',
              description: 'Natural language prompt. Example: "send Slack when data changes"',
            },
            complexity: {
              type: 'string',
              enum: ['simple', 'moderate', 'advanced'],
              description: 'Filter by complexity. Default: all',
            },
            maxSetupMinutes: {
              type: 'number',
              description: 'Maximum setup time in minutes',
            },
            requiredNodes: {
              type: 'array',
              items: { type: 'string' },
              description: 'Nodes that MUST be included. Example: ["Slack", "HTTP Request"]',
            },
            limit: {
              type: 'number',
              description: 'Maximum results. Default 20, max 100.',
              default: 20,
            },
          },
          required: ['prompt'],
        },
      },
      {
        name: 'analyze_workflow_complexity',
        description: 'Analyze workflow complexity: node count, connections, expressions, nesting. Returns score (0-100) and recommendations.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Complete workflow JSON with nodes and connections',
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'estimate_workflow_performance',
        description: 'Estimate workflow performance: execution time, memory usage, CPU/network load. Identifies bottlenecks.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Complete workflow JSON with nodes and connections',
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'validate_workflow_dependencies',
        description: 'Validate workflow dependencies: credentials, external services, node versions. Detects missing credentials and deprecated nodes.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Complete workflow JSON with nodes and connections',
            },
          },
          required: ['workflow'],
        },
      },
      // N8N Workflow Management Tools
      {
        name: 'n8n_create_workflow',
        description: 'Create new workflow in n8n instance. Workflow will be created as INACTIVE with DEFAULT SETTINGS (n8n API restrictions). Use n8n_update_full_workflow to activate or change settings. Requires N8N_API_URL and N8N_API_TOKEN.',
        inputSchema: {
          type: 'object',
          properties: {
            name: {
              type: 'string',
              description: 'Workflow name',
            },
            nodes: {
              type: 'array',
              description: 'Array of workflow nodes',
            },
            connections: {
              type: 'object',
              description: 'Node connections object (default: {})',
            },
          },
          required: ['name', 'nodes'],
        },
      },
      {
        name: 'n8n_get_workflow',
        description: 'Get workflow by ID from n8n.',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
          },
          required: ['workflowId'],
        },
      },
      {
        name: 'n8n_list_workflows',
        description: 'List all workflows from n8n instance.',
        inputSchema: {
          type: 'object',
          properties: {
            active: {
              type: 'boolean',
              description: 'Filter by active status',
            },
          },
        },
      },
      {
        name: 'n8n_update_full_workflow',
        description: 'Replace entire workflow in n8n. Use this to update workflow name, nodes, connections, settings, or activate/deactivate.',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
            name: {
              type: 'string',
              description: 'Workflow name',
            },
            nodes: {
              type: 'array',
              description: 'Array of nodes',
            },
            connections: {
              type: 'object',
              description: 'Connections object (default: {})',
            },
            settings: {
              type: 'object',
              description: 'Workflow settings (default: {})',
            },
            active: {
              type: 'boolean',
              description: 'Activate/deactivate workflow (optional)',
            },
          },
          required: ['workflowId', 'name', 'nodes'],
        },
      },
      {
        name: 'n8n_update_partial_workflow',
        description: 'Update specific parts of workflow (uses diff engine).',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
            changes: {
              type: 'object',
              description: 'Changes to apply',
            },
          },
          required: ['workflowId', 'changes'],
        },
      },
      {
        name: 'n8n_delete_workflow',
        description: 'Delete workflow from n8n.',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
          },
          required: ['workflowId'],
        },
      },
      {
        name: 'n8n_validate_workflow',
        description: 'Validate workflow against n8n instance.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Workflow to validate',
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'n8n_get_execution',
        description: 'Get execution details by ID.',
        inputSchema: {
          type: 'object',
          properties: {
            executionId: {
              type: 'string',
              description: 'Execution ID',
            },
          },
          required: ['executionId'],
        },
      },
      {
        name: 'n8n_list_executions',
        description: 'List workflow executions.',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Filter by workflow ID',
            },
            limit: {
              type: 'number',
              description: 'Max results',
              default: 20,
            },
          },
        },
      },
      {
        name: 'n8n_health_check',
        description: 'Check n8n instance health and connectivity.',
        inputSchema: {
          type: 'object',
          properties: {},
        },
      },
      {
        name: 'n8n_autofix_workflow',
        description: 'Automatically fix common workflow validation errors. Analyzes validation results and generates fix operations for expression format errors, typeVersion mismatches, error output configuration, node type corrections, and webhook missing paths.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Complete workflow object to analyze and fix',
            },
            validationResult: {
              type: 'object',
              description: 'Optional validation result from validate_workflow tool',
            },
            applyFixes: {
              type: 'boolean',
              description: 'Whether to apply fixes (true) or just preview them (false)',
              default: false,
            },
            confidenceThreshold: {
              type: 'string',
              description: 'Minimum confidence level for fixes: high, medium, low',
              default: 'medium',
            },
          },
          required: ['workflow'],
        },
      },
      {
        name: 'n8n_delete_execution',
        description: 'Delete execution from n8n.',
        inputSchema: {
          type: 'object',
          properties: {
            executionId: {
              type: 'string',
              description: 'Execution ID to delete',
            },
          },
          required: ['executionId'],
        },
      },
      {
        name: 'n8n_get_workflow_details',
        description: 'Get workflow with execution statistics and additional details.',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
          },
          required: ['workflowId'],
        },
      },
      {
        name: 'n8n_get_workflow_minimal',
        description: 'Get minimal workflow info (id, name, active status) without full data.',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
          },
          required: ['workflowId'],
        },
      },
      {
        name: 'n8n_get_workflow_structure',
        description: 'Get workflow structure only (nodes and connections, no execution data).',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
          },
          required: ['workflowId'],
        },
      },
      {
        name: 'n8n_trigger_webhook_workflow',
        description: 'Trigger a workflow via webhook URL.',
        inputSchema: {
          type: 'object',
          properties: {
            workflowId: {
              type: 'string',
              description: 'Workflow ID',
            },
            data: {
              type: 'object',
              description: 'Data to send to webhook',
            },
          },
          required: ['workflowId'],
        },
      },
      {
        name: 'n8n_autofix_workflow',
        description: 'Automatically fix common workflow validation errors.',
        inputSchema: {
          type: 'object',
          properties: {
            workflow: {
              type: 'object',
              description: 'Workflow to autofix',
            },
          },
          required: ['workflow'],
        },
      },
      // Advanced Features
      {
        name: 'n8n_list_available_tools',
        description: 'List all available MCP tools.',
        inputSchema: {
          type: 'object',
          properties: {},
        },
      },
      {
        name: 'n8n_diagnostic',
        description: 'Comprehensive diagnostic info about MCP server.',
        inputSchema: {
          type: 'object',
          properties: {},
        },
      },
    ];

    return {
      jsonrpc: '2.0',
      id,
      result: {
        tools,
      },
    };
  }

  /**
   * Handle call tool request
   */
  private async handleCallTool(params: any, id?: string | number | null): Promise<MCPResponse> {
    const { name, arguments: args } = params;

    if (!name) {
      return this.errorResponse(id, -32602, 'Missing tool name');
    }

    try {
      let result: any;

      switch (name) {
        // Core Discovery Tools
        case 'tools_documentation':
          result = await this.getToolsDocumentation(args || {});
          break;
        case 'list_nodes':
          result = await this.listNodes(args || {});
          break;
        case 'search_nodes':
          result = await this.searchNodes(args);
          break;
        case 'get_node_info':
          result = await this.getNodeInfo(args);
          break;
        case 'list_ai_tools':
          result = await this.listAITools();
          break;
        case 'get_node_documentation':
          result = await this.getNodeDocumentation(args);
          break;
        case 'get_database_statistics':
          result = await this.getDatabaseStatistics();
          break;
        case 'get_node_essentials':
          result = await this.getNodeEssentials(args);
          break;
        case 'search_node_properties':
          result = await this.searchNodeProperties(args);
          break;
        case 'get_property_dependencies':
          result = await this.getPropertyDependencies(args);
          break;
        case 'normalize_automation_request':
          result = await this.normalizeAutomationRequest(args);
          break;
        case 'list_tasks':
          result = await this.listTasks(args || {});
          break;
        case 'get_node_for_task':
          result = await this.getNodeForTask(args);
          break;
        // Template System Tools
        case 'list_templates':
          result = await this.listTemplates(args || {});
          break;
        case 'list_node_templates':
          result = await this.listNodeTemplates(args);
          break;
        case 'get_template':
          result = await this.getTemplate(args);
          break;
        case 'search_templates':
          result = await this.searchTemplates(args);
          break;
        case 'search_templates_by_metadata':
          result = await this.searchTemplatesByMetadata(args || {});
          break;
        case 'get_templates_for_task':
          result = await this.getTemplatesForTask(args);
          break;
        case 'get_featured_templates':
          result = await this.getFeaturedTemplates(args || {});
          break;
        case 'get_beginner_templates':
          result = await this.getBeginnerTemplates(args || {});
          break;
        case 'get_advanced_templates':
          result = await this.getAdvancedTemplates(args || {});
          break;
        case 'get_ai_templates':
          result = await this.getAITemplates(args || {});
          break;
        case 'get_templates_by_service':
          result = await this.getTemplatesByService(args);
          break;
        case 'list_collections':
          result = await this.listCollections();
          break;
        // Validation Tools
        case 'validate_node_operation':
          result = await this.validateNodeOperation(args);
          break;
        case 'validate_node_minimal':
          result = await this.validateNodeMinimal(args);
          break;
        case 'get_node_as_tool_info':
          result = await this.getNodeAsToolInfo(args);
          break;
        case 'validate_workflow':
          result = await this.validateWorkflow(args);
          break;
        case 'validate_workflow_connections':
          result = await this.validateWorkflowConnections(args);
          break;
        case 'validate_workflow_expressions':
          result = await this.validateWorkflowExpressions(args);
          break;
        case 'analyze_ai_workflow':
          result = await this.analyzeAIWorkflow(args);
          break;
        case 'list_ai_nodes_by_type':
          result = await this.listAINodesByType(args || {});
          break;
        case 'validate_sub_workflow_chain':
          result = await this.validateSubWorkflowChain(args);
          break;
        case 'find_templates_by_nodes':
          result = await this.findTemplatesByNodes(args);
          break;
        case 'get_template_recommendations':
          result = await this.getTemplateRecommendations(args);
          break;
        case 'search_templates_by_prompt':
          result = await this.searchTemplatesByPrompt(args);
          break;
        case 'analyze_workflow_complexity':
          result = await this.analyzeWorkflowComplexity(args);
          break;
        case 'estimate_workflow_performance':
          result = await this.estimateWorkflowPerformance(args);
          break;
        case 'validate_workflow_dependencies':
          result = await this.validateWorkflowDependencies(args);
          break;
        // N8N Workflow Management
        case 'n8n_create_workflow':
          result = await this.n8nCreateWorkflow(args);
          break;
        case 'n8n_get_workflow':
          result = await this.n8nGetWorkflow(args);
          break;
        case 'n8n_list_workflows':
          result = await this.n8nListWorkflows(args || {});
          break;
        case 'n8n_update_full_workflow':
          result = await this.n8nUpdateFullWorkflow(args);
          break;
        case 'n8n_update_partial_workflow':
          result = await this.n8nUpdatePartialWorkflow(args);
          break;
        case 'n8n_delete_workflow':
          result = await this.n8nDeleteWorkflow(args);
          break;
        case 'n8n_validate_workflow':
          result = await this.n8nValidateWorkflow(args);
          break;
        case 'n8n_get_execution':
          result = await this.n8nGetExecution(args);
          break;
        case 'n8n_list_executions':
          result = await this.n8nListExecutions(args || {});
          break;
        case 'n8n_health_check':
          result = await this.n8nHealthCheck();
          break;
        case 'n8n_autofix_workflow':
          result = await this.n8nAutofixWorkflow(args);
          break;
        case 'n8n_delete_execution':
          result = await this.n8nDeleteExecution(args);
          break;
        case 'n8n_get_workflow_details':
          result = await this.n8nGetWorkflowDetails(args);
          break;
        case 'n8n_get_workflow_minimal':
          result = await this.n8nGetWorkflowMinimal(args);
          break;
        case 'n8n_get_workflow_structure':
          result = await this.n8nGetWorkflowStructure(args);
          break;
        case 'n8n_trigger_webhook_workflow':
          result = await this.n8nTriggerWebhookWorkflow(args);
          break;
        // Advanced Features
        case 'n8n_list_available_tools':
          result = await this.n8nListAvailableTools();
          break;
        case 'n8n_diagnostic':
          result = await this.n8nDiagnostic();
          break;
        default:
          return this.errorResponse(id, -32601, `Unknown tool: ${name}`);
      }

      return {
        jsonrpc: '2.0',
        id,
        result: {
          content: [
            {
              type: 'text',
              text: typeof result === 'string' ? result : JSON.stringify(result, null, 2),
            },
          ],
        },
      };
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : 'Tool execution failed';
      return this.errorResponse(id, -32603, errorMessage);
    }
  }

  /**
   * List nodes with optional filters
   */
  private async listNodes(args: {
    package?: string;
    category?: string;
    isAITool?: boolean;
    limit?: number;
    compact?: boolean;
  }): Promise<string> {
    const limit = args.limit || 10;
    const compact = args.compact !== false; // default true
    const nodes = await this.db.listNodes(limit, 0);

    // Apply filters
    let filtered = nodes;

    if (args.package) {
      filtered = filtered.filter((n: any) => n.package_name === args.package);
    }

    if (args.category) {
      filtered = filtered.filter((n: any) => n.category === args.category);
    }

    if (args.isAITool !== undefined) {
      filtered = filtered.filter((n: any) => !!n.is_ai_tool === args.isAITool);
    }

    const result = {
      totalCount: filtered.length,
      nodes: filtered.map((n: any) => {
        if (compact) {
          // Compact mode: only nodeType + displayName
          return {
            nodeType: n.node_type,
            displayName: n.display_name,
          };
        } else {
          // Full mode: all fields
          return {
            nodeType: n.node_type,
            displayName: n.display_name,
            description: n.description,
            category: n.category,
            package: n.package_name,
            isAITool: !!n.is_ai_tool,
            isTrigger: !!n.is_trigger,
            isWebhook: !!n.is_webhook,
          };
        }
      }),
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Search nodes by query
   */
  private async searchNodes(args: { query: string; limit?: number; compact?: boolean }): Promise<string> {
    if (!args.query) {
      throw new Error('Missing required parameter: query');
    }

    const limit = args.limit || 10;
    const compact = args.compact !== false; // default true
    const nodes = await this.db.searchNodes(args.query, limit);

    const result = {
      query: args.query,
      totalCount: nodes.length,
      nodes: nodes.map((n: any) => {
        if (compact) {
          // Compact mode: only nodeType + displayName
          return {
            nodeType: n.node_type,
            displayName: n.display_name,
          };
        } else {
          // Full mode: all fields
          return {
            nodeType: n.node_type,
            displayName: n.display_name,
            description: n.description,
            category: n.category,
            package: n.package_name,
          };
        }
      }),
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get node info by type
   */
  private async getNodeInfo(args: { nodeType: string; format?: string }): Promise<string> {
    if (!args.nodeType) {
      throw new Error('Missing required parameter: nodeType');
    }

    const format = args.format || 'minimal'; // default to minimal
    const nodeType = args.nodeType;

    const node = await this.db.getNodeByType(nodeType);

    if (!node) {
      throw new Error(`Node not found: ${nodeType}`);
    }

    // Parse JSON fields
    const operations = node.operations ? JSON.parse(node.operations) : null;

    // Minimal format: just basics (~500 tokens)
    if (format === 'minimal') {
      return JSON.stringify({
        nodeType: node.node_type,
        displayName: node.display_name,
        description: node.description,
        version: node.version,
        operations: operations ? (Array.isArray(operations) ? operations : Object.keys(operations)) : [],
      }, null, 2);
    }

    // Standard format: essential properties (~2K tokens)
    const properties = node.properties_schema ? JSON.parse(node.properties_schema) : null;
    if (format === 'standard') {
      return JSON.stringify({
        nodeType: node.node_type,
        displayName: node.display_name,
        description: node.description,
        category: node.category,
        version: node.version,
        operations,
        essentialProperties: properties ? Object.keys(properties).slice(0, 10) : [],
      }, null, 2);
    }

    // Full format: complete schema (~34K tokens)
    const credentials = node.credentials_required ? JSON.parse(node.credentials_required) : null;
    return JSON.stringify({
      nodeType: node.node_type,
      displayName: node.display_name,
      description: node.description,
      category: node.category,
      package: node.package_name,
      version: node.version,
      isAITool: !!node.is_ai_tool,
      isTrigger: !!node.is_trigger,
      isWebhook: !!node.is_webhook,
      properties,
      operations,
      credentials,
      documentation: node.documentation,
    }, null, 2);
  }

  /**
   * Get database statistics
   */
  private async getDatabaseStatistics(): Promise<string> {
    const nodeCount = await this.db.getNodeCount();

    // Query for AI tool count
    const aiToolsResult = await this.db.get<{ count: number }>(
      'SELECT COUNT(*) as count FROM nodes WHERE is_ai_tool = 1'
    );

    // Query for trigger count
    const triggersResult = await this.db.get<{ count: number }>(
      'SELECT COUNT(*) as count FROM nodes WHERE is_trigger = 1'
    );

    const result = {
      nodes: {
        total: nodeCount,
        aiCapable: aiToolsResult?.count || 0,
        triggers: triggersResult?.count || 0,
      },
      database: {
        type: 'Cloudflare D1',
        status: 'operational',
      },
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get tools documentation
   */
  private async getToolsDocumentation(args: { topic?: string; depth?: string }): Promise<string> {
    const depth = args.depth || 'essentials';
    const topic = args.topic || 'overview';

    const quickStart = `# n8n MCP Tools Quick Reference

## Core Workflow

1. **Search for nodes**: \`search_nodes({query: "slack"})\`
2. **Get node details**: \`get_node_essentials({nodeType: "nodes-base.slack"})\`
3. **Validate config**: \`validate_node_operation({nodeType: "nodes-base.slack", config: {...}})\`
4. **Create workflow**: Use n8n_create_workflow with validated nodes

## Key Tools

- **list_nodes** - Browse all nodes (524 available)
- **search_nodes** - Search by functionality
- **get_node_essentials** - Fast, focused config info
- **list_ai_tools** - Browse 263 AI-capable nodes
- **validate_workflow** - Check before deployment

## Tips

- Use get_node_essentials (not get_node_info) for faster responses
- Always validate before creating workflows
- Check documentation with get_node_documentation`;

    if (depth === 'essentials' || topic === 'overview') {
      return quickStart;
    }

    return `${quickStart}\n\nFor detailed tool documentation, use the Node.js server or check docs/mcp-tools-documentation.md`;
  }

  /**
   * List AI-capable nodes
   */
  private async listAITools(args?: { limit?: number; compact?: boolean }): Promise<string> {
    const limit = args?.limit || 20;
    const compact = args?.compact !== false; // default true
    const sql = `SELECT * FROM nodes WHERE is_ai_tool = 1 ORDER BY display_name ASC LIMIT ?`;
    const nodes = await this.db.all<any>(sql, [limit]);

    const result = {
      totalCount: nodes.length,
      nodes: nodes.map((n: any) => {
        if (compact) {
          // Compact mode: only nodeType + displayName
          return {
            nodeType: n.node_type,
            displayName: n.display_name,
          };
        } else {
          // Full mode: all fields
          return {
            nodeType: n.node_type,
            displayName: n.display_name,
            description: n.description,
            category: n.category,
            package: n.package_name,
          };
        }
      }),
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get node documentation
   */
  private async getNodeDocumentation(args: { nodeType: string }): Promise<string> {
    if (!args.nodeType) {
      throw new Error('Missing required parameter: nodeType');
    }

    const node = await this.db.getNodeByType(args.nodeType);

    if (!node) {
      throw new Error(`Node not found: ${args.nodeType}`);
    }

    if (!node.documentation) {
      return JSON.stringify({
        nodeType: args.nodeType,
        displayName: node.display_name,
        message: 'No enhanced documentation available for this node. Use get_node_info for schema.',
      }, null, 2);
    }

    const result = {
      nodeType: args.nodeType,
      displayName: node.display_name,
      description: node.description,
      documentation: node.documentation,
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get node essentials (simplified version without PropertyFilter service)
   */
  private async getNodeEssentials(args: { nodeType: string; depth?: string }): Promise<string> {
    if (!args.nodeType) {
      throw new Error('Missing required parameter: nodeType');
    }

    const depth = args.depth || 'standard'; // default to standard
    const node = await this.db.getNodeByType(args.nodeType);

    if (!node) {
      throw new Error(`Node not found: ${args.nodeType}`);
    }

    // Parse JSON fields
    const operations = node.operations ? JSON.parse(node.operations) : null;

    // Minimal depth: just name and operations (~500 tokens)
    if (depth === 'minimal') {
      return JSON.stringify({
        nodeType: node.node_type,
        displayName: node.display_name,
        description: node.description,
        operations: operations ? (Array.isArray(operations) ? operations : Object.keys(operations)) : [],
      }, null, 2);
    }

    // Standard depth: essential properties (~2K tokens)
    const properties = node.properties_schema ? JSON.parse(node.properties_schema) : null;
    const essentialProps = properties?.filter((p: any) =>
      p.required === true ||
      ['resource', 'operation', 'authentication', 'url', 'method'].includes(p.name)
    );

    if (depth === 'standard') {
      return JSON.stringify({
        nodeType: node.node_type,
        displayName: node.display_name,
        description: node.description,
        category: node.category,
        essentialProperties: essentialProps || [],
        operations: operations || [],
        documentation: node.documentation ? 'Available (use get_node_documentation)' : 'Not available',
      }, null, 2);
    }

    // Full depth: all properties (~9K tokens)
    return JSON.stringify({
      nodeType: node.node_type,
      displayName: node.display_name,
      description: node.description,
      category: node.category,
      allProperties: properties || [],
      operations: operations || [],
      documentation: node.documentation,
    }, null, 2);
  }

  /**
   * Search node properties (simplified JSON search)
   */
  private async searchNodeProperties(args: { nodeType: string; query: string; maxResults?: number }): Promise<string> {
    if (!args.nodeType || !args.query) {
      throw new Error('Missing required parameters: nodeType and query');
    }

    const node = await this.db.getNodeByType(args.nodeType);

    if (!node) {
      throw new Error(`Node not found: ${args.nodeType}`);
    }

    const properties = node.properties_schema ? JSON.parse(node.properties_schema) : [];
    const query = args.query.toLowerCase();
    const maxResults = args.maxResults || 20;

    // Simple search in property names and descriptions
    const matches = properties
      .filter((p: any) =>
        p.name?.toLowerCase().includes(query) ||
        p.displayName?.toLowerCase().includes(query) ||
        p.description?.toLowerCase().includes(query)
      )
      .slice(0, maxResults)
      .map((p: any) => ({
        name: p.name,
        displayName: p.displayName,
        type: p.type,
        description: p.description,
        required: p.required || false,
      }));

    const result = {
      nodeType: args.nodeType,
      query: args.query,
      matchCount: matches.length,
      matches,
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get property dependencies (simplified version)
   */
  private async getPropertyDependencies(args: { nodeType: string; config?: any }): Promise<string> {
    if (!args.nodeType) {
      throw new Error('Missing required parameter: nodeType');
    }

    const node = await this.db.getNodeByType(args.nodeType);

    if (!node) {
      throw new Error(`Node not found: ${args.nodeType}`);
    }

    const properties = node.properties_schema ? JSON.parse(node.properties_schema) : [];

    // Find properties with displayOptions (dependencies)
    const dependencies = properties
      .filter((p: any) => p.displayOptions)
      .map((p: any) => ({
        property: p.name,
        displayName: p.displayName,
        dependencies: p.displayOptions,
      }));

    const result = {
      nodeType: args.nodeType,
      displayName: node.display_name,
      dependencyCount: dependencies.length,
      dependencies,
      message: 'Shows properties with conditional visibility based on other property values',
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * List task templates (simplified categories)
   */
  private async listTasks(args: { category?: string }): Promise<string> {
    const tasks = {
      'HTTP/API': ['make_api_request', 'http_post', 'http_get', 'rest_api_call'],
      'Webhooks': ['receive_webhook', 'webhook_trigger', 'catch_webhook'],
      'Database': ['query_database', 'insert_record', 'update_record'],
      'AI': ['openai_chat', 'ai_agent', 'rag_workflow'],
      'Data Processing': ['transform_data', 'filter_data', 'merge_data'],
      'Communication': ['send_slack_message', 'send_email', 'post_to_discord'],
    };

    if (args.category) {
      const categoryTasks = tasks[args.category as keyof typeof tasks];
      if (!categoryTasks) {
        throw new Error(`Unknown category: ${args.category}. Available: ${Object.keys(tasks).join(', ')}`);
      }
      return JSON.stringify({ category: args.category, tasks: categoryTasks }, null, 2);
    }

    return JSON.stringify({ categories: tasks }, null, 2);
  }

  /**
   * Get node for task (simplified pre-configured nodes)
   */
  private async getNodeForTask(args: { task: string }): Promise<string> {
    if (!args.task) {
      throw new Error('Missing required parameter: task. Use list_tasks to see available tasks.');
    }

    // Simplified task templates
    const taskTemplates: Record<string, any> = {
      make_api_request: {
        nodeType: 'nodes-base.httpRequest',
        config: {
          method: 'GET',
          url: '',
          authentication: 'none',
          options: {},
        },
      },
      receive_webhook: {
        nodeType: 'nodes-base.webhook',
        config: {
          httpMethod: 'POST',
          path: '',
          responseMode: 'onReceived',
          options: {},
        },
      },
      send_slack_message: {
        nodeType: 'nodes-base.slack',
        config: {
          resource: 'message',
          operation: 'post',
        },
      },
    };

    const template = taskTemplates[args.task];

    if (!template) {
      throw new Error(`Unknown task: ${args.task}. Use list_tasks to see available tasks.`);
    }

    return JSON.stringify({
      task: args.task,
      nodeType: template.nodeType,
      config: template.config,
      message: 'Pre-configured node template. Adjust parameters as needed.',
    }, null, 2);
  }

  /**
   * List templates with pagination
   */
  private async listTemplates(args: {
    limit?: number;
    offset?: number;
    sortBy?: string;
  }): Promise<string> {
    const limit = Math.min(args.limit || 10, 100);
    const offset = args.offset || 0;
    const sortBy = args.sortBy || 'views';

    const validSortFields = ['views', 'created_at', 'name'];
    const sortField = validSortFields.includes(sortBy) ? sortBy : 'views';

    const sql = `
      SELECT id, workflow_id, name, description, views, node_count, complexity,
             estimated_setup_minutes, categories, created_at
      FROM templates
      ORDER BY ${sortField} DESC
      LIMIT ? OFFSET ?
    `;

    const templates = await this.db.all<any>(sql, [limit, offset]);

    // Get total count
    const countResult = await this.db.get<{ total: number }>(
      'SELECT COUNT(*) as total FROM templates'
    );

    const result = {
      totalCount: countResult?.total || 0,
      returned: templates.length,
      limit,
      offset,
      templates,
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Find templates using specific nodes
   */
  private async listNodeTemplates(args: { nodeTypes: string[]; limit?: number }): Promise<string> {
    if (!args.nodeTypes || args.nodeTypes.length === 0) {
      throw new Error('Missing required parameter: nodeTypes array');
    }

    const limit = Math.min(args.limit || 10, 100);

    // Search in nodes_used JSON array
    const conditions = args.nodeTypes.map(() => 'nodes_used LIKE ?').join(' AND ');
    const sql = `
      SELECT id, workflow_id, name, description, views, node_count, nodes_used
      FROM templates
      WHERE ${conditions}
      ORDER BY views DESC
      LIMIT ?
    `;

    const bindings = [...args.nodeTypes.map((nt) => `%${nt}%`), limit];
    const templates = await this.db.all<any>(sql, bindings);

    const result = {
      searchedNodes: args.nodeTypes,
      matchCount: templates.length,
      templates,
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get template by ID
   */
  private async getTemplate(args: { templateId: number; mode?: string }): Promise<string> {
    if (!args.templateId) {
      throw new Error('Missing required parameter: templateId');
    }

    const mode = args.mode || 'full';
    const sql = 'SELECT * FROM templates WHERE id = ?';
    const template = await this.db.get<any>(sql, [args.templateId]);

    if (!template) {
      throw new Error(`Template not found: ${args.templateId}`);
    }

    let result: any = {
      id: template.id,
      name: template.name,
      description: template.description,
      author: {
        name: template.author_name,
        username: template.author_username,
        verified: !!template.author_verified,
      },
      views: template.views,
      nodeCount: template.node_count,
      complexity: template.complexity,
      categories: template.categories ? JSON.parse(template.categories) : [],
      createdAt: template.created_at,
      url: template.url,
    };

    if (mode === 'nodes_only') {
      result.nodesUsed = template.nodes_used ? JSON.parse(template.nodes_used) : [];
    } else if (mode === 'structure') {
      result.nodesUsed = template.nodes_used ? JSON.parse(template.nodes_used) : [];
      const workflow = template.workflow_json ? JSON.parse(template.workflow_json) : null;
      result.connections = workflow?.connections || {};
    } else {
      // full mode
      result.workflow = template.workflow_json ? JSON.parse(template.workflow_json) : null;
    }

    return JSON.stringify(result, null, 2);
  }

  /**
   * Search templates by keywords
   */
  private async searchTemplates(args: { query: string; limit?: number }): Promise<string> {
    if (!args.query) {
      throw new Error('Missing required parameter: query');
    }

    const limit = Math.min(args.limit || 20, 100);
    const query = `%${args.query}%`;

    const sql = `
      SELECT id, workflow_id, name, description, views, node_count, complexity
      FROM templates
      WHERE name LIKE ? OR description LIKE ?
      ORDER BY views DESC
      LIMIT ?
    `;

    const templates = await this.db.all<any>(sql, [query, query, limit]);

    const result = {
      query: args.query,
      matchCount: templates.length,
      templates,
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Search templates by metadata
   */
  private async searchTemplatesByMetadata(args: {
    category?: string;
    complexity?: string;
    maxSetupMinutes?: number;
    limit?: number;
  }): Promise<string> {
    const limit = Math.min(args.limit || 20, 100);
    const conditions: string[] = [];
    const bindings: any[] = [];

    if (args.category) {
      conditions.push('categories LIKE ?');
      bindings.push(`%${args.category}%`);
    }

    if (args.complexity) {
      conditions.push('complexity = ?');
      bindings.push(args.complexity);
    }

    if (args.maxSetupMinutes) {
      conditions.push('estimated_setup_minutes <= ?');
      bindings.push(args.maxSetupMinutes);
    }

    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';
    const sql = `
      SELECT id, workflow_id, name, description, views, node_count, complexity,
             estimated_setup_minutes, categories, required_services, tags
      FROM templates
      ${whereClause}
      ORDER BY views DESC
      LIMIT ?
    `;

    bindings.push(limit);
    const templates = await this.db.all<any>(sql, bindings);

    const result = {
      filters: args,
      matchCount: templates.length,
      templates: templates.map((t: any) => ({
        ...t,
        categories: t.categories ? JSON.parse(t.categories) : [],
        required_services: t.required_services ? JSON.parse(t.required_services) : [],
        tags: t.tags ? JSON.parse(t.tags) : [],
      })),
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Validate node operation (simplified)
   */
  private async validateNodeOperation(args: {
    nodeType: string;
    config: any;
    profile?: string;
  }): Promise<string> {
    if (!args.nodeType || !args.config) {
      throw new Error('Missing required parameters: nodeType and config');
    }

    const node = await this.db.getNodeByType(args.nodeType);
    if (!node) {
      throw new Error(`Node not found: ${args.nodeType}`);
    }

    const properties = node.properties_schema ? JSON.parse(node.properties_schema) : [];
    const errors: any[] = [];
    const warnings: any[] = [];

    // Check required properties
    properties
      .filter((p: any) => p.required === true)
      .forEach((p: any) => {
        if (!args.config[p.name]) {
          errors.push({
            type: 'missing_required',
            property: p.name,
            message: `Required property '${p.name}' is missing`,
            fix: `Add ${p.name} to configuration`,
          });
        }
      });

    const result = {
      nodeType: args.nodeType,
      displayName: node.display_name,
      valid: errors.length === 0,
      errors,
      warnings,
      suggestions: errors.length > 0 ? ['Check required properties'] : [],
      summary: {
        hasErrors: errors.length > 0,
        errorCount: errors.length,
        warningCount: warnings.length,
        suggestionCount: errors.length > 0 ? 1 : 0,
      },
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Validate node minimal (quick check)
   */
  private async validateNodeMinimal(args: { nodeType: string; config: any }): Promise<string> {
    if (!args.nodeType) {
      throw new Error('Missing required parameter: nodeType');
    }

    const node = await this.db.getNodeByType(args.nodeType);
    if (!node) {
      throw new Error(`Node not found: ${args.nodeType}`);
    }

    const properties = node.properties_schema ? JSON.parse(node.properties_schema) : [];
    const missingRequiredFields = properties
      .filter((p: any) => p.required === true && !args.config[p.name])
      .map((p: any) => p.name);

    const result = {
      nodeType: args.nodeType,
      displayName: node.display_name,
      valid: missingRequiredFields.length === 0,
      missingRequiredFields,
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get node as tool info
   */
  private async getNodeAsToolInfo(args: { nodeType: string }): Promise<string> {
    if (!args.nodeType) {
      throw new Error('Missing required parameter: nodeType');
    }

    const node = await this.db.getNodeByType(args.nodeType);
    if (!node) {
      throw new Error(`Node not found: ${args.nodeType}`);
    }

    const result = {
      nodeType: args.nodeType,
      displayName: node.display_name,
      description: node.description,
      canBeUsedAsTool: true,
      requirements: [
        'Connect to AI Agent Tools input',
        'Configure node parameters',
        node.credentials_required ? 'Set up credentials' : null,
      ].filter(Boolean),
      useCases: ['AI Agent automation', 'Dynamic tool execution', 'Workflow integration'],
      example: {
        connection: 'Connect this node to AI Agent "tools" input',
        configuration: 'Node executes when AI Agent calls the tool',
      },
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Validate workflow (simplified)
   */
  private async validateWorkflow(args: {
    workflow: any;
    options?: any;
  }): Promise<string> {
    if (!args.workflow) {
      throw new Error('Missing required parameter: workflow');
    }

    const nodes = args.workflow.nodes || [];
    const connections = args.workflow.connections || {};

    const errors: any[] = [];
    const warnings: any[] = [];

    // Basic checks
    if (nodes.length === 0) {
      errors.push({ message: 'Workflow has no nodes' });
    }

    // Check for trigger nodes
    const hasTrigger = nodes.some((n: any) => n.type?.includes('trigger'));
    if (!hasTrigger) {
      warnings.push({ message: 'Workflow has no trigger node' });
    }

    const result = {
      valid: errors.length === 0,
      summary: {
        totalNodes: nodes.length,
        enabledNodes: nodes.filter((n: any) => !n.disabled).length,
        triggerNodes: nodes.filter((n: any) => n.type?.includes('trigger')).length,
        errorCount: errors.length,
        warningCount: warnings.length,
      },
      errors,
      warnings,
      suggestions: errors.length === 0 ? ['Workflow structure looks good'] : [],
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Validate workflow connections
   */
  private async validateWorkflowConnections(args: { workflow: any }): Promise<string> {
    if (!args.workflow) {
      throw new Error('Missing required parameter: workflow');
    }

    const nodes = args.workflow.nodes || [];
    const connections = args.workflow.connections || {};

    const errors: any[] = [];
    const warnings: any[] = [];

    // Check for orphaned nodes
    const connectedNodeNames = new Set();
    Object.values(connections).forEach((conn: any) => {
      Object.values(conn).forEach((outputs: any) => {
        outputs.forEach((output: any) => {
          output.forEach((link: any) => {
            connectedNodeNames.add(link.node);
          });
        });
      });
    });

    const orphanedNodes = nodes
      .filter((n: any) => !n.type?.includes('trigger') && !connectedNodeNames.has(n.name))
      .map((n: any) => n.name);

    if (orphanedNodes.length > 0) {
      warnings.push({
        message: `Found ${orphanedNodes.length} disconnected nodes`,
        nodes: orphanedNodes,
      });
    }

    const result = {
      valid: errors.length === 0,
      statistics: {
        totalNodes: nodes.length,
        connectedNodes: connectedNodeNames.size,
        orphanedNodes: orphanedNodes.length,
      },
      errors,
      warnings,
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * Validate workflow expressions
   */
  private async validateWorkflowExpressions(args: { workflow: any }): Promise<string> {
    if (!args.workflow) {
      throw new Error('Missing required parameter: workflow');
    }

    const nodes = args.workflow.nodes || [];
    const errors: any[] = [];
    const warnings: any[] = [];

    // Basic expression syntax check
    nodes.forEach((node: any) => {
      const params = JSON.stringify(node.parameters || {});
      const expressionMatches = params.match(/\{\{.*?\}\}/g) || [];

      expressionMatches.forEach((expr: string) => {
        // Check for common issues
        if (expr.includes('{{{{')) {
          errors.push({
            node: node.name,
            message: `Invalid nested expression: ${expr}`,
          });
        }
      });
    });

    const result = {
      valid: errors.length === 0,
      statistics: {
        totalNodes: nodes.length,
        expressionsValidated: nodes.filter((n: any) => JSON.stringify(n.parameters).includes('{{')).length,
      },
      errors,
      warnings,
      tips: ['Use {{ }} for n8n expressions', 'Reference: $json, $node, $item'],
    };

    return JSON.stringify(result, null, 2);
  }

  /**
   * N8N API helper
   */
  private getN8NConfig(): { url: string; token: string } | null {
    // Check for N8N configuration from headers or environment
    if (this.n8nApiUrl && this.n8nApiKey) {
      return {
        url: this.n8nApiUrl,
        token: this.n8nApiKey,
      };
    }
    return null; // Not configured
  }

  /**
   * Create workflow in n8n
   */
  private async n8nCreateWorkflow(args: any): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      // Return workflow JSON for manual import
      return JSON.stringify({
        workflowForManualImport: {
          name: args.name,
          nodes: args.nodes,
          connections: args.connections || {},
          settings: {
            executionOrder: "v1"
          }
        },
        message: 'N8N API not configured. Import this JSON manually into your n8n instance.',
        instructions: 'Go to your n8n instance -> Workflows -> Import from File/URL -> Paste the workflowForManualImport object. The workflow will be created as inactive with default settings.',
      }, null, 2);
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      // Step 1: Validate and fix node parameters
      const parameterFixer = new NodeParameterFixer();
      const fixReport = parameterFixer.validateAndFixNodes(args.nodes);

      console.log(`[NodeParameterFixer] Fixed ${fixReport.fixedNodes}/${fixReport.totalNodes} nodes`);
      if (fixReport.fixedNodes > 0) {
        console.log(`[NodeParameterFixer] Issues fixed:`, fixReport.details
          .filter(d => d.fixes.length > 0)
          .map(d => `${d.nodeName}: ${d.fixes.join(', ')}`)
        );
      }

      // Step 2: Apply aesthetic layout with sticky notes
      const layoutEngine = new WorkflowLayoutEngine();
      const regularNodes = args.nodes.filter((n: any) =>
        n.type !== 'n8n-nodes-base.stickyNote' &&
        n.type !== 'stickyNote'
      );

      let finalNodes = args.nodes;
      let finalConnections = args.connections || {};

      if (regularNodes.length > 0) {
        const { nodes: layoutedNodes, stickyNotes } = layoutEngine.applyConnectionAwareLayout(
          regularNodes as any,
          args.connections || {}
        );
        finalNodes = [...layoutedNodes, ...stickyNotes];
      }

      const workflowData = {
        name: args.name,
        nodes: finalNodes,
        connections: finalConnections,
        settings: {
          executionOrder: "v1"
        }
      };

      const response = await fetch(`${apiUrl}/workflows`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'X-N8N-API-KEY': config.token,
        },
        body: JSON.stringify(workflowData),
      });

      const result = await response.json() as any;

      if (!response.ok) {
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to create workflow',
          details: result,
        }, null, 2);
      }

      return JSON.stringify({
        success: true,
        workflow: result,
        message: `Workflow "${args.name}" created successfully (inactive, default settings)`,
        workflowId: result.id,
        note: 'Use n8n_update_full_workflow to activate or customize settings',
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
        details: error.toString(),
      }, null, 2);
    }
  }

  /**
   * Get workflow from n8n
   */
  private async n8nGetWorkflow(args: { workflowId: string }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN to use this tool',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      const response = await fetch(`${apiUrl}/workflows/${args.workflowId}`, {
        method: 'GET',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      const result = await response.json() as any;

      if (!response.ok) {
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to get workflow',
          details: result,
        }, null, 2);
      }

      return JSON.stringify(result, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * List workflows from n8n
   */
  private async n8nListWorkflows(args: any): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN to use this tool',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      const response = await fetch(`${apiUrl}/workflows`, {
        method: 'GET',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      const result = await response.json() as any;

      if (!response.ok) {
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to list workflows',
          details: result,
        }, null, 2);
      }

      return JSON.stringify(result, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * Update full workflow
   */
  private async n8nUpdateFullWorkflow(args: any): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN to use this tool',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      const workflowData: any = {
        name: args.name,
        nodes: args.nodes,
        connections: args.connections || {},
      };

      // Only include optional fields if explicitly provided
      if (args.active !== undefined) {
        workflowData.active = args.active;
      }

      // Always include settings with executionOrder (required by n8n API)
      workflowData.settings = args.settings && Object.keys(args.settings).length > 0
        ? { executionOrder: "v1", ...args.settings }
        : { executionOrder: "v1" };

      // Strip read-only fields if user accidentally included them
      delete workflowData.id;
      delete workflowData.createdAt;
      delete workflowData.updatedAt;
      delete workflowData.versionId;

      // Update workflow with PUT (n8n API only supports PUT, not PATCH)
      const response = await fetch(`${apiUrl}/workflows/${args.workflowId}`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          'X-N8N-API-KEY': config.token,
        },
        body: JSON.stringify(workflowData),
      });

      const result = await response.json() as any;

      if (!response.ok) {
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to update workflow',
          details: result,
        }, null, 2);
      }

      return JSON.stringify({
        success: true,
        workflow: result,
        message: `Workflow "${args.name}" updated successfully`,
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * Update partial workflow
   */
  private async n8nUpdatePartialWorkflow(args: any): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN to use this tool',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      // First, get the current workflow
      const getResponse = await fetch(`${apiUrl}/workflows/${args.workflowId}`, {
        method: 'GET',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      if (!getResponse.ok) {
        const error = await getResponse.json() as any;
        return JSON.stringify({
          error: 'Failed to get current workflow',
          status: getResponse.status,
          message: error.message,
        }, null, 2);
      }

      const currentWorkflow = await getResponse.json() as any;

      // Strip read-only fields that n8n API doesn't accept in PUT requests
      delete currentWorkflow.id;
      delete currentWorkflow.createdAt;
      delete currentWorkflow.updatedAt;
      delete currentWorkflow.versionId;

      // Apply changes (diff operations)
      const changes = args.changes || {};

      // Handle node additions
      if (changes.addNodes && Array.isArray(changes.addNodes)) {
        currentWorkflow.nodes = [...(currentWorkflow.nodes || []), ...changes.addNodes];
      }

      // Handle node updates
      if (changes.updateNodes && Array.isArray(changes.updateNodes)) {
        changes.updateNodes.forEach((update: any) => {
          const idx = currentWorkflow.nodes.findIndex((n: any) => n.id === update.id || n.name === update.name);
          if (idx !== -1) {
            currentWorkflow.nodes[idx] = { ...currentWorkflow.nodes[idx], ...update };
          }
        });
      }

      // Handle node deletions
      if (changes.deleteNodes && Array.isArray(changes.deleteNodes)) {
        const deleteIds = new Set(changes.deleteNodes);
        currentWorkflow.nodes = currentWorkflow.nodes.filter((n: any) =>
          !deleteIds.has(n.id) && !deleteIds.has(n.name)
        );
      }

      // Handle connection updates
      if (changes.updateConnections) {
        currentWorkflow.connections = {
          ...(currentWorkflow.connections || {}),
          ...changes.updateConnections,
        };
      }

      // Update workflow with PUT (n8n API only supports PUT, not PATCH)
      const response = await fetch(`${apiUrl}/workflows/${args.workflowId}`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          'X-N8N-API-KEY': config.token,
        },
        body: JSON.stringify(currentWorkflow),
      });

      const result = await response.json() as any;

      if (!response.ok) {
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to update workflow',
          details: result,
        }, null, 2);
      }

      return JSON.stringify({
        success: true,
        workflow: result,
        message: 'Workflow updated successfully with partial changes',
        changesApplied: Object.keys(changes),
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * Delete workflow
   */
  private async n8nDeleteWorkflow(args: { workflowId: string }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN to use this tool',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      const response = await fetch(`${apiUrl}/workflows/${args.workflowId}`, {
        method: 'DELETE',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      if (!response.ok) {
        const result = await response.json() as any;
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to delete workflow',
          details: result,
        }, null, 2);
      }

      return JSON.stringify({
        success: true,
        message: `Workflow ${args.workflowId} deleted successfully`,
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * Validate workflow against n8n
   */
  private async n8nValidateWorkflow(args: { workflow: any }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Use validate_workflow for offline validation',
      });
    }

    // Use local validation since n8n API doesn't have a dedicated validate endpoint
    return await this.validateWorkflow(args);
  }

  /**
   * Get execution details
   */
  private async n8nGetExecution(args: { executionId: string }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN to use this tool',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      const response = await fetch(`${apiUrl}/executions/${args.executionId}`, {
        method: 'GET',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      const result = await response.json() as any;

      if (!response.ok) {
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to get execution',
          details: result,
        }, null, 2);
      }

      return JSON.stringify(result, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * List executions
   */
  private async n8nListExecutions(args: any): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN to use this tool',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      // Build query params
      const params = new URLSearchParams();
      if (args.workflowId) params.append('workflowId', args.workflowId);
      if (args.status) params.append('status', args.status);
      if (args.limit) params.append('limit', args.limit.toString());

      const queryString = params.toString();
      const url = queryString ? `${apiUrl}/executions?${queryString}` : `${apiUrl}/executions`;

      const response = await fetch(url, {
        method: 'GET',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      const result = await response.json() as any;

      if (!response.ok) {
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to list executions',
          details: result,
        }, null, 2);
      }

      return JSON.stringify(result, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * Health check n8n instance
   */
  private async n8nHealthCheck(): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        configured: false,
        message: 'N8N API not configured. Set N8N_API_URL and N8N_API_TOKEN environment variables.',
        status: 'no_config',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      const response = await fetch(`${apiUrl}/workflows`, {
        method: 'GET',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      if (response.ok) {
        return JSON.stringify({
          configured: true,
          status: 'healthy',
          message: 'N8N API is accessible',
          url: config.url,
        }, null, 2);
      } else {
        return JSON.stringify({
          configured: true,
          status: 'error',
          message: 'N8N API returned an error',
          httpStatus: response.status,
          url: config.url,
        }, null, 2);
      }
    } catch (error: any) {
      return JSON.stringify({
        configured: true,
        status: 'unreachable',
        message: 'Failed to connect to N8N API',
        error: error.message,
        url: config.url,
      }, null, 2);
    }
  }

  /**
   * Automatically fix workflow validation errors
   */
  private async n8nAutofixWorkflow(args: any): Promise<string> {
    try {
      const workflow = args.workflow;
      const validationResult = args.validationResult;
      const applyFixes = args.applyFixes !== undefined ? args.applyFixes : false;
      const confidenceThreshold = args.confidenceThreshold || 'medium';

      // Initialize WorkflowAutoFixer
      const autoFixer = new WorkflowAutoFixer();

      // Generate fixes
      const fixResult = autoFixer.generateFixes(
        workflow,
        validationResult,
        [], // formatIssues (empty array)
        {
          applyFixes,
          confidenceThreshold: confidenceThreshold as any,
        }
      );

      return JSON.stringify({
        success: true,
        fixesGenerated: fixResult.fixes.length,
        operations: fixResult.operations,
        fixes: fixResult.fixes,
        summary: fixResult.summary,
        statistics: fixResult.stats,
        applied: applyFixes,
        message: applyFixes
          ? `Applied ${fixResult.fixes.length} fixes to workflow`
          : `Found ${fixResult.fixes.length} potential fixes (preview mode)`,
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        success: false,
        error: error.message,
        message: 'Failed to analyze workflow for fixes',
      }, null, 2);
    }
  }

  /**
   * List available tools
   */
  private async n8nListAvailableTools(): Promise<string> {
    // Return the same list we provide in handleListTools
    const tools = await this.handleListTools();
    const toolList = tools.result?.tools || [];

    return JSON.stringify({
      totalCount: toolList.length,
      categories: {
        discovery: toolList.filter((t: any) => t.name.includes('node') || t.name.includes('search')).length,
        templates: toolList.filter((t: any) => t.name.includes('template')).length,
        validation: toolList.filter((t: any) => t.name.includes('validate')).length,
        n8n: toolList.filter((t: any) => t.name.startsWith('n8n_')).length,
      },
      tools: toolList.map((t: any) => ({
        name: t.name,
        description: t.description,
      })),
    });
  }

  /**
   * Comprehensive diagnostic
   */
  private async n8nDiagnostic(): Promise<string> {
    const stats = JSON.parse(await this.getDatabaseStatistics());
    const tools = await this.handleListTools();
    const toolList = tools.result?.tools || [];

    return JSON.stringify({
      server: {
        name: 'n8n-mcp-worker',
        version: '2.14.12',
        platform: 'Cloudflare Workers',
        database: 'Cloudflare D1',
      },
      statistics: stats,
      tools: {
        total: toolList.length,
        byCategory: {
          discovery: toolList.filter((t: any) => t.name.includes('node') || t.name.includes('search')).length,
          templates: toolList.filter((t: any) => t.name.includes('template')).length,
          validation: toolList.filter((t: any) => t.name.includes('validate')).length,
          n8n: toolList.filter((t: any) => t.name.startsWith('n8n_')).length,
        },
      },
      n8nIntegration: {
        configured: this.getN8NConfig() !== null,
        message: this.getN8NConfig()
          ? 'N8N API configured'
          : 'Set N8N_API_URL and N8N_API_TOKEN to enable',
      },
    });
  }

  /**
   * Normalize automation request (simplified)
   */
  private async normalizeAutomationRequest(args: { request: string }): Promise<string> {
    // Simplified implementation - pattern matching
    const request = args.request.toLowerCase();
    const result: any = {
      confidence: 0.7,
      trigger: null,
      actions: [],
      conditions: [],
    };

    // Detect trigger
    if (request.includes('webhook')) {
      result.trigger = { type: 'webhook', nodeType: 'nodes-base.webhook' };
    } else if (request.includes('schedule') || request.includes('every')) {
      result.trigger = { type: 'schedule', nodeType: 'nodes-base.schedule' };
    }

    // Detect actions
    if (request.includes('slack')) {
      result.actions.push({ type: 'slack', nodeType: 'nodes-base.slack', operation: 'send' });
    }
    if (request.includes('email')) {
      result.actions.push({ type: 'email', nodeType: 'nodes-base.gmail', operation: 'send' });
    }

    return JSON.stringify(result, null, 2);
  }

  /**
   * Get templates for specific task
   */
  private async getTemplatesForTask(args: { task: string; limit?: number; offset?: number }): Promise<string> {
    const limit = args.limit || 10;
    const offset = args.offset || 0;

    // Map task to search keywords
    const taskKeywords: Record<string, string> = {
      ai_automation: 'AI openai langchain agent',
      data_sync: 'sync database spreadsheet',
      webhook_processing: 'webhook http',
      email_automation: 'email gmail',
      slack_integration: 'slack',
      data_transformation: 'transform merge filter',
      file_processing: 'file upload download',
      scheduling: 'schedule cron',
      api_integration: 'api http request',
      database_operations: 'database postgres mysql',
    };

    const keyword = taskKeywords[args.task] || args.task;
    const sql = `
      SELECT id, name, description, views, created_at as created
      FROM templates
      WHERE name LIKE '%${keyword.split(' ')[0]}%' OR description LIKE '%${keyword.split(' ')[0]}%'
      ORDER BY views DESC
      LIMIT ${limit} OFFSET ${offset}
    `;

    const templates = await this.db.all<any>(sql);
    return JSON.stringify({ task: args.task, count: templates.length, templates }, null, 2);
  }

  /**
   * Get featured templates
   */
  private async getFeaturedTemplates(args: { limit?: number; offset?: number }): Promise<string> {
    const limit = Math.min(args.limit || 50, 50);
    const offset = args.offset || 0;

    const sql = `
      SELECT id, name, description, views, created_at as created, workflow_data
      FROM templates
      ORDER BY views DESC
      LIMIT ${limit} OFFSET ${offset}
    `;

    const templates = await this.db.all<any>(sql);
    return JSON.stringify({ collection: 'featured', count: templates.length, templates }, null, 2);
  }

  /**
   * Get beginner templates (simple workflows)
   */
  private async getBeginnerTemplates(args: { limit?: number; offset?: number }): Promise<string> {
    const limit = Math.min(args.limit || 50, 50);
    const offset = args.offset || 0;

    const sql = `
      SELECT id, name, description, views, created_at as created, workflow_data
      FROM templates
      WHERE json_extract(workflow_data, '$.nodes') IS NOT NULL
        AND json_array_length(json_extract(workflow_data, '$.nodes')) BETWEEN 2 AND 5
      ORDER BY views DESC
      LIMIT ${limit} OFFSET ${offset}
    `;

    const templates = await this.db.all<any>(sql);
    return JSON.stringify({ collection: 'beginner', complexity: 'simple', count: templates.length, templates }, null, 2);
  }

  /**
   * Get advanced templates (complex workflows)
   */
  private async getAdvancedTemplates(args: { limit?: number; offset?: number }): Promise<string> {
    const limit = Math.min(args.limit || 50, 50);
    const offset = args.offset || 0;

    const sql = `
      SELECT id, name, description, views, created_at as created, workflow_data
      FROM templates
      WHERE json_extract(workflow_data, '$.nodes') IS NOT NULL
        AND json_array_length(json_extract(workflow_data, '$.nodes')) >= 10
      ORDER BY views DESC
      LIMIT ${limit} OFFSET ${offset}
    `;

    const templates = await this.db.all<any>(sql);
    return JSON.stringify({ collection: 'advanced', complexity: 'complex', count: templates.length, templates }, null, 2);
  }

  /**
   * Get AI templates
   */
  private async getAITemplates(args: { limit?: number; offset?: number }): Promise<string> {
    const limit = Math.min(args.limit || 30, 30);
    const offset = args.offset || 0;

    const sql = `
      SELECT id, name, description, views, created_at as created, workflow_data
      FROM templates
      WHERE name LIKE '%AI%' OR name LIKE '%OpenAI%' OR name LIKE '%LangChain%' OR description LIKE '%AI%'
      ORDER BY views DESC
      LIMIT ${limit} OFFSET ${offset}
    `;

    const templates = await this.db.all<any>(sql);
    return JSON.stringify({ collection: 'ai', count: templates.length, templates }, null, 2);
  }

  /**
   * Get templates by service
   */
  private async getTemplatesByService(args: { service: string; limit?: number; offset?: number }): Promise<string> {
    const limit = args.limit || 20;
    const offset = args.offset || 0;

    const sql = `
      SELECT id, name, description, views, created_at as created, workflow_data
      FROM templates
      WHERE name LIKE '%${args.service}%' OR description LIKE '%${args.service}%'
      ORDER BY views DESC
      LIMIT ${limit} OFFSET ${offset}
    `;

    const templates = await this.db.all<any>(sql);
    return JSON.stringify({ service: args.service, count: templates.length, templates }, null, 2);
  }

  /**
   * List template collections
   */
  private async listCollections(): Promise<string> {
    const collections = [
      { name: 'featured', description: 'Top 50 curated templates', size: 50 },
      { name: 'beginner', description: 'Simple workflows (2-5 nodes)', size: 50 },
      { name: 'advanced', description: 'Complex workflows (10+ nodes)', size: 50 },
      { name: 'ai', description: 'AI automation templates', size: 30 },
      { name: 'slack', description: 'Slack integration templates', size: 20 },
      { name: 'google-sheets', description: 'Google Sheets templates', size: 20 },
      { name: 'airtable', description: 'Airtable templates', size: 20 },
    ];

    return JSON.stringify({ collections, total: collections.length }, null, 2);
  }

  /**
   * Analyze AI workflow (simplified)
   */
  private async analyzeAIWorkflow(args: { workflow: any }): Promise<string> {
    const workflow = args.workflow;
    const nodes = workflow.nodes || [];

    const aiNodes = nodes.filter((n: any) =>
      n.type?.includes('langchain') ||
      n.type?.includes('openAi') ||
      n.type?.includes('agent')
    );

    const patterns = [];
    if (aiNodes.some((n: any) => n.type?.includes('vectorStore'))) {
      patterns.push({ name: 'RAG', description: 'Retrieval Augmented Generation detected' });
    }
    if (aiNodes.some((n: any) => n.type?.includes('agent'))) {
      patterns.push({ name: 'AI Agent', description: 'AI Agent workflow detected' });
    }

    return JSON.stringify({
      hasAINodes: aiNodes.length > 0,
      summary: {
        aiNodeCount: aiNodes.length,
        patternsDetected: patterns.length,
        issuesFound: 0,
        recommendations: patterns.length,
        complexity: aiNodes.length > 5 ? 'advanced' : aiNodes.length > 2 ? 'moderate' : 'simple',
      },
      aiNodes,
      patterns,
      issues: {},
      recommendations: {},
    }, null, 2);
  }

  /**
   * List AI nodes by type
   */
  private async listAINodesByType(args: { filterByType?: string; limit?: number; compact?: boolean }): Promise<string> {
    const limit = args.limit || 500;
    const compact = args.compact !== false; // default true

    let sql = 'SELECT * FROM nodes WHERE is_ai_tool = 1';

    if (args.filterByType) {
      sql += ` AND node_type LIKE '%${args.filterByType}%'`;
    }

    sql += ` ORDER BY display_name ASC LIMIT ${limit}`;

    const nodes = await this.db.all<any>(sql);

    // Group by category
    const categories: Record<string, any[]> = {};
    nodes.forEach((node: any) => {
      const category = node.node_type?.includes('agent') ? 'agents' :
                       node.node_type?.includes('chain') ? 'chains' :
                       node.node_type?.includes('vector') ? 'vector_stores' :
                       node.node_type?.includes('memory') ? 'memory' :
                       'other';
      if (!categories[category]) categories[category] = [];

      if (compact) {
        // Compact mode: only nodeType + displayName
        categories[category].push({
          nodeType: node.node_type,
          displayName: node.display_name,
        });
      } else {
        // Full mode: clean object (not raw DB row)
        categories[category].push({
          nodeType: node.node_type,
          displayName: node.display_name,
          description: node.description,
          category: node.category,
          package: node.package_name,
        });
      }
    });

    return JSON.stringify({
      totalNodes: nodes.length,
      categories: Object.keys(categories).length,
      nodes: categories,
      availableTypes: Object.keys(categories),
    }, null, 2);
  }

  /**
   * Validate sub-workflow chain (simplified)
   */
  private async validateSubWorkflowChain(args: { workflow: any; checkDepth?: boolean; maxDepth?: number }): Promise<string> {
    const workflow = args.workflow;
    const nodes = workflow.nodes || [];

    const executeWorkflowNodes = nodes.filter((n: any) => n.type === 'nodes-base.executeWorkflow');

    // Simple circular reference check
    const workflowId = workflow.id || workflow.name;
    const circularReferences = executeWorkflowNodes.filter((n: any) => {
      const targetId = n.parameters?.workflowId;
      return targetId === workflowId;
    });

    return JSON.stringify({
      success: true,
      workflow: {
        id: workflowId,
        name: workflow.name,
        totalNodes: nodes.length,
        executeWorkflowNodes: executeWorkflowNodes.length,
      },
      validation: {
        valid: circularReferences.length === 0,
        hasCircularReferences: circularReferences.length > 0,
        circularReferenceCount: circularReferences.length,
        errorCount: circularReferences.length,
        warningCount: 0,
      },
      errors: circularReferences.map((n: any) => ({
        node: n.name,
        message: 'Circular reference detected',
        details: 'Workflow calls itself',
      })),
      warnings: [],
      circularReferences,
      dataFlowIssues: [],
      recommendations: circularReferences.length > 0 ? ['Remove circular workflow references'] : [],
    }, null, 2);
  }

  /**
   * N8N delete execution
   */
  private async n8nDeleteExecution(args: { executionId: string }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN environment variables',
        tool: 'n8n_delete_execution',
      });
    }

    try {
      const apiUrl = config.url.endsWith('/api/v1')
        ? config.url
        : `${config.url.replace(/\/$/, '')}/api/v1`;

      const response = await fetch(`${apiUrl}/executions/${args.executionId}`, {
        method: 'DELETE',
        headers: {
          'X-N8N-API-KEY': config.token,
        },
      });

      if (!response.ok) {
        const result = await response.json() as any;
        return JSON.stringify({
          error: 'N8N API Error',
          status: response.status,
          message: result.message || 'Failed to delete execution',
          details: result,
        }, null, 2);
      }

      return JSON.stringify({
        success: true,
        message: `Execution ${args.executionId} deleted successfully`,
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'API Request Failed',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * N8N get workflow details
   */
  private async n8nGetWorkflowDetails(args: { workflowId: string }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN environment variables',
        tool: 'n8n_get_workflow_details',
      });
    }

    try {
      const workflowResponse = await this.n8nGetWorkflow(args);
      const workflow = JSON.parse(workflowResponse);

      if (workflow.error) {
        return workflowResponse;
      }

      // Return detailed view with metadata
      return JSON.stringify({
        id: workflow.id,
        name: workflow.name,
        active: workflow.active,
        createdAt: workflow.createdAt,
        updatedAt: workflow.updatedAt,
        nodeCount: workflow.nodes?.length || 0,
        connectionCount: Object.keys(workflow.connections || {}).length,
        tags: workflow.tags || [],
        settings: workflow.settings || {},
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'Failed to get workflow details',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * N8N get workflow minimal
   */
  private async n8nGetWorkflowMinimal(args: { workflowId: string }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN environment variables',
        tool: 'n8n_get_workflow_minimal',
      });
    }

    try {
      const workflowResponse = await this.n8nGetWorkflow(args);
      const workflow = JSON.parse(workflowResponse);

      if (workflow.error) {
        return workflowResponse;
      }

      // Return minimal view with just id and name
      return JSON.stringify({
        id: workflow.id,
        name: workflow.name,
        active: workflow.active,
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'Failed to get workflow minimal',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * N8N get workflow structure
   */
  private async n8nGetWorkflowStructure(args: { workflowId: string }): Promise<string> {
    const config = this.getN8NConfig();
    if (!config) {
      return JSON.stringify({
        error: 'N8N API not configured',
        message: 'Set N8N_API_URL and N8N_API_TOKEN environment variables',
        tool: 'n8n_get_workflow_structure',
      });
    }

    try {
      const workflowResponse = await this.n8nGetWorkflow(args);
      const workflow = JSON.parse(workflowResponse);

      if (workflow.error) {
        return workflowResponse;
      }

      // Return structure view with nodes and connections
      return JSON.stringify({
        id: workflow.id,
        name: workflow.name,
        nodes: (workflow.nodes || []).map((n: any) => ({
          name: n.name,
          type: n.type,
          position: n.position,
        })),
        connections: workflow.connections || {},
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({
        error: 'Failed to get workflow structure',
        message: error.message,
      }, null, 2);
    }
  }

  /**
   * N8N trigger webhook workflow
   */
  private async n8nTriggerWebhookWorkflow(args: { workflowId: string; data?: any }): Promise<string> {
    return JSON.stringify({
      error: 'Not Supported',
      message: 'Webhook triggering requires the workflow webhook URL, not the workflow ID.',
      instructions: [
        '1. Get the workflow using n8n_get_workflow',
        '2. Find the webhook node in the workflow',
        '3. Use the webhook URL directly (e.g., https://your-n8n.com/webhook/your-webhook-path)',
        '4. Make a POST/GET request to that URL with your data',
      ],
      tool: 'n8n_trigger_webhook_workflow',
    }, null, 2);
  }

  /**
   * N8N autofix workflow
   */
  /**
   * Find templates by node types
   */
  private async findTemplatesByNodes(args: { nodeTypes: string[]; matchAll?: boolean; limit?: number }): Promise<string> {
    const { nodeTypes, matchAll = true, limit = 20 } = args;

    try {
      let sql: string;
      const searchParams: any[] = [];

      if (matchAll) {
        // Require ALL nodes (AND logic)
        const conditions = nodeTypes.map(() => 'nodes LIKE ?').join(' AND ');
        sql = `SELECT id, name, description, nodes, views FROM templates WHERE ${conditions} ORDER BY views DESC LIMIT ?`;
        nodeTypes.forEach(nodeType => searchParams.push(`%${nodeType}%`));
      } else {
        // Require ANY node (OR logic)
        const conditions = nodeTypes.map(() => 'nodes LIKE ?').join(' OR ');
        sql = `SELECT id, name, description, nodes, views FROM templates WHERE ${conditions} ORDER BY views DESC LIMIT ?`;
        nodeTypes.forEach(nodeType => searchParams.push(`%${nodeType}%`));
      }

      searchParams.push(limit);
      const templates = await this.db.all<any>(sql, searchParams);

      return JSON.stringify({
        templates,
        matchType: matchAll ? 'ALL' : 'ANY',
        searchedNodes: nodeTypes,
        totalFound: templates.length
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({ error: 'Failed to search templates', details: error.message });
    }
  }

  /**
   * Get template recommendations based on user preferences
   */
  private async getTemplateRecommendations(args: { description: string; userSkillLevel?: string; preferredNodes?: string[]; limit?: number }): Promise<string> {
    const { description, userSkillLevel = 'intermediate', preferredNodes = [], limit = 10 } = args;

    try {
      // Search templates by description
      const sql = `SELECT * FROM templates WHERE name LIKE ? OR description LIKE ? OR prompt LIKE ? ORDER BY views DESC LIMIT ?`;
      const searchTerm = `%${description}%`;
      const templates = await this.db.all<any>(sql, [searchTerm, searchTerm, searchTerm, limit * 2]);

      // Filter by complexity based on skill level
      const complexityFilter: { [key: string]: string[] } = {
        'beginner': ['simple'],
        'intermediate': ['simple', 'moderate'],
        'advanced': ['simple', 'moderate', 'advanced']
      };

      const allowedComplexity = complexityFilter[userSkillLevel] || ['simple', 'moderate'];
      let filtered = templates.filter((t: any) => allowedComplexity.includes(t.complexity || 'moderate'));

      // Score based on preferred nodes
      if (preferredNodes.length > 0) {
        filtered = filtered.map((t: any) => {
          const nodes = t.nodes || '';
          const matches = preferredNodes.filter(node => nodes.includes(node)).length;
          return { ...t, matchScore: matches, preferredNodeMatches: matches };
        }).sort((a: any, b: any) => (b.matchScore || 0) - (a.matchScore || 0));
      }

      const recommendations = filtered.slice(0, limit);

      return JSON.stringify({
        recommendations,
        userProfile: { skillLevel: userSkillLevel, preferredNodes },
        searchDescription: description,
        totalRecommendations: recommendations.length
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({ error: 'Failed to get recommendations', details: error.message });
    }
  }

  /**
   * Search templates by natural language prompt
   */
  private async searchTemplatesByPrompt(args: { prompt: string; complexity?: string; maxSetupMinutes?: number; requiredNodes?: string[]; limit?: number }): Promise<string> {
    const { prompt, complexity, maxSetupMinutes, requiredNodes = [], limit = 20 } = args;

    try {
      let sql = `SELECT * FROM templates WHERE prompt LIKE ? OR name LIKE ? OR description LIKE ?`;
      const params: any[] = [`%${prompt}%`, `%${prompt}%`, `%${prompt}%`];

      // Filter by complexity
      if (complexity) {
        sql += ' AND complexity = ?';
        params.push(complexity);
      }

      // Filter by setup time
      if (maxSetupMinutes) {
        sql += ' AND estimated_setup_minutes <= ?';
        params.push(maxSetupMinutes);
      }

      // Filter by required nodes
      if (requiredNodes.length > 0) {
        const nodeConditions = requiredNodes.map(() => 'nodes LIKE ?').join(' AND ');
        sql += ` AND (${nodeConditions})`;
        requiredNodes.forEach(node => params.push(`%${node}%`));
      }

      sql += ' ORDER BY views DESC LIMIT ?';
      params.push(limit);

      const templates = await this.db.all<any>(sql, params);

      return JSON.stringify({
        templates,
        searchPrompt: prompt,
        filters: { complexity, maxSetupMinutes, requiredNodes },
        totalFound: templates.length
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({ error: 'Failed to search templates', details: error.message });
    }
  }

  /**
   * Analyze workflow complexity
   */
  private async analyzeWorkflowComplexity(args: { workflow: any }): Promise<string> {
    const { workflow } = args;

    try {
      const nodes = workflow.nodes || [];
      const connections = workflow.connections || {};

      // Calculate basic metrics
      const nodeCount = nodes.length;
      const connectionCount = Object.keys(connections).length;
      const expressionCount = nodes.filter((n: any) =>
        JSON.stringify(n.parameters || {}).includes('{{')
      ).length;

      // Calculate complexity score (0-100)
      let score = 0;
      score += Math.min(nodeCount * 2, 40); // Node count: up to 40 points
      score += Math.min(connectionCount * 1.5, 30); // Connections: up to 30 points
      score += Math.min(expressionCount * 3, 30); // Expressions: up to 30 points

      const complexityLevel = score < 30 ? 'simple' : score < 60 ? 'moderate' : 'complex';

      const recommendations = [];
      if (nodeCount > 30) recommendations.push('Consider splitting into sub-workflows');
      if (expressionCount > 10) recommendations.push('Break down complex expressions into multiple Set nodes');
      if (score > 50) recommendations.push('Add error handling nodes');

      return JSON.stringify({
        metrics: {
          overallScore: Math.round(score),
          nodeCount,
          connectionCount,
          expressionCount,
          complexity: complexityLevel
        },
        recommendations,
        summary: `Workflow complexity: ${complexityLevel} (score: ${Math.round(score)}/100)`
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({ error: 'Failed to analyze complexity', details: error.message });
    }
  }

  /**
   * Estimate workflow performance
   */
  private async estimateWorkflowPerformance(args: { workflow: any }): Promise<string> {
    const { workflow } = args;

    try {
      const nodes = workflow.nodes || [];

      // Estimate execution time based on node types
      let estimatedTime = 0;
      let memoryUsage = 0;
      const bottlenecks = [];

      for (const node of nodes) {
        const nodeType = node.type || '';

        // Time estimates (in milliseconds)
        if (nodeType.includes('httpRequest')) {
          estimatedTime += 200;
        } else if (nodeType.includes('openai') || nodeType.includes('ai')) {
          estimatedTime += 2000;
          bottlenecks.push({ node: node.name, reason: 'AI API call (slow)', estimatedMs: 2000 });
        } else if (nodeType.includes('database') || nodeType.includes('postgres') || nodeType.includes('mysql')) {
          estimatedTime += 100;
        } else {
          estimatedTime += 50;
        }

        // Memory estimates (in MB)
        if (nodeType.includes('code')) memoryUsage += 5;
        else if (nodeType.includes('ai')) memoryUsage += 20;
        else memoryUsage += 1;
      }

      const recommendations = [];
      if (estimatedTime > 5000) recommendations.push({ priority: 'high', suggestion: 'Consider parallelizing independent operations' });
      if (bottlenecks.length > 0) recommendations.push({ priority: 'medium', suggestion: 'Cache AI/API responses where possible' });
      if (memoryUsage > 100) recommendations.push({ priority: 'medium', suggestion: 'Process data in batches to reduce memory' });

      return JSON.stringify({
        executionTime: {
          total: `${estimatedTime}ms`,
          critical: `${estimatedTime}ms`,
          estimated: `${(estimatedTime / 1000).toFixed(1)}s`
        },
        resourceUsage: {
          memory: `${memoryUsage}MB`,
          cpu: 'medium',
          network: bottlenecks.length > 2 ? 'high' : 'low'
        },
        bottlenecks,
        recommendations,
        summary: {
          quickWins: recommendations.filter((r: any) => r.priority === 'high').length,
          performanceLevel: estimatedTime < 2000 ? 'excellent' : estimatedTime < 5000 ? 'good' : 'needs optimization'
        }
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({ error: 'Failed to estimate performance', details: error.message });
    }
  }

  /**
   * Validate workflow dependencies
   */
  private async validateWorkflowDependencies(args: { workflow: any }): Promise<string> {
    const { workflow } = args;

    try {
      const nodes = workflow.nodes || [];
      const issues = [];
      const credentials = [];
      const deprecatedNodes = [];

      for (const node of nodes) {
        const nodeType = node.type || '';

        // Check for credentials
        if (node.credentials && Object.keys(node.credentials).length > 0) {
          credentials.push({
            node: node.name,
            credentialType: Object.keys(node.credentials)[0],
            configured: false // Can't verify without API
          });
          issues.push({
            severity: 'warning',
            node: node.name,
            issue: 'Credential configuration cannot be verified in Worker environment'
          });
        }

        // Check for deprecated nodes
        if (nodeType.includes('v1') || (node.typeVersion && node.typeVersion < 2)) {
          deprecatedNodes.push({
            node: node.name,
            nodeType,
            reason: 'Old type version detected'
          });
          issues.push({
            severity: 'warning',
            node: node.name,
            issue: 'Consider upgrading to latest node version'
          });
        }
      }

      return JSON.stringify({
        valid: issues.filter((i: any) => i.severity === 'error').length === 0,
        issues,
        credentials,
        deprecatedNodes,
        summary: {
          errors: issues.filter((i: any) => i.severity === 'error').length,
          warnings: issues.filter((i: any) => i.severity === 'warning').length,
          credentialChecks: credentials.length,
          deprecationWarnings: deprecatedNodes.length
        },
        recommendations: deprecatedNodes.length > 0
          ? ['Update deprecated nodes to latest versions before deployment']
          : ['All dependency checks passed']
      }, null, 2);
    } catch (error: any) {
      return JSON.stringify({ error: 'Failed to validate dependencies', details: error.message });
    }
  }

  /**
   * Create error response
   */
  private errorResponse(
    id: string | number | null | undefined,
    code: number,
    message: string,
    data?: any
  ): MCPResponse {
    return {
      jsonrpc: '2.0',
      id: id || null,
      error: {
        code,
        message,
        ...(data ? { data } : {}),
      },
    };
  }
}
