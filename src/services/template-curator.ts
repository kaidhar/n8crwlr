/**
 * Template Curator Service
 *
 * Implements curation algorithms to select and organize templates into collections:
 * - Featured/Top 50: Most useful templates
 * - Beginner: Simple, educational templates
 * - Advanced: Complex, production-ready templates
 * - AI Automation: AI/LangChain templates
 * - Service-specific: Slack, Google Sheets, Airtable, etc.
 */

import { DatabaseAdapter } from '../database/database-adapter';
import { StoredTemplate } from '../templates/template-repository';
import { logger } from '../utils/logger';

export interface CurationCriteria {
  minViews?: number;
  maxViews?: number;
  minNodes?: number;
  maxNodes?: number;
  requiredNodes?: string[];
  excludedNodes?: string[];
  complexity?: 'simple' | 'moderate' | 'advanced';
  hasDescription?: boolean;
  sourcePreference?: 'n8n_io' | 'training_dataset';
}

export interface CurationResult {
  collection: string;
  templateIds: number[];
  criteria: CurationCriteria;
  count: number;
}

export class TemplateCurator {
  constructor(private db: DatabaseAdapter) {}

  /**
   * Select top 50 most useful templates based on:
   * - View count (popularity)
   * - Node diversity (variety of use cases)
   * - Complexity balance (mix of simple and complex)
   * - Practical value (commonly used nodes)
   */
  selectTopTemplates(limit: number = 50): number[] {
    logger.info('Selecting top templates...');

    // Get all templates with metadata
    const templates = this.db.prepare(`
      SELECT id, name, views, node_count, nodes_used, complexity, author_verified
      FROM templates
      WHERE node_count >= 2 AND node_count <= 50
      ORDER BY views DESC
      LIMIT 500
    `).all() as Array<{
      id: number;
      name: string;
      views: number;
      node_count: number;
      nodes_used: string;
      complexity: string | null;
      author_verified: number;
    }>;

    // Score each template
    const scored = templates.map(t => {
      let score = 0;
      const nodes = JSON.parse(t.nodes_used) as string[];

      // Views score (normalized to 0-10)
      if (t.views > 0) {
        score += Math.min(t.views / 1000, 10);
      }

      // Verified author bonus
      if (t.author_verified === 1) {
        score += 5;
      }

      // Node diversity (prefer templates with commonly useful nodes)
      const commonNodes = [
        'n8n-nodes-base.httpRequest',
        'n8n-nodes-base.webhook',
        'n8n-nodes-base.code',
        'n8n-nodes-base.set',
        'n8n-nodes-base.if',
        'n8n-nodes-base.merge',
        'n8n-nodes-base.googleSheets',
        'n8n-nodes-base.slack',
        '@n8n/n8n-nodes-langchain.lmChatOpenAi',
        '@n8n/n8n-nodes-langchain.agent'
      ];

      const hasCommonNodes = nodes.filter(n => commonNodes.includes(n)).length;
      score += hasCommonNodes * 2;

      // Complexity balance (prefer moderate complexity)
      if (t.complexity === 'moderate') {
        score += 5;
      } else if (t.complexity === 'simple') {
        score += 3;
      } else if (t.complexity === 'advanced') {
        score += 2;
      }

      // Node count sweet spot (5-15 nodes is ideal)
      if (t.node_count >= 5 && t.node_count <= 15) {
        score += 3;
      } else if (t.node_count >= 3 && t.node_count <= 20) {
        score += 1;
      }

      // Has clear name (bonus for descriptive names)
      if (t.name.length > 20 && t.name.length < 100) {
        score += 1;
      }

      return { id: t.id, score, nodes };
    });

    // Sort by score and ensure diversity
    scored.sort((a, b) => b.score - a.score);

    // Select templates ensuring node diversity
    const selected: number[] = [];
    const seenNodeCombos = new Set<string>();

    for (const item of scored) {
      if (selected.length >= limit) break;

      // Create a signature for this template's nodes
      const nodeSignature = item.nodes.slice(0, 5).sort().join(',');

      // Skip if we've seen too many similar templates
      if (!seenNodeCombos.has(nodeSignature) || selected.length > limit * 0.7) {
        selected.push(item.id);
        seenNodeCombos.add(nodeSignature);
      }
    }

    logger.info(`Selected ${selected.length} top templates`);
    return selected;
  }

