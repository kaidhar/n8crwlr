/**
 * Native Node Suggester Service
 *
 * Part of MOAT Phase 2: Native Node Prioritization
 * Suggests native n8n nodes as alternatives to Code nodes
 *
 * Provides 40+ operation mappings to help avoid unnecessary Code nodes
 */

import { WorkflowNode } from '../types/n8n-api';
import { logger } from '../utils/logger';

/**
 * Operation to native node mapping
 * Each entry provides the native node type that should be used instead of Code
 */
export const CODE_NODE_ALTERNATIVES: Record<string, {
  nodeType: string;
  operation?: string;
  resource?: string;
  description: string;
  example?: string;
}> = {
  // Data Operations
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

  // Logic Operations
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

  // String Operations (use expressions in Set node)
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

  // Date Operations (use expressions)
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

  // HTTP Operations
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

  // Database Operations
  'query_database': {
    nodeType: 'n8n-nodes-base.postgres', // or mysql, mongodb
    description: 'Query database',
    example: 'Use native database nodes (Postgres, MySQL, MongoDB, etc.)'
  },
  'insert_record': {
    nodeType: 'n8n-nodes-base.postgres',
    description: 'Insert database records',
    example: 'Use native database node with Insert operation'
  },

  // File Operations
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

  // AI Operations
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

  // Array Operations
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

  // Math Operations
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

  // Validation Operations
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

/**
 * Patterns to detect in Code node jsCode that suggest native alternatives
 */
const CODE_PATTERNS: Array<{
  pattern: RegExp;
  suggestion: string;
  confidence: 'high' | 'medium' | 'low';
}> = [
  // Array operations
  { pattern: /\.filter\(/i, suggestion: 'filter_data', confidence: 'high' },
  { pattern: /\.map\(/i, suggestion: 'map_array', confidence: 'high' },
  { pattern: /\.reduce\(/i, suggestion: 'reduce_array', confidence: 'medium' },
  { pattern: /\.find\(/i, suggestion: 'find_item', confidence: 'high' },
  { pattern: /\.sort\(/i, suggestion: 'sort_data', confidence: 'high' },
  { pattern: /\.slice\(/i, suggestion: 'limit_items', confidence: 'medium' },
  { pattern: /\.flat\(/i, suggestion: 'flatten_array', confidence: 'medium' },

  // String operations
  { pattern: /\.toUpperCase\(\)|\.toLowerCase\(\)/i, suggestion: 'uppercase_lowercase', confidence: 'high' },
  { pattern: /\.trim\(\)/i, suggestion: 'trim_string', confidence: 'high' },
  { pattern: /\.replace\(/i, suggestion: 'replace_text', confidence: 'high' },
  { pattern: /\+.*\+.*string|concat/i, suggestion: 'concatenate', confidence: 'medium' },

  // JSON operations
  { pattern: /JSON\.parse/i, suggestion: 'parse_json', confidence: 'high' },
  { pattern: /\$json\./i, suggestion: 'extract_field', confidence: 'medium' },

  // Conditional logic
  { pattern: /^if\s*\(/m, suggestion: 'conditional_logic', confidence: 'high' },
  { pattern: /switch\s*\(/i, suggestion: 'switch_case', confidence: 'high' },

  // HTTP/API
  { pattern: /fetch\(|axios\.|http\./i, suggestion: 'api_call', confidence: 'high' },

  // Date operations
  { pattern: /new Date\(|Date\./i, suggestion: 'format_date', confidence: 'medium' },
  { pattern: /\.toISOString\(\)|\.toFormat\(/i, suggestion: 'format_date', confidence: 'high' },

  // Math operations
  { pattern: /Math\.(round|floor|ceil)/i, suggestion: 'round_number', confidence: 'high' },
  { pattern: /\*|\+|-|\/\s*[\d.]/i, suggestion: 'calculate', confidence: 'low' },

  // Aggregation
  { pattern: /groupBy|aggregate|sum|count|average/i, suggestion: 'aggregate_data', confidence: 'high' },

  // Validation
  { pattern: /!==\s*undefined|typeof.*!==|hasOwnProperty/i, suggestion: 'validate_data', confidence: 'medium' }
];

export interface CodeNodeSuggestion {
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

export class NativeNodeSuggester {
  /**
   * Analyze workflow for unnecessary Code nodes
   * Returns suggestions for native node alternatives
   */
  analyzeWorkflow(nodes: WorkflowNode[]): CodeNodeSuggestion[] {
    const suggestions: CodeNodeSuggestion[] = [];

    for (const node of nodes) {
      // Only analyze Code nodes
      if (node.type !== 'n8n-nodes-base.code') {
        continue;
      }

      // Extract jsCode from parameters
      const jsCode = node.parameters?.jsCode as string;
      if (!jsCode || typeof jsCode !== 'string') {
        continue;
      }

      // Analyze code and find matching patterns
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

  /**
   * Analyze Code node content and suggest alternatives
   */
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

    // Check each pattern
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

    // Sort by confidence (high first)
    suggestions.sort((a, b) => {
      const confidenceOrder = { high: 3, medium: 2, low: 1 };
      return confidenceOrder[b.confidence] - confidenceOrder[a.confidence];
    });

    return suggestions;
  }

  /**
   * Get native node alternative for a specific operation
   */
  getSuggestion(operationType: string): typeof CODE_NODE_ALTERNATIVES[string] | null {
    return CODE_NODE_ALTERNATIVES[operationType] || null;
  }

  /**
   * Get all available operation types
   */
  getAllOperationTypes(): string[] {
    return Object.keys(CODE_NODE_ALTERNATIVES);
  }

  /**
   * Check if a specific operation has a native alternative
   */
  hasNativeAlternative(operationType: string): boolean {
    return operationType in CODE_NODE_ALTERNATIVES;
  }
}

// Export singleton instance
export const nativeNodeSuggester = new NativeNodeSuggester();
