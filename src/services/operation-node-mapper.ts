/**
 * Operation → Node Mapper
 *
 * Maps common operations to native n8n nodes, avoiding unnecessary Code node usage.
 * Promotes best practices by suggesting native nodes over custom code.
 */

export interface OperationMapping {
  operation: string;
  nodeType: string;
  confidence: number;
  reason: string;
  example?: string;
  alternative?: string;
}

export class OperationNodeMapper {
  private static readonly operationMappings: Record<string, OperationMapping> = {
    // Data Operations
    'filter_data': {
      operation: 'filter_data',
      nodeType: 'nodes-base.filter',
      confidence: 0.95,
      reason: 'Filter node provides built-in data filtering with UI configuration',
      example: 'Use Filter node with conditions instead of Code node with array.filter()'
    },
    'transform_json': {
      operation: 'transform_json',
      nodeType: 'nodes-base.set',
      confidence: 0.9,
      reason: 'Set node with expressions handles JSON transformation',
      example: 'Use Set node with {{ $json.field }} expressions'
    },
    'merge_data': {
      operation: 'merge_data',
      nodeType: 'nodes-base.merge',
      confidence: 0.95,
      reason: 'Merge node handles data merging with multiple strategies',
      example: 'Use Merge node to combine data from multiple sources'
    },
    'aggregate_data': {
      operation: 'aggregate_data',
      nodeType: 'nodes-base.aggregate',
      confidence: 0.95,
      reason: 'Aggregate node provides sum, average, count operations',
      example: 'Use Aggregate node for sum/avg/count instead of Code'
    },
    'deduplicate': {
      operation: 'deduplicate',
      nodeType: 'nodes-base.removeDuplicates',
      confidence: 0.95,
      reason: 'Remove Duplicates node efficiently removes duplicate items',
      example: 'Use Remove Duplicates node instead of Set for deduplication'
    },
    'sort_data': {
      operation: 'sort_data',
      nodeType: 'nodes-base.sort',
      confidence: 0.95,
      reason: 'Sort node provides sorting with multiple fields',
      example: 'Use Sort node instead of array.sort() in Code'
    },
    'limit_items': {
      operation: 'limit_items',
      nodeType: 'nodes-base.limit',
      confidence: 0.95,
      reason: 'Limit node controls item count efficiently',
      example: 'Use Limit node instead of array.slice() in Code'
    },
    'split_batch': {
      operation: 'split_batch',
      nodeType: 'nodes-base.splitInBatches',
      confidence: 0.95,
      reason: 'Split In Batches node processes large datasets efficiently',
      example: 'Use Split In Batches for pagination instead of Code loop'
    },

    // Logic Operations
    'conditional_logic': {
      operation: 'conditional_logic',
      nodeType: 'nodes-base.if',
      confidence: 0.95,
      reason: 'IF node provides visual conditional logic',
      example: 'Use IF node instead of Code with if statements'
    },
    'switch_case': {
      operation: 'switch_case',
      nodeType: 'nodes-base.switch',
      confidence: 0.95,
      reason: 'Switch node handles multiple conditions elegantly',
      example: 'Use Switch node for multiple branches instead of nested IFs'
    },
    'loop_items': {
      operation: 'loop_items',
      nodeType: 'nodes-base.splitInBatches',
      confidence: 0.85,
      reason: 'Split In Batches processes items in loops',
      example: 'Use Split In Batches for iteration instead of Code loop'
    },

    // String Operations (use expressions in Set node)
    'format_string': {
      operation: 'format_string',
      nodeType: 'nodes-base.set',
      confidence: 0.9,
      reason: 'Set node with expressions handles string formatting',
      example: 'Use {{ $json.firstName }} {{ $json.lastName }} in Set node',
      alternative: 'n8n expressions support string concatenation and formatting'
    },
    'parse_json': {
      operation: 'parse_json',
      nodeType: 'nodes-base.set',
      confidence: 0.95,
      reason: 'n8n automatically parses JSON, use Set to extract fields',
      example: 'Use {{ $json.data }} to access JSON fields',
      alternative: 'JSON is auto-parsed in n8n, no Code needed'
    },
    'extract_field': {
      operation: 'extract_field',
      nodeType: 'nodes-base.set',
      confidence: 0.95,
      reason: 'Set node extracts fields with expressions',
      example: 'Use {{ $json.nested.field }} in Set node',
      alternative: 'n8n expressions provide field access'
    },

    // Date Operations (use expressions)
    'format_date': {
      operation: 'format_date',
      nodeType: 'nodes-base.set',
      confidence: 0.9,
      reason: 'Set node with $now expressions handles dates',
      example: 'Use {{ $now.toFormat("yyyy-MM-dd") }} in Set node',
      alternative: 'n8n provides $now and date formatting functions'
    },
    'date_math': {
      operation: 'date_math',
      nodeType: 'nodes-base.set',
      confidence: 0.85,
      reason: 'Set node with $now.plus() handles date arithmetic',
      example: 'Use {{ $now.plus({days: 7}) }} for date calculations',
      alternative: 'n8n Luxon integration provides date math'
    },

    // HTTP Operations
    'api_call': {
      operation: 'api_call',
      nodeType: 'nodes-base.httpRequest',
      confidence: 0.95,
      reason: 'HTTP Request node handles API calls with built-in error handling',
      example: 'Use HTTP Request node instead of fetch() in Code'
    },
    'webhook_receive': {
      operation: 'webhook_receive',
      nodeType: 'nodes-base.webhook',
      confidence: 0.95,
      reason: 'Webhook node receives HTTP requests',
      example: 'Use Webhook node as trigger instead of Code'
    },
    'webhook_respond': {
      operation: 'webhook_respond',
      nodeType: 'nodes-base.respondToWebhook',
      confidence: 0.95,
      reason: 'Respond to Webhook sends HTTP responses',
      example: 'Use Respond to Webhook instead of Code'
    },

    // Database Operations
    'query_database': {
      operation: 'query_database',
      nodeType: 'nodes-base.postgres',
      confidence: 0.9,
      reason: 'Database nodes provide query execution',
      example: 'Use Postgres/MySQL/MongoDB nodes instead of Code with db libraries',
      alternative: 'Also: nodes-base.mysql, nodes-base.mongodb'
    },
    'insert_record': {
      operation: 'insert_record',
      nodeType: 'nodes-base.postgres',
      confidence: 0.9,
      reason: 'Database nodes handle inserts efficiently',
      example: 'Use Postgres/MySQL/MongoDB insert operation',
      alternative: 'Also: nodes-base.mysql, nodes-base.mongodb'
    },

    // File Operations
    'read_file': {
      operation: 'read_file',
      nodeType: 'nodes-base.readBinaryFile',
      confidence: 0.95,
      reason: 'Read Binary File node reads files from filesystem',
      example: 'Use Read Binary File instead of fs.readFile() in Code'
    },
    'write_file': {
      operation: 'write_file',
      nodeType: 'nodes-base.writeBinaryFile',
      confidence: 0.95,
      reason: 'Write Binary File node writes files to filesystem',
      example: 'Use Write Binary File instead of fs.writeFile() in Code'
    },
    'parse_csv': {
      operation: 'parse_csv',
      nodeType: 'nodes-base.spreadsheetFile',
      confidence: 0.9,
      reason: 'Spreadsheet File node parses CSV/Excel files',
      example: 'Use Spreadsheet File (Read from file) instead of csv parser in Code'
    },

    // AI Operations
    'ai_chat': {
      operation: 'ai_chat',
      nodeType: 'nodes-langchain.agent',
      confidence: 0.95,
      reason: 'AI Agent node provides conversational AI',
      example: 'Use AI Agent node instead of OpenAI API in Code'
    },
    'extract_info': {
      operation: 'extract_info',
      nodeType: 'nodes-langchain.informationExtractor',
      confidence: 0.9,
      reason: 'Information Extractor uses AI to extract structured data',
      example: 'Use Information Extractor instead of regex/parsing in Code'
    },
    'classify_text': {
      operation: 'classify_text',
      nodeType: 'nodes-langchain.textClassifier',
      confidence: 0.9,
      reason: 'Text Classifier categorizes text using AI',
      example: 'Use Text Classifier instead of manual classification in Code'
    }
  };