  /**
   * Curate beginner-friendly templates:
   * - 1-5 nodes (simple)
   * - Clear, educational value
   * - Common use cases (webhooks, API calls, Slack)
   * - Well-documented
   */
  curateBeginnerTemplates(limit: number = 50): number[] {
    logger.info('Curating beginner templates...');

    const templates = this.db.prepare(`
      SELECT id, name, description, node_count, nodes_used, complexity
      FROM templates
      WHERE node_count >= 2 AND node_count <= 5
        AND length(description) > 50
      ORDER BY views DESC
      LIMIT 200
    `).all() as Array<{
      id: number;
      name: string;
      description: string;
      node_count: number;
      nodes_used: string;
      complexity: string | null;
    }>;

    // Beginner-friendly nodes
    const beginnerNodes = [
      'n8n-nodes-base.httpRequest',
      'n8n-nodes-base.webhook',
      'n8n-nodes-base.slack',
      'n8n-nodes-base.emailSend',
      'n8n-nodes-base.set',
      'n8n-nodes-base.if',
      'n8n-nodes-base.manualTrigger',
      'n8n-nodes-base.scheduleTrigger',
      'n8n-nodes-base.googleSheets'
    ];

    const scored = templates.map(t => {
      let score = 0;
      const nodes = JSON.parse(t.nodes_used) as string[];

      // Prefer simple complexity
      if (t.complexity === 'simple') {
        score += 10;
      } else if (t.complexity === 'moderate') {
        score += 5;
      }

      // Prefer fewer nodes
      score += (6 - t.node_count) * 2;

      // Prefer beginner-friendly nodes
      const hasBeginnerNodes = nodes.filter(n => beginnerNodes.includes(n)).length;
      score += hasBeginnerNodes * 3;

      // Prefer good descriptions
      if (t.description && t.description.length > 100) {
        score += 3;
      }

      // Avoid advanced concepts
      const advancedNodes = [
        '@n8n/n8n-nodes-langchain.agent',
        'n8n-nodes-base.code',
        'n8n-nodes-base.function',
        'n8n-nodes-base.splitInBatches'
      ];
      const hasAdvancedNodes = nodes.some(n => advancedNodes.includes(n));
      if (hasAdvancedNodes) {
        score -= 5;
      }

      return { id: t.id, score };
    });

    scored.sort((a, b) => b.score - a.score);
    const selected = scored.slice(0, limit).map(s => s.id);

    logger.info(`Selected ${selected.length} beginner templates`);
    return selected;
  }

  /**
   * Curate advanced templates:
   * - 10+ nodes (complex)
   * - Advanced patterns (loops, error handling, AI agents)
   * - Production-ready examples
   */
  curateAdvancedTemplates(limit: number = 50): number[] {
    logger.info('Curating advanced templates...');

    const templates = this.db.prepare(`
      SELECT id, name, description, node_count, nodes_used, complexity
      FROM templates
      WHERE node_count >= 10
      ORDER BY views DESC
      LIMIT 200
    `).all() as Array<{
      id: number;
      name: string;
      description: string;
      node_count: number;
      nodes_used: string;
      complexity: string | null;
    }>;

    // Advanced patterns/nodes
    const advancedNodes = [
      '@n8n/n8n-nodes-langchain.agent',
      '@n8n/n8n-nodes-langchain.toolWorkflow',
      'n8n-nodes-base.code',
      'n8n-nodes-base.splitInBatches',
      'n8n-nodes-base.errorTrigger',
      'n8n-nodes-base.function',
      'n8n-nodes-base.loop',
      'n8n-nodes-base.merge',
      'n8n-nodes-base.aggregate',
      'n8n-nodes-base.switch'
    ];

    const scored = templates.map(t => {
      let score = 0;
      const nodes = JSON.parse(t.nodes_used) as string[];

      // Prefer advanced complexity
      if (t.complexity === 'advanced') {
        score += 10;
      } else if (t.complexity === 'moderate') {
        score += 5;
      }

      // Prefer more nodes (complexity)
      score += Math.min(t.node_count / 2, 20);

      // Prefer advanced patterns
      const hasAdvancedNodes = nodes.filter(n => advancedNodes.includes(n)).length;
      score += hasAdvancedNodes * 4;

      // Look for error handling
      const hasErrorHandling = nodes.some(n =>
        n.includes('error') || n.includes('Error')
      );
      if (hasErrorHandling) {
        score += 5;
      }

      // Look for loops/batching
      const hasLoops = nodes.some(n =>
        n.includes('loop') || n.includes('batch') || n.includes('Loop') || n.includes('Batch')
      );
      if (hasLoops) {
        score += 5;
      }

      return { id: t.id, score };
    });

    scored.sort((a, b) => b.score - a.score);
    const selected = scored.slice(0, limit).map(s => s.id);

    logger.info(`Selected ${selected.length} advanced templates`);
    return selected;
  }

