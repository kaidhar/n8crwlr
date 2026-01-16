export class PropertyExtractor {
  /**
   * Extract properties with proper handling of n8n's complex structures
   */
  extractProperties(nodeClass: any): any[] {
    const properties: any[] = [];
    
    // First try to get instance-level properties
    let instance: any;
    try {
      instance = typeof nodeClass === 'function' ? new nodeClass() : nodeClass;
    } catch (e) {
      // Failed to instantiate
    }
    
    // Handle versioned nodes - check instance for nodeVersions
    if (instance?.nodeVersions) {
      const versions = Object.keys(instance.nodeVersions);
      const latestVersion = Math.max(...versions.map(Number));
      const versionedNode = instance.nodeVersions[latestVersion];
      
      if (versionedNode?.description?.properties) {
        return this.normalizeProperties(versionedNode.description.properties);
      }
    }
    
    // Check for description with properties
    const description = instance?.description || instance?.baseDescription || 
                       this.getNodeDescription(nodeClass);
    
    if (description?.properties) {
      return this.normalizeProperties(description.properties);
    }
    
    return properties;
  }
  
  private getNodeDescription(nodeClass: any): any {
    // Try to get description from the class first
    let description: any;
    
    if (typeof nodeClass === 'function') {
      // Try to instantiate to get description
      try {
        const instance = new nodeClass();
        description = instance.description || instance.baseDescription || {};
      } catch (e) {
        // Some nodes might require parameters to instantiate
        description = nodeClass.description || {};
      }
    } else {
      description = nodeClass.description || {};
    }
    
    return description;
  }
  
  /**
   * Extract operations from both declarative and programmatic nodes
   */
  extractOperations(nodeClass: any): any[] {
    const operations: any[] = [];
    
    // First try to get instance-level data
    let instance: any;
    try {
      instance = typeof nodeClass === 'function' ? new nodeClass() : nodeClass;
    } catch (e) {
      // Failed to instantiate
    }
    
    // Handle versioned nodes
    if (instance?.nodeVersions) {
      const versions = Object.keys(instance.nodeVersions);
      const latestVersion = Math.max(...versions.map(Number));
      const versionedNode = instance.nodeVersions[latestVersion];
      
      if (versionedNode?.description) {
        return this.extractOperationsFromDescription(versionedNode.description);
      }
    }
    
    // Get description
    const description = instance?.description || instance?.baseDescription || 
                       this.getNodeDescription(nodeClass);
    
    return this.extractOperationsFromDescription(description);
  }
  
  private extractOperationsFromDescription(description: any): any[] {
    const operations: any[] = [];
    
    if (!description) return operations;
    
    // Declarative nodes (with routing)
    if (description.routing) {
      const routing = description.routing;
      
      // Extract from request.resource and request.operation
      if (routing.request?.resource) {
        const resources = routing.request.resource.options || [];
        const operationOptions = routing.request.operation?.options || {};
        
        resources.forEach((resource: any) => {
          const resourceOps = operationOptions[resource.value] || [];
          resourceOps.forEach((op: any) => {
            operations.push({
              resource: resource.value,
              operation: op.value,
              name: `${resource.name} - ${op.name}`,
              action: op.action
            });
          });
        });
      }
    }
    
    // Programmatic nodes - look for operation property in properties
    if (description.properties && Array.isArray(description.properties)) {
      const operationProp = description.properties.find(
        (p: any) => p.name === 'operation' || p.name === 'action'
      );
      
      if (operationProp?.options) {
        operationProp.options.forEach((op: any) => {
          operations.push({
            operation: op.value,
            name: op.name,
            description: op.description
          });
        });
      }
    }
    
    return operations;
  }
  
  /**
   * Deep search for AI tool capability
   * Enhanced to include AI agents, LangChain nodes, and well-documented standard nodes
   */
  detectAIToolCapability(nodeClass: any, packageName?: string): boolean {
    const description = this.getNodeDescription(nodeClass);

    // Direct property check
    if (description?.usableAsTool === true) return true;

    // Check in actions for declarative nodes
    if (description?.actions?.some((a: any) => a.usableAsTool === true)) return true;

    // Check versioned nodes
    if (nodeClass.nodeVersions) {
      for (const version of Object.values(nodeClass.nodeVersions)) {
        if ((version as any).description?.usableAsTool === true) return true;
      }
    }

    // ✨ NEW: Include all LangChain nodes (they're AI-focused by design)
    if (packageName?.includes('langchain')) return true;

    // ✨ NEW: Include nodes with AI classification
    const nodeName = description?.name?.toLowerCase() || '';
    const nodeDescription = description?.description?.toLowerCase() || '';

    // LangChain-specific indicators
    const langChainIndicators = [
      'agent', 'chain', 'langchain', 'llm', 'embeddings',
      'vector', 'memory', 'retrieval', 'rag', 'chatmodel',
      'documentloader', 'textsplitter', 'outputparser'
    ];

    if (langChainIndicators.some(indicator =>
      nodeName.includes(indicator) || nodeDescription.includes(indicator)
    )) {
      return true;
    }

    // Check for specific AI service indicators
    const aiIndicators = ['openai', 'anthropic', 'huggingface', 'cohere', 'gpt', 'claude'];
    if (aiIndicators.some(indicator => nodeName.includes(indicator))) {
      return true;
    }

    // ✨ NEW: Include well-documented, commonly-used standard nodes
    const standardNodes = [
      'function', 'code', 'set', 'merge', 'if', 'switch',
      'filter', 'aggregate', 'split', 'sort', 'limit',
      'edit', 'move', 'remove', 'rename'
    ];

    // Check if it's a standard node with good documentation
    if (standardNodes.some(std => nodeName.includes(std))) {
      // Must have description > 30 chars to be considered well-documented
      if (description?.description && description.description.length > 30) {
        return true;
      }
    }

    return false;
  }

  /**
   * Detect if node is from LangChain package or AI agent-related
   */
  detectAIAgentNode(nodeClass: any, packageName: string): boolean {
    // Check if from LangChain package
    if (packageName.includes('langchain')) return true;

    const description = this.getNodeDescription(nodeClass);
    const nodeName = description?.name?.toLowerCase() || '';
    const nodeDescription = description?.description?.toLowerCase() || '';

    // LangChain-specific indicators
    const langChainIndicators = [
      'agent', 'chain', 'langchain', 'llm', 'embeddings',
      'vector', 'memory', 'retrieval', 'rag', 'chatmodel',
      'documentloader', 'textsplitter', 'outputparser'
    ];

    // AI agent-specific patterns
    const aiAgentPatterns = [
      'ai agent', 'conversation', 'chat agent', 'tool calling',
      'function calling', 'reasoning', 'planning'
    ];

    return langChainIndicators.some(indicator =>
      nodeName.includes(indicator) || nodeDescription.includes(indicator)
    ) || aiAgentPatterns.some(pattern => nodeDescription.includes(pattern));
  }

  /**
   * Classify AI node type for better categorization
   */
  classifyAINodeType(nodeClass: any, packageName: string): string | null {
    const description = this.getNodeDescription(nodeClass);
    const nodeName = description?.name?.toLowerCase() || '';
    const nodeDescription = description?.description?.toLowerCase() || '';

    // LangChain-specific classifications
    if (nodeName.includes('agent')) return 'ai_agent';
    if (nodeName.includes('chain')) return 'ai_chain';
    if (nodeName.includes('memory') || nodeName.includes('buffer')) return 'ai_memory';
    if (nodeName.includes('vector') || nodeName.includes('embedding')) return 'ai_vector_store';
    if (nodeName.includes('retriev') || nodeDescription.includes('rag')) return 'ai_retrieval';
    if (nodeName.includes('document') && nodeName.includes('loader')) return 'ai_document_loader';
    if (nodeName.includes('textsplitter') || nodeName.includes('splitter')) return 'ai_text_splitter';
    if (nodeName.includes('outputparser') || nodeName.includes('parser')) return 'ai_output_parser';
    if (nodeName.includes('tool')) return 'ai_tool';

    // General AI service classifications
    if (nodeName.includes('openai')) return 'ai_service_openai';
    if (nodeName.includes('anthropic') || nodeName.includes('claude')) return 'ai_service_anthropic';
    if (nodeName.includes('huggingface')) return 'ai_service_huggingface';
    if (nodeName.includes('cohere')) return 'ai_service_cohere';

    return null;
  }
  
  /**
   * Extract credential requirements with proper structure
   */
  extractCredentials(nodeClass: any): any[] {
    const credentials: any[] = [];
    
    // First try to get instance-level data
    let instance: any;
    try {
      instance = typeof nodeClass === 'function' ? new nodeClass() : nodeClass;
    } catch (e) {
      // Failed to instantiate
    }
    
    // Handle versioned nodes
    if (instance?.nodeVersions) {
      const versions = Object.keys(instance.nodeVersions);
      const latestVersion = Math.max(...versions.map(Number));
      const versionedNode = instance.nodeVersions[latestVersion];
      
      if (versionedNode?.description?.credentials) {
        return versionedNode.description.credentials;
      }
    }
    
    // Check for description with credentials
    const description = instance?.description || instance?.baseDescription || 
                       this.getNodeDescription(nodeClass);
    
    if (description?.credentials) {
      return description.credentials;
    }
    
    return credentials;
  }
  
  private normalizeProperties(properties: any[]): any[] {
    // Ensure all properties have consistent structure
    return properties.map(prop => ({
      displayName: prop.displayName,
      name: prop.name,
      type: prop.type,
      default: prop.default,
      description: prop.description,
      options: prop.options,
      required: prop.required,
      displayOptions: prop.displayOptions,
      typeOptions: prop.typeOptions,
      noDataExpression: prop.noDataExpression
    }));
  }
}