  /**
   * Find native node for operation
   */
  findNativeNode(operation: string): OperationMapping | null {
    const normalized = operation.toLowerCase().replace(/[_-\s]/g, '_');
    return OperationNodeMapper.operationMappings[normalized] || null;
  }

  /**
   * Search for operations by keyword
   */
  searchOperations(keyword: string): OperationMapping[] {
    const normalized = keyword.toLowerCase();
    return Object.values(OperationNodeMapper.operationMappings).filter(mapping =>
      mapping.operation.includes(normalized) ||
      mapping.nodeType.includes(normalized) ||
      mapping.reason.toLowerCase().includes(normalized)
    );
  }

  /**
   * Get all operation mappings
   */
  getAllMappings(): OperationMapping[] {
    return Object.values(OperationNodeMapper.operationMappings);
  }

  /**
   * Check if operation should use Code node
   */
  shouldUseCodeNode(operation: string, reason?: string): {
    shouldUse: boolean;
    nativeAlternative?: OperationMapping;
    recommendation: string;
  } {
    const nativeNode = this.findNativeNode(operation);

    if (!nativeNode) {
      // Valid Code node use cases
      const validCodeUseCases = [
        'complex calculation',
        'custom algorithm',
        'external library',
        'npm package',
        'encryption',
        'compression',
        'custom validation',
        'mathematical formula'
      ];

      const hasValidUseCase = reason && validCodeUseCases.some(useCase =>
        reason.toLowerCase().includes(useCase)
      );

      if (hasValidUseCase) {
        return {
          shouldUse: true,
          recommendation: 'Code node is appropriate for this use case'
        };
      }

      return {
        shouldUse: false,
        recommendation: 'Consider if a native node exists for this operation'
      };
    }

    return {
      shouldUse: false,
      nativeAlternative: nativeNode,
      recommendation: `Use ${nativeNode.nodeType} instead (${nativeNode.confidence * 100}% confidence): ${nativeNode.reason}`
    };
  }

