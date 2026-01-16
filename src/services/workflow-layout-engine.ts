/**
 * Workflow Layout Engine
 *
 * Automatically organizes n8n workflow nodes with professional aesthetics:
 * - Groups nodes by function (triggers, conditions, actions, etc.)
 * - Adds color-coded sticky notes with descriptive headings
 * - Applies proper spacing and grid alignment
 * - Creates visually appealing, easy-to-understand workflows
 */

export interface NodePosition {
  x: number;
  y: number;
}

export interface StickyNoteConfig {
  content: string;
  height: number;
  width: number;
  color: number;
  position: NodePosition;
}

export interface WorkflowNode {
  id: string;
  name: string;
  type: string;
  position: [number, number];
  parameters?: any;
}

export interface NodeGroup {
  name: string;
  description: string;
  color: number;
  nodes: WorkflowNode[];
  stickyNote?: StickyNoteConfig;
}

export enum GroupColor {
  Red = 1,        // Error Handling
  Yellow = 2,     // Configuration & Setup
  Orange = 3,     // Conditions & Logic
  Green = 4,      // Actions & Output
  Blue = 5,       // Triggers & Input
  Purple = 6,     // Data Transform
  Gray = 7        // Notes & Documentation
}

export class WorkflowLayoutEngine {
  // Layout constants - HORIZONTAL layout (groups flow left-to-right)
  private static readonly HORIZONTAL_NODE_SPACING = 280;  // Space between nodes horizontally
  private static readonly VERTICAL_NODE_SPACING = 200;    // Space between nodes vertically (within group)
  private static readonly HORIZONTAL_GROUP_SPACING = 600; // Space between groups horizontally
  private static readonly STICKY_NOTE_PADDING = 120;       // Padding around nodes inside sticky note (increased)
  private static readonly STICKY_NOTE_HEADER_HEIGHT = 150; // Extra height for title and description (increased)
  private static readonly MAX_NODES_PER_COLUMN = 3;       // Max nodes per column (stacked vertically)
  private static readonly GRID_SIZE = 20;
  private static readonly START_X = 240;
  private static readonly START_Y = 350;

  /**
   * Group nodes by their function/type
   */
  groupNodes(nodes: WorkflowNode[]): NodeGroup[] {
    const groups: NodeGroup[] = [];

    // Identify triggers
    const triggerNodes = nodes.filter(n => this.isTriggerNode(n.type));
    if (triggerNodes.length > 0) {
      groups.push({
        name: 'Data Input',
        description: this.generateTriggerDescription(triggerNodes),
        color: GroupColor.Blue,
        nodes: triggerNodes
      });
    }

    // Identify conditions/logic
    const conditionNodes = nodes.filter(n => this.isConditionNode(n.type));
    if (conditionNodes.length > 0) {
      groups.push({
        name: 'Conditional Logic',
        description: this.generateConditionDescription(conditionNodes),
        color: GroupColor.Orange,
        nodes: conditionNodes
      });
    }

    // Identify data transforms
    const transformNodes = nodes.filter(n => this.isTransformNode(n.type));
    if (transformNodes.length > 0) {
      groups.push({
        name: 'Data Transformation',
        description: this.generateTransformDescription(transformNodes),
        color: GroupColor.Purple,
        nodes: transformNodes
      });
    }

    // Identify actions (HTTP, Database, API calls)
    const actionNodes = nodes.filter(n => this.isActionNode(n.type));
    if (actionNodes.length > 0) {
      groups.push({
        name: 'External API Calls',
        description: this.generateActionDescription(actionNodes),
        color: GroupColor.Green,
        nodes: actionNodes
      });
    }

    // Identify notifications
    const notificationNodes = nodes.filter(n => this.isNotificationNode(n.type));
    if (notificationNodes.length > 0) {
      groups.push({
        name: 'Notifications',
        description: this.generateNotificationDescription(notificationNodes),
        color: GroupColor.Green,
        nodes: notificationNodes
      });
    }

    // Identify error handling
    const errorNodes = nodes.filter(n => this.isErrorHandlingNode(n.type));
    if (errorNodes.length > 0) {
      groups.push({
        name: 'Error Handling',
        description: this.generateErrorDescription(errorNodes),
        color: GroupColor.Red,
        nodes: errorNodes
      });
    }

    // Any ungrouped nodes go to "Processing" group
    const groupedNodeIds = new Set(
      groups.flatMap(g => g.nodes.map(n => n.id))
    );
    const ungroupedNodes = nodes.filter(n => !groupedNodeIds.has(n.id));
    if (ungroupedNodes.length > 0) {
      groups.push({
        name: 'Processing',
        description: 'Additional workflow processing steps.',
        color: GroupColor.Purple,
        nodes: ungroupedNodes
      });
    }

    return groups;
  }