  /**
   * Curate AI automation templates:
   * - Uses OpenAI, LangChain, AI agents
   * - AI tool usage patterns
   * - Prompt engineering examples
   */
  curateAITemplates(limit: number = 30): number[] {
    logger.info('Curating AI automation templates...');

    const templates = this.db.prepare(`
      SELECT id, name, description, node_count, nodes_used, ai_nodes
      FROM templates
      WHERE ai_nodes IS NOT NULL
        AND ai_nodes != '[]'
      ORDER BY views DESC
      LIMIT 100
    `).all() as Array<{
      id: number;
      name: string;
      description: string;
      node_count: number;
      nodes_used: string;
      ai_nodes: string | null;
    }>;

    // AI-related nodes
    const aiNodes = [
      '@n8n/n8n-nodes-langchain.lmChatOpenAi',
      '@n8n/n8n-nodes-langchain.agent',
      '@n8n/n8n-nodes-langchain.toolWorkflow',
      '@n8n/n8n-nodes-langchain.memoryBufferWindow',
      '@n8n/n8n-nodes-langchain.vectorStorePinecone',
      'n8n-nodes-base.openAi',
      '@n8n/n8n-nodes-langchain.documentDefaultDataLoader'
    ];

    const scored = templates.map(t => {
      let score = 0;
      const nodes = JSON.parse(t.nodes_used) as string[];
      const aiNodesUsed = t.ai_nodes ? JSON.parse(t.ai_nodes) as string[] : [];

      // Count AI nodes
      const aiNodeCount = nodes.filter(n => aiNodes.some(ai => n.includes(ai))).length;
      score += aiNodeCount * 5;

      // Prefer templates with agent patterns
      const hasAgent = nodes.some(n => n.includes('agent'));
      if (hasAgent) {
        score += 10;
      }

      // Prefer templates with memory
      const hasMemory = nodes.some(n => n.includes('memory'));
      if (hasMemory) {
        score += 5;
      }

      // Prefer templates with tools
      const hasTool = nodes.some(n => n.includes('tool'));
      if (hasTool) {
        score += 5;
      }

      // Prefer templates with good descriptions
      if (t.description && t.description.length > 100) {
        score += 3;
      }

      return { id: t.id, score };
    });

    scored.sort((a, b) => b.score - a.score);
    const selected = scored.slice(0, limit).map(s => s.id);

    logger.info(`Selected ${selected.length} AI automation templates`);
    return selected;
  }