  /**
   * Analyze Code node content to suggest alternatives
   */
  analyzeCodeForAlternatives(code: string): {
    suggestions: OperationMapping[];
    confidence: number;
    needsCode: boolean;
  } {
    const suggestions: OperationMapping[] = [];
    let confidence = 0;

    // Check for common patterns in code
    const patterns = [
      { regex: /\.filter\s*\(/, operation: 'filter_data' },
      { regex: /\.map\s*\(/, operation: 'transform_json' },
      { regex: /\.sort\s*\(/, operation: 'sort_data' },
      { regex: /\.slice\s*\(/, operation: 'limit_items' },
      { regex: /if\s*\(.*\)\s*{/, operation: 'conditional_logic' },
      { regex: /fetch\s*\(|axios\.|http\./, operation: 'api_call' },
      { regex: /JSON\.parse\s*\(/, operation: 'parse_json' },
      { regex: /\.toLocaleDateString|\.toISOString/, operation: 'format_date' },
      { regex: /fs\.readFile|readFileSync/, operation: 'read_file' },
      { regex: /fs\.writeFile|writeFileSync/, operation: 'write_file' }
    ];

    for (const pattern of patterns) {
      if (pattern.regex.test(code)) {
        const mapping = this.findNativeNode(pattern.operation);
        if (mapping) {
          suggestions.push(mapping);
          confidence = Math.max(confidence, mapping.confidence);
        }
      }
    }

    // Check if code truly needs Code node (complex logic)
    const complexPatterns = [
      /require\s*\(['"](?!n8n-)/,  // Requires external npm package
      /import\s+.+\s+from\s+['"](?!n8n-)/,  // Imports external package
      /crypto\./,  // Cryptography
      /Buffer\./,  // Buffer operations
      /async\s+function.*for\s*\(/  // Complex async loops
    ];

    const needsCode = complexPatterns.some(pattern => pattern.test(code));

    return {
      suggestions,
      confidence,
      needsCode
    };
  }
}