  /**
   * Apply connection-aware layout
   * Orders nodes based on their dependencies and minimizes connection crossings
   */
  /**
   * Apply mindmap-style left-to-right layout with vertical branching
   * - Trigger nodes on the left
   * - Flow left to right based on connection levels
   * - Branches stack vertically
   */
  applyConnectionAwareLayout(
    nodes: WorkflowNode[],
    connections: Record<string, any>
  ): {
    nodes: WorkflowNode[];
    stickyNotes: any[];
  } {
    if (nodes.length === 0) {
      return { nodes: [], stickyNotes: [] };
    }

    // Build node map and connection graph
    const nodeMap = new Map(nodes.map(n => [n.id, n]));
    const graph = this.buildDependencyGraph(nodes, connections);

    // Calculate levels for each node (distance from triggers)
    const nodeLevels = this.calculateNodeLevels(nodes, connections, nodeMap);

    // Position nodes based on levels and branches
    const positionedNodes = this.positionNodesInLevels(nodes, nodeLevels, connections, nodeMap);

    // Create sticky notes grouped by level (horizontal flow)
    const stickyNotes = this.createStickyNotesForLevels(positionedNodes, nodeLevels);

    return { nodes: positionedNodes, stickyNotes };
  }

  /**
   * Calculate the level (distance from trigger) for each node using BFS
   * Note: Connections use node NAMES as keys, not IDs
   */
  private calculateNodeLevels(
    nodes: WorkflowNode[],
    connections: Record<string, any>,
    nodeMap: Map<string, WorkflowNode>
  ): Map<string, number> {
    const levels = new Map<string, number>();
    const queue: { nodeName: string; level: number }[] = [];

    // Build name-to-node map for lookups
    const nameToNode = new Map(nodes.map(n => [n.name, n]));

    // Find all trigger nodes (nodes with no incoming connections)
    const incomingConnections = new Map<string, Set<string>>();
    nodes.forEach(n => incomingConnections.set(n.name, new Set()));

    // Build reverse connection map (connections use NAMES as keys)
    Object.entries(connections).forEach(([sourceName, outputs]) => {
      if (!outputs || typeof outputs !== 'object') return;

      // n8n connections structure: { main: [[{ node: 'name' }]], ... }
      Object.values(outputs).forEach((outputArray: any) => {
        if (!Array.isArray(outputArray)) return;

        // Each output can have multiple branches (array of arrays)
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

    // Start BFS from trigger nodes (or nodes with no incoming connections)
    nodes.forEach(node => {
      const incoming = incomingConnections.get(node.name) || new Set();
      if (incoming.size === 0 || this.isTriggerNode(node.type)) {
        queue.push({ nodeName: node.name, level: 0 });
        levels.set(node.name, 0);
      }
    });

    // If no trigger nodes found, start from first node
    if (queue.length === 0 && nodes.length > 0) {
      queue.push({ nodeName: nodes[0].name, level: 0 });
      levels.set(nodes[0].name, 0);
    }

    // BFS traversal (using node NAMES)
    const visited = new Set<string>();
    while (queue.length > 0) {
      const { nodeName, level } = queue.shift()!;

      if (visited.has(nodeName)) continue;
      visited.add(nodeName);

      // Get all outgoing connections (connections use NAMES as keys)
      const nodeConnections = connections[nodeName];
      if (nodeConnections && typeof nodeConnections === 'object') {
        // n8n connections structure: { main: [[{ node: 'name' }]], ... }
        Object.values(nodeConnections).forEach((outputArray: any) => {
          if (!Array.isArray(outputArray)) return;

          // Each output can have multiple branches (array of arrays)
          outputArray.forEach((connections: any) => {
            if (!Array.isArray(connections)) return;

            connections.forEach((conn: any) => {
              if (conn?.node) {
                const targetName = conn.node;
                const existingLevel = levels.get(targetName);
                const newLevel = level + 1;

                // Update level if this path is longer (further from trigger)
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

    // Assign level 0 to any unvisited nodes
    nodes.forEach(node => {
      if (!levels.has(node.name)) {
        levels.set(node.name, 0);
      }
    });

    return levels;
  }

  /**
   * Position nodes in columns based on their level, with branches stacked vertically
   * Note: nodeLevels map uses node NAMES as keys
   */
  private positionNodesInLevels(
    nodes: WorkflowNode[],
    nodeLevels: Map<string, number>,
    connections: Record<string, any>,
    nodeMap: Map<string, WorkflowNode>
  ): WorkflowNode[] {
    // Group nodes by level (using node NAMES for lookup)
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

    // Position nodes level by level
    const positionedNodes: WorkflowNode[] = [];
    let levelYOffsets = new Map<number, number>(); // Track Y offset for each level

    for (let level = 0; level <= maxLevel; level++) {
      const nodesInLevel = levelGroups.get(level) || [];
      if (nodesInLevel.length === 0) continue;

      // Calculate X position for this level (left-to-right flow)
      const x = WorkflowLayoutEngine.START_X + (level * WorkflowLayoutEngine.HORIZONTAL_GROUP_SPACING);

      // Get current Y offset for this level
      let currentY = levelYOffsets.get(level) || WorkflowLayoutEngine.START_Y;

      // Position each node in this level
      nodesInLevel.forEach(node => {
        // Snap to grid
        const snappedX = Math.round(x / WorkflowLayoutEngine.GRID_SIZE) * WorkflowLayoutEngine.GRID_SIZE;
        const snappedY = Math.round(currentY / WorkflowLayoutEngine.GRID_SIZE) * WorkflowLayoutEngine.GRID_SIZE;

        positionedNodes.push({
          ...node,
          position: [snappedX, snappedY] as [number, number]
        });

        // Move Y down for next node in this level
        currentY += WorkflowLayoutEngine.VERTICAL_NODE_SPACING;
      });

      // Update Y offset for this level
      levelYOffsets.set(level, currentY);
    }

    return positionedNodes;
  }

  /**
   * Create sticky notes grouped by connection level (horizontal flow)
   * Each level gets ONE compact horizontal sticky note
   */
  private createStickyNotesForLevels(
    nodes: WorkflowNode[],
    nodeLevels: Map<string, number>
  ): any[] {
    // Group nodes by level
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
    const padding = 80; // Tighter padding for horizontal flow
    const headerHeight = 150;

    // Create one sticky note per level
    for (let level = 0; level <= maxLevel; level++) {
      const levelNodes = levelGroups.get(level);
      if (!levelNodes || levelNodes.length === 0) continue;

      // Find bounding box for nodes in this level
      let minX = Infinity, minY = Infinity;
      let maxX = -Infinity, maxY = -Infinity;

      levelNodes.forEach(node => {
        const [x, y] = node.position;
        minX = Math.min(minX, x);
        minY = Math.min(minY, y);
        maxX = Math.max(maxX, x + 200); // Node width ~200
        maxY = Math.max(maxY, y + 100); // Node height ~100
      });

      // Calculate sticky note dimensions (compact horizontal box)
      const stickyX = minX - padding;
      const stickyY = minY - padding - headerHeight;
      const stickyWidth = Math.max(maxX - minX + (padding * 2), 400);
      const stickyHeight = Math.max(maxY - minY + (padding * 2) + headerHeight, 400);

      // Generate level name and summary
      const { title, summary, color } = this.generateLevelSummary(levelNodes, level);

      const stickyNote = this.createStickyNote({
        content: this.formatStickyContent(title, summary),
        height: stickyHeight,
        width: stickyWidth,
        color: color,
        position: {
          x: stickyX,
          y: stickyY
        }
      });

      stickyNotes.push(stickyNote);
    }

    return stickyNotes;
  }

  /**
   * Generate cohesive summary for a level based on the nodes it contains
   */
  private generateLevelSummary(
    levelNodes: WorkflowNode[],
    level: number
  ): { title: string; summary: string; color: number } {
    // Count node types
    const triggerCount = levelNodes.filter(n => this.isTriggerNode(n.type)).length;
    const conditionCount = levelNodes.filter(n => this.isConditionNode(n.type)).length;
    const transformCount = levelNodes.filter(n => this.isTransformNode(n.type)).length;
    const actionCount = levelNodes.filter(n => this.isActionNode(n.type)).length;
    const notificationCount = levelNodes.filter(n => this.isNotificationNode(n.type)).length;

    // Level 0 (Start)
    if (level === 0) {
      if (triggerCount > 0) {
        return {
          title: '🎯 Workflow Entry',
          summary: 'Receives incoming requests and initiates the workflow execution.',
          color: GroupColor.Blue
        };
      }
      return {
        title: '🎯 Workflow Start',
        summary: 'Begins workflow processing and prepares initial data.',
        color: GroupColor.Blue
      };
    }

    // Determine dominant function
    const totalNodes = levelNodes.length;

    // Mostly conditions/logic
    if (conditionCount > totalNodes / 2) {
      return {
        title: `🔀 Decision Layer ${level}`,
        summary: 'Evaluates conditions and routes data flow based on business logic and criteria.',
        color: GroupColor.Orange
      };
    }

    // Mostly actions (API calls, database)
    if (actionCount > totalNodes / 2) {
      return {
        title: `📤 External Operations ${level}`,
        summary: 'Executes API calls, database queries, and external service integrations.',
        color: GroupColor.Green
      };
    }

    // Mostly transforms
    if (transformCount > totalNodes / 2) {
      return {
        title: `🔄 Data Transformation ${level}`,
        summary: 'Processes and transforms data, maps fields, and formats output.',
        color: GroupColor.Purple
      };
    }

    // Mostly notifications
    if (notificationCount > totalNodes / 2) {
      return {
        title: `🔔 Notifications ${level}`,
        summary: 'Sends alerts and notifications to configured channels with workflow results.',
        color: GroupColor.Green
      };
    }

    // Mixed operations
    if (actionCount > 0 && transformCount > 0) {
      return {
        title: `⚙️ Processing Layer ${level}`,
        summary: 'Combines data transformation with external API calls and business operations.',
        color: GroupColor.Purple
      };
    }

    if (conditionCount > 0 && actionCount > 0) {
      return {
        title: `⚙️ Processing Layer ${level}`,
        summary: 'Routes data through conditional logic and executes appropriate actions.',
        color: GroupColor.Purple
      };
    }

    // Default
    return {
      title: `⚙️ Processing Layer ${level}`,
      summary: 'Processes workflow data and executes configured operations.',
      color: GroupColor.Purple
    };
  }

  /**
   * Apply horizontal layout to groups and generate positions
   * Groups flow left-to-right, nodes stack vertically within each group
   */
  applyLayout(groups: NodeGroup[]): {
    nodes: WorkflowNode[];
    stickyNotes: any[];
  } {
    const layoutNodes: WorkflowNode[] = [];
    const stickyNotes: any[] = [];
    let currentX = WorkflowLayoutEngine.START_X;

    for (const group of groups) {
      // Position nodes in vertical stack within group
      const positionedNodes = this.positionNodesInColumn(
        group.nodes,
        currentX,
        WorkflowLayoutEngine.START_Y
      );
      layoutNodes.push(...positionedNodes);

      // Calculate sticky note dimensions to contain all nodes
      const columnCount = Math.ceil(group.nodes.length / WorkflowLayoutEngine.MAX_NODES_PER_COLUMN);
      const rowCount = Math.min(group.nodes.length, WorkflowLayoutEngine.MAX_NODES_PER_COLUMN);

      // Calculate width: cover all columns with padding
      const groupWidth = columnCount * WorkflowLayoutEngine.HORIZONTAL_NODE_SPACING;
      const calculatedWidth = groupWidth + (WorkflowLayoutEngine.STICKY_NOTE_PADDING * 2);
      const stickyWidth = Math.max(calculatedWidth, 600); // Minimum 600px width

      // Calculate height: cover all rows with padding + header space
      const groupHeight = rowCount * WorkflowLayoutEngine.VERTICAL_NODE_SPACING;
      const calculatedHeight = groupHeight + (WorkflowLayoutEngine.STICKY_NOTE_PADDING * 2)
        + WorkflowLayoutEngine.STICKY_NOTE_HEADER_HEIGHT;
      const stickyHeight = Math.max(calculatedHeight, 700); // Minimum 700px height

      // Position sticky note to contain nodes (with padding)
      const stickyX = currentX - WorkflowLayoutEngine.STICKY_NOTE_PADDING;
      const stickyY = WorkflowLayoutEngine.START_Y - WorkflowLayoutEngine.STICKY_NOTE_PADDING
        - WorkflowLayoutEngine.STICKY_NOTE_HEADER_HEIGHT;

      // Create sticky note as container
      const stickyNote = this.createStickyNote({
        content: this.formatStickyContent(group.name, group.description),
        height: stickyHeight,
        width: stickyWidth,
        color: group.color,
        position: {
          x: stickyX,
          y: stickyY
        }
      });
      stickyNotes.push(stickyNote);

      // Calculate next group X position (move right for next group)
      currentX += groupWidth + WorkflowLayoutEngine.HORIZONTAL_GROUP_SPACING;
    }

    return { nodes: layoutNodes, stickyNotes };
  }

  /**
   * Position nodes in a vertical column layout (horizontal workflow)
   * Nodes stack vertically, with multiple columns if needed
   */
  private positionNodesInColumn(
    nodes: WorkflowNode[],
    startX: number,
    startY: number
  ): WorkflowNode[] {
    return nodes.map((node, index) => {
      const col = Math.floor(index / WorkflowLayoutEngine.MAX_NODES_PER_COLUMN);
      const row = index % WorkflowLayoutEngine.MAX_NODES_PER_COLUMN;

      const x = startX + (col * WorkflowLayoutEngine.HORIZONTAL_NODE_SPACING);
      const y = startY + (row * WorkflowLayoutEngine.VERTICAL_NODE_SPACING);

      // Snap to grid
      const snappedX = Math.round(x / WorkflowLayoutEngine.GRID_SIZE) * WorkflowLayoutEngine.GRID_SIZE;
      const snappedY = Math.round(y / WorkflowLayoutEngine.GRID_SIZE) * WorkflowLayoutEngine.GRID_SIZE;

      return {
        ...node,
        position: [snappedX, snappedY] as [number, number]
      };
    });
  }

  /**
   * Create sticky note node
   */
  private createStickyNote(config: StickyNoteConfig): any {
    return {
      id: `sticky-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`,
      name: 'Sticky Note',
      type: 'n8n-nodes-base.stickyNote',
      typeVersion: 1,
      position: [config.position.x, config.position.y],
      parameters: {
        content: config.content,
        height: config.height,
        width: config.width,
        color: config.color
      }
    };
  }

  /**
   * Format sticky note content with icon and description
   */
  private formatStickyContent(heading: string, description: string): string {
    const icon = this.getGroupIcon(heading);
    return `## ${icon} ${heading}\n${description}`;
  }

  /**
   * Get emoji icon for group type
   */
  private getGroupIcon(groupName: string): string {
    const icons: Record<string, string> = {
      'Data Input': '📥',
      'Conditional Logic': '✅',
      'Data Transformation': '🔄',
      'External API Calls': '📤',
      'Notifications': '🔔',
      'Error Handling': '❌',
      'Processing': '⚙️',
      'Configuration': '🛠️'
    };
    return icons[groupName] || '📌';
  }

  // Node type detection methods
  private isTriggerNode(type: string): boolean {
    const triggerPatterns = [
      'trigger', 'webhook', 'schedule', 'manual', 'chat',
      'form', 'cron', 'interval', 'mqtt', 'kafka'
    ];
    const lowerType = type.toLowerCase();
    return triggerPatterns.some(pattern => lowerType.includes(pattern));
  }

  private isConditionNode(type: string): boolean {
    const conditionTypes = ['if', 'switch', 'filter', 'merge', 'compare'];
    const lowerType = type.toLowerCase();
    return conditionTypes.some(t => lowerType.includes(t));
  }

  private isTransformNode(type: string): boolean {
    const transformTypes = [
      'set', 'code', 'function', 'aggregate', 'sort', 'limit',
      'removeDuplicates', 'split', 'merge', 'itemLists'
    ];
    const lowerType = type.toLowerCase();
    return transformTypes.some(t => lowerType.includes(t));
  }

  private isActionNode(type: string): boolean {
    const actionTypes = [
      'httprequest', 'http', 'postgres', 'mysql', 'mongodb',
      'redis', 'googlesheets', 'airtable', 'notion'
    ];
    const lowerType = type.toLowerCase();
    return actionTypes.some(t => lowerType.includes(t));
  }

  private isNotificationNode(type: string): boolean {
    const notificationTypes = [
      'slack', 'discord', 'telegram', 'email', 'send',
      'twilio', 'pushover', 'mattermost'
    ];
    const lowerType = type.toLowerCase();
    return notificationTypes.some(t => lowerType.includes(t));
  }

  private isErrorHandlingNode(type: string): boolean {
    const errorTypes = ['error', 'stopanderror', 'retry'];
    const lowerType = type.toLowerCase();
    return errorTypes.some(t => lowerType.includes(t));
  }

  // Description generators
  private generateTriggerDescription(nodes: WorkflowNode[]): string {
    if (nodes.some(n => n.type.includes('webhook'))) {
      return 'Receives data from external webhook calls.\nValidates incoming payload structure.';
    }
    if (nodes.some(n => n.type.includes('schedule'))) {
      return 'Runs workflow on a scheduled basis.\nConfigured with cron expression.';
    }
    return 'Initiates workflow execution.\nReceives input data from trigger source.';
  }

  private generateConditionDescription(nodes: WorkflowNode[]): string {
    return 'Evaluates conditions and routes data flow.\nDetermines which path to take based on criteria.';
  }

  private generateTransformDescription(nodes: WorkflowNode[]): string {
    return 'Processes and transforms data.\nMaps fields, filters values, and formats output.';
  }

  private generateActionDescription(nodes: WorkflowNode[]): string {
    return 'Executes external API calls and database operations.\nHandles retries and error responses.';
  }

  private generateNotificationDescription(nodes: WorkflowNode[]): string {
    return 'Sends notifications to configured channels.\nIncludes workflow status and relevant data.';
  }

  private generateErrorDescription(nodes: WorkflowNode[]): string {
    return 'Handles workflow errors and failures.\nLogs errors and sends alerts to monitoring.';
  }

  // Connection-aware layout methods

  /**
   * Build dependency graph from connections
   * Note: Connections use node NAMES as keys, not IDs
   */
  private buildDependencyGraph(
    nodes: WorkflowNode[],
    connections: Record<string, any>
  ): Map<string, Set<string>> {
    const graph = new Map<string, Set<string>>();

    // Initialize all nodes (using node NAMES as keys)
    nodes.forEach(node => graph.set(node.name, new Set()));

    // Add edges based on connections (connections use NAMES as keys)
    Object.entries(connections).forEach(([sourceName, outputs]) => {
      if (!outputs || typeof outputs !== 'object') return;

      Object.values(outputs).forEach((outputArray: any) => {
        if (!Array.isArray(outputArray)) return;

        outputArray.forEach((connections: any) => {
          if (!Array.isArray(connections)) return;

          connections.forEach((conn: any) => {
            if (conn?.node) {
              const deps = graph.get(sourceName) || new Set();
              deps.add(conn.node);
              graph.set(sourceName, deps);
            }
          });
        });
      });
    });

    return graph;
  }

  /**
   * Topological sort to get execution order
   * Note: Graph uses node NAMES as keys
   */
  private topologicalSort(
    graph: Map<string, Set<string>>,
    nodes: WorkflowNode[]
  ): WorkflowNode[] {
    const nodeMap = new Map(nodes.map(n => [n.name, n]));
    const sorted: WorkflowNode[] = [];
    const visited = new Set<string>();
    const temp = new Set<string>();

    const visit = (nodeName: string) => {
      if (visited.has(nodeName)) return;
      if (temp.has(nodeName)) {
        // Cycle detected, skip
        return;
      }

      temp.add(nodeName);
      const deps = graph.get(nodeName) || new Set();
      deps.forEach(depName => visit(depName));
      temp.delete(nodeName);
      visited.add(nodeName);

      const node = nodeMap.get(nodeName);
      if (node) sorted.unshift(node);
    };

    // Start with trigger nodes first
    const triggerNodes = nodes.filter(n => this.isTriggerNode(n.type));
    triggerNodes.forEach(n => visit(n.name));

    // Then visit remaining nodes
    nodes.forEach(n => visit(n.name));

    return sorted.length > 0 ? sorted : nodes;
  }

  /**
   * Create optimized groups that keep connected nodes together
   */
  private createOptimizedGroups(
    sortedNodes: WorkflowNode[],
    connections: Record<string, any>
  ): NodeGroup[] {
    const groups: NodeGroup[] = [];
    const processed = new Set<string>();
    let currentGroup: WorkflowNode[] = [];
    let currentType: string | null = null;

    for (const node of sortedNodes) {
      if (processed.has(node.id)) continue;

      const nodeCategory = this.getNodeCategory(node.type);

      // Start new group if category changes
      if (currentType !== nodeCategory && currentGroup.length > 0) {
        groups.push(this.createGroupForNodes(currentGroup, currentType!));
        currentGroup = [];
      }

      currentGroup.push(node);
      currentType = nodeCategory;
      processed.add(node.id);
    }

    // Add final group
    if (currentGroup.length > 0 && currentType) {
      groups.push(this.createGroupForNodes(currentGroup, currentType));
    }

    return groups;
  }

  /**
   * Get node category for grouping
   */
  private getNodeCategory(type: string): string {
    if (this.isTriggerNode(type)) return 'trigger';
    if (this.isConditionNode(type)) return 'condition';
    if (this.isTransformNode(type)) return 'transform';
    if (this.isNotificationNode(type)) return 'notification';
    if (this.isErrorHandlingNode(type)) return 'error';
    if (this.isActionNode(type)) return 'action';
    return 'processing';
  }

  /**
   * Create group for nodes of same category
   */
  private createGroupForNodes(nodes: WorkflowNode[], category: string): NodeGroup {
    switch (category) {
      case 'trigger':
        return {
          name: 'Data Input',
          description: this.generateTriggerDescription(nodes),
          color: GroupColor.Blue,
          nodes
        };
      case 'condition':
        return {
          name: 'Conditional Logic',
          description: this.generateConditionDescription(nodes),
          color: GroupColor.Orange,
          nodes
        };
      case 'transform':
        return {
          name: 'Data Transformation',
          description: this.generateTransformDescription(nodes),
          color: GroupColor.Purple,
          nodes
        };
      case 'action':
        return {
          name: 'External API Calls',
          description: this.generateActionDescription(nodes),
          color: GroupColor.Green,
          nodes
        };
      case 'notification':
        return {
          name: 'Notifications',
          description: this.generateNotificationDescription(nodes),
          color: GroupColor.Green,
          nodes
        };
      case 'error':
        return {
          name: 'Error Handling',
          description: this.generateErrorDescription(nodes),
          color: GroupColor.Red,
          nodes
        };
      default:
        return {
          name: 'Processing',
          description: 'Additional workflow processing steps.',
          color: GroupColor.Purple,
          nodes
        };
    }
  }

  /**
   * Apply optimized layout that considers connections
   */
  private applyOptimizedLayout(
    groups: NodeGroup[],
    connections: Record<string, any>
  ): {
    nodes: WorkflowNode[];
    stickyNotes: any[];
  } {
    // Use the existing layout method
    return this.applyLayout(groups);
  }
}