  /**
   * Curate templates by service
   */
  curateByService(service: string, limit: number = 20): number[] {
    logger.info(`Curating templates for service: ${service}...`);

    // Map service to node types
    const serviceNodeMap: Record<string, string[]> = {
      'slack': ['n8n-nodes-base.slack', 'n8n-nodes-base.slackTrigger'],
      'google-sheets': ['n8n-nodes-base.googleSheets', 'n8n-nodes-base.googleDrive'],
      'airtable': ['n8n-nodes-base.airtable'],
      'discord': ['n8n-nodes-base.discord'],
      'notion': ['n8n-nodes-base.notion', 'n8n-nodes-base.notionTrigger'],
      'github': ['n8n-nodes-base.github', 'n8n-nodes-base.githubTrigger'],
      'gmail': ['n8n-nodes-base.gmail', 'n8n-nodes-base.gmailTrigger'],
      'postgresql': ['n8n-nodes-base.postgres'],
      'mysql': ['n8n-nodes-base.mysql']
    };

    const nodeTypes = serviceNodeMap[service] || [];
    if (nodeTypes.length === 0) {
      logger.warn(`Unknown service: ${service}`);
      return [];
    }

    // Build query for templates using this service
    const conditions = nodeTypes.map(() => 'nodes_used LIKE ?').join(' OR ');
    const params = nodeTypes.map(n => `%"${n}"%`);

    const templates = this.db.prepare(`
      SELECT id, name, description, node_count, nodes_used, views
      FROM templates
      WHERE ${conditions}
      ORDER BY views DESC, node_count ASC
      LIMIT ?
    `).all(...params, limit * 3) as Array<{
      id: number;
      name: string;
      description: string;
      node_count: number;
      nodes_used: string;
      views: number;
    }>;

    // Score templates
    const scored = templates.map(t => {
      let score = 0;
      const nodes = JSON.parse(t.nodes_used) as string[];

      // Count service nodes
      const serviceNodeCount = nodes.filter(n =>
        nodeTypes.some(sn => n.includes(sn))
      ).length;
      score += serviceNodeCount * 5;

      // Prefer good descriptions
      if (t.description && t.description.length > 100) {
        score += 3;
      }

      // Prefer moderate complexity
      if (t.node_count >= 3 && t.node_count <= 12) {
        score += 5;
      }

      // Views bonus (if available)
      if (t.views > 0) {
        score += Math.min(t.views / 100, 5);
      }

      return { id: t.id, score };
    });

    scored.sort((a, b) => b.score - a.score);
    const selected = scored.slice(0, limit).map(s => s.id);

    logger.info(`Selected ${selected.length} templates for ${service}`);
    return selected;
  }

  /**
   * Update database with collection tags
   */
  updateCollections(collections: Map<string, number[]>): void {
    logger.info('Updating database with collection tags...');

    // First, clear all existing collections
    this.db.prepare('UPDATE templates SET featured = 0, collection = NULL').run();

    // Track templates in multiple collections
    const templateCollections = new Map<number, string[]>();

    // Process each collection
    for (const [collectionName, templateIds] of collections.entries()) {
      for (const templateId of templateIds) {
        if (!templateCollections.has(templateId)) {
          templateCollections.set(templateId, []);
        }
        templateCollections.get(templateId)!.push(collectionName);
      }
    }

    // Update templates with their collection tags
    const updateStmt = this.db.prepare(`
      UPDATE templates
      SET featured = ?, collection = ?
      WHERE id = ?
    `);

    let updated = 0;
    for (const [templateId, collectionList] of templateCollections.entries()) {
      const isFeatured = collectionList.includes('featured') ? 1 : 0;
      const collectionStr = collectionList.filter(c => c !== 'featured').join(',');

      updateStmt.run(isFeatured, collectionStr || null, templateId);
      updated++;
    }

    logger.info(`Updated ${updated} templates with collection tags`);

    // Log summary
    for (const [collectionName, templateIds] of collections.entries()) {
      logger.info(`  ${collectionName}: ${templateIds.length} templates`);
    }
  }

  /**
   * Get collection statistics
   */
  getCollectionStats(): Record<string, number> {
    const stats: Record<string, number> = {};

    // Featured count
    const featuredResult = this.db.prepare(`
      SELECT COUNT(*) as count FROM templates WHERE featured = 1
    `).get() as { count: number };
    stats.featured = featuredResult.count;

    // Collection counts
    const collectionResults = this.db.prepare(`
      SELECT collection, COUNT(*) as count
      FROM templates
      WHERE collection IS NOT NULL
      GROUP BY collection
    `).all() as Array<{ collection: string; count: number }>;

    for (const result of collectionResults) {
      // Split comma-separated collections
      const collections = result.collection.split(',');
      for (const collection of collections) {
        stats[collection] = (stats[collection] || 0) + result.count;
      }
    }

    return stats;
  }
}
