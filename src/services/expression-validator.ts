/**
 * Expression Validator for n8n expressions
 * Validates expression syntax, variable references, and context availability
 */

interface ExpressionValidationResult {
  valid: boolean;
  errors: string[];
  warnings: string[];
  usedVariables: Set<string>;
  usedNodes: Set<string>;
}

interface ExpressionContext {
  availableNodes: string[];
  currentNodeName?: string;
  isInLoop?: boolean;
  hasInputData?: boolean;
}

export class ExpressionValidator {
  // Common n8n expression patterns
  private static readonly EXPRESSION_PATTERN = /\{\{([\s\S]+?)\}\}/g;
  private static readonly VARIABLE_PATTERNS = {
    json: /\$json(\.[a-zA-Z_][\w]*|\["[^"]+"\]|\['[^']+'\]|\[\d+\])*/g,
    node: /\$node\["([^"]+)"\]\.json/g,
    input: /\$input\.item(\.[a-zA-Z_][\w]*|\["[^"]+"\]|\['[^']+'\]|\[\d+\])*/g,
    items: /\$items\("([^"]+)"(?:,\s*(-?\d+))?\)/g,
    parameter: /\$parameter\["([^"]+)"\]/g,
    env: /\$env\.([a-zA-Z_][\w]*)/g,
    workflow: /\$workflow\.(id|name|active)/g,
    execution: /\$execution\.(id|mode|resumeUrl)/g,
    prevNode: /\$prevNode\.(name|outputIndex|runIndex)/g,
    itemIndex: /\$itemIndex/g,
    runIndex: /\$runIndex/g,
    now: /\$now/g,
    today: /\$today/g,
    // AI-specific helpers
    fromAI: /\$fromAI\((.*?)\)((?:\.[a-zA-Z_][\w]*|\["[^"]+"\]|\['[^']+'\]|\[\d+\])*)/g,
    // Item pairing for loops and batches
    pairedItem: /\$item\((-?\d+)(?:,\s*(-?\d+))?\)/g,
  };

  /**
   * Validate a single expression
   */
  static validateExpression(
    expression: string,
    context: ExpressionContext
  ): ExpressionValidationResult {
    const result: ExpressionValidationResult = {
      valid: true,
      errors: [],
      warnings: [],
      usedVariables: new Set(),
      usedNodes: new Set(),
    };

    // Handle null/undefined expression
    if (!expression) {
      return result;
    }

    // Handle null/undefined context
    if (!context) {
      result.valid = false;
      result.errors.push('Validation context is required');
      return result;
    }

    // Check for basic syntax errors
    const syntaxErrors = this.checkSyntaxErrors(expression);
    result.errors.push(...syntaxErrors);

    // Extract all expressions
    const expressions = this.extractExpressions(expression);
    
    for (const expr of expressions) {
      // Validate each expression
      this.validateSingleExpression(expr, context, result);
    }

    // Check for undefined node references
    this.checkNodeReferences(result, context);

    result.valid = result.errors.length === 0;
    return result;
  }

  /**
   * Check for basic syntax errors
   */
  private static checkSyntaxErrors(expression: string): string[] {
    const errors: string[] = [];

    // Check for unmatched brackets
    const openBrackets = (expression.match(/\{\{/g) || []).length;
    const closeBrackets = (expression.match(/\}\}/g) || []).length;
    
    if (openBrackets !== closeBrackets) {
      errors.push('Unmatched expression brackets {{ }}');
    }

    // Check for nested expressions (not supported in n8n)
    // Match {{ followed by content that contains another {{ before }}
    if (/\{\{[^}]*\{\{/.test(expression)) {
      errors.push('Nested expressions are not supported');
    }

    // Check for empty expressions
    const emptyExpressionPattern = /\{\{\s*\}\}/;
    if (emptyExpressionPattern.test(expression)) {
      errors.push('Empty expression found');
    }

    return errors;
  }

  /**
   * Extract all expressions from a string
   */
  private static extractExpressions(text: string): string[] {
    const expressions: string[] = [];
    let match;
    
    while ((match = this.EXPRESSION_PATTERN.exec(text)) !== null) {
      expressions.push(match[1].trim());
    }
    
    return expressions;
  }

  /**
   * Validate a single expression content
   */
  private static validateSingleExpression(
    expr: string,
    context: ExpressionContext,
    result: ExpressionValidationResult
  ): void {
    // Check for $json usage
    let match;
    const jsonPattern = new RegExp(this.VARIABLE_PATTERNS.json.source, this.VARIABLE_PATTERNS.json.flags);
    while ((match = jsonPattern.exec(expr)) !== null) {
      result.usedVariables.add('$json');

      if (!context.hasInputData && !context.isInLoop) {
        result.warnings.push(
          'Using $json but node might not have input data'
        );
      }

      // Check for suspicious property names that might be test/invalid data
      const fullMatch = match[0];
      if (fullMatch.includes('.invalid') || fullMatch.includes('.undefined') ||
          fullMatch.includes('.null') || fullMatch.includes('.test')) {
        result.warnings.push(
          `Property access '${fullMatch}' looks suspicious - verify this property exists in your data`
        );
      }
    }

    // Check for $node references
    const nodePattern = new RegExp(this.VARIABLE_PATTERNS.node.source, this.VARIABLE_PATTERNS.node.flags);
    while ((match = nodePattern.exec(expr)) !== null) {
      const nodeName = match[1];
      result.usedNodes.add(nodeName);
      result.usedVariables.add('$node');
    }

    // Check for $input usage
    const inputPattern = new RegExp(this.VARIABLE_PATTERNS.input.source, this.VARIABLE_PATTERNS.input.flags);
    while ((match = inputPattern.exec(expr)) !== null) {
      result.usedVariables.add('$input');
      
      if (!context.hasInputData) {
        result.warnings.push(
          '$input is only available when the node has input data'
        );
      }
    }

    // Check for $items usage
    const itemsPattern = new RegExp(this.VARIABLE_PATTERNS.items.source, this.VARIABLE_PATTERNS.items.flags);
    while ((match = itemsPattern.exec(expr)) !== null) {
      const nodeName = match[1];
      result.usedNodes.add(nodeName);
      result.usedVariables.add('$items');
    }

    // Check for $fromAI usage
    const fromAIPattern = new RegExp(this.VARIABLE_PATTERNS.fromAI.source, this.VARIABLE_PATTERNS.fromAI.flags);
    while ((match = fromAIPattern.exec(expr)) !== null) {
      const aiParam = match[1];
      const jsonPath = match[2] || '';
      result.usedVariables.add('$fromAI');

      // Validate AI node reference
      if (!aiParam.trim()) {
        result.errors.push('$fromAI() requires a parameter (node name or expression)');
      }

      // Warn about deeply nested AI output access
      const pathDepth = (jsonPath.match(/\./g) || []).length + (jsonPath.match(/\[/g) || []).length;
      if (pathDepth > 3) {
        result.warnings.push(
          `Deep property access in $fromAI()${jsonPath} may be unstable - AI output structures can vary`
        );
      }

      // Warn about AI output reliability
      if (jsonPath && !jsonPath.includes('?')) {
        result.warnings.push(
          'Consider using conditional logic when accessing AI output - structure may vary between executions'
        );
      }
    }

    // Check for pairedItem usage
    const pairedItemPattern = new RegExp(this.VARIABLE_PATTERNS.pairedItem.source, this.VARIABLE_PATTERNS.pairedItem.flags);
    while ((match = pairedItemPattern.exec(expr)) !== null) {
      const itemIndex = match[1];
      const runIndex = match[2];
      result.usedVariables.add('$item');

      // Validate pairedItem is used in appropriate context
      if (!context.isInLoop && !context.currentNodeName?.includes('Code')) {
        result.warnings.push(
          '$item() (pairedItem) should typically be used in Code nodes or loop contexts'
        );
      }

      // Validate numeric indices
      if (itemIndex && parseInt(itemIndex) < 0) {
        result.errors.push('$item() item index must be non-negative');
      }

      if (runIndex && parseInt(runIndex) < 0) {
        result.errors.push('$item() run index must be non-negative');
      }
    }

    // Check for other variables
    for (const [varName, pattern] of Object.entries(this.VARIABLE_PATTERNS)) {
      if (['json', 'node', 'input', 'items', 'fromAI', 'pairedItem'].includes(varName)) continue;

      const testPattern = new RegExp(pattern.source, pattern.flags);
      if (testPattern.test(expr)) {
        result.usedVariables.add(`$${varName}`);
      }
    }

    // Check for common mistakes
    this.checkCommonMistakes(expr, result);

    // Check for advanced expression patterns
    this.checkAdvancedPatterns(expr, result);
  }

  /**
   * Check for advanced expression patterns (Phase 1.3B)
   */
  private static checkAdvancedPatterns(
    expr: string,
    result: ExpressionValidationResult
  ): void {
    // Check for deeply nested property access (more than 5 levels)
    const propertyChain = expr.match(/\$\w+(\.[a-zA-Z_]\w*|\[\d+\]|\["[^"]+"\]|\['[^']+'\]){6,}/);
    if (propertyChain) {
      result.warnings.push(
        'Very deep property access detected (>5 levels) - consider simplifying or using intermediate variables'
      );
    }

    // Check for array method chaining
    const arrayMethods = /\.(map|filter|find|reduce|forEach|some|every)\(/g;
    const methodMatches = expr.match(arrayMethods);
    if (methodMatches && methodMatches.length >= 2) {
      result.usedVariables.add('array_methods');
      // Check for potential performance issues (3+ chained methods)
      if (methodMatches.length >= 3) {
        result.warnings.push(
          `${methodMatches.length} chained array methods detected - consider combining operations for better performance`
        );
      }
    }

    // Check for ternary operators
    if (expr.includes('?') && expr.includes(':')) {
      const ternaryPattern = /[^?]+\?[^:]+:[^?:]+/;
      if (ternaryPattern.test(expr)) {
        result.usedVariables.add('ternary');
        // Check for nested ternaries (hard to read)
        const ternaryCount = (expr.match(/\?/g) || []).length;
        if (ternaryCount > 2) {
          result.warnings.push(
            'Multiple nested ternary operators detected - consider using if/else or switch for readability'
          );
        }
      }
    }

    // Check for date manipulation patterns
    const datePatterns = [
      /new Date\(/,
      /\.toISOString\(/,
      /\.toLocaleDateString\(/,
      /\.getTime\(/,
      /Date\.now\(/,
      /\.getFullYear\(/,
      /\.getMonth\(/,
      /\.getDate\(/
    ];

    const usesDateManipulation = datePatterns.some(pattern => pattern.test(expr));
    if (usesDateManipulation) {
      result.usedVariables.add('date_methods');
      // Check for timezone-sensitive operations without timezone handling
      if (!expr.includes('UTC') && !expr.includes('timezone') && !expr.includes('toISOString')) {
        result.warnings.push(
          'Date manipulation detected without explicit timezone handling - results may vary by server location'
        );
      }
    }

    // Check for regex patterns
    if (expr.includes('new RegExp') || /\/[^/]+\/[gimuy]*/.test(expr)) {
      result.usedVariables.add('regex');
      // Check for potentially unsafe regex (ReDoS)
      if (expr.includes('+') && expr.includes('*')) {
        result.warnings.push(
          'Complex regex with nested quantifiers detected - test for performance with large inputs'
        );
      }
    }

    // Check for JSON.parse without error handling
    if (expr.includes('JSON.parse(') && !expr.includes('try') && !expr.includes('catch')) {
      result.warnings.push(
        'JSON.parse() without try/catch detected - consider error handling for invalid JSON'
      );
    }

    // Check for split().map() pattern (common but can be optimized)
    if (expr.includes('.split(') && expr.includes('.map(')) {
      const isSplitMap = /\.split\([^)]*\)\s*\.\s*map\(/;
      if (isSplitMap.test(expr)) {
        result.usedVariables.add('string_methods');
      }
    }
  }

  /**
   * Check for common expression mistakes
   */
  private static checkCommonMistakes(
    expr: string,
    result: ExpressionValidationResult
  ): void {
    // Check for missing $ prefix - but exclude cases where $ is already present
    const missingPrefixPattern = /(?<!\$)\b(json|node|input|items|workflow|execution)\b(?!\s*:)/;
    if (expr.match(missingPrefixPattern)) {
      result.warnings.push(
        'Possible missing $ prefix for variable (e.g., use $json instead of json)'
      );
    }

    // Check for incorrect array access
    if (expr.includes('$json[') && !expr.match(/\$json\[\d+\]/)) {
      result.warnings.push(
        'Array access should use numeric index: $json[0] or property access: $json.property'
      );
    }

    // Check for Python-style property access
    if (expr.match(/\$json\['[^']+'\]/)) {
      result.warnings.push(
        "Consider using dot notation: $json.property instead of $json['property']"
      );
    }

    // Check for undefined/null access attempts
    if (expr.match(/\?\./)) {
      result.warnings.push(
        'Optional chaining (?.) is not supported in n8n expressions'
      );
    }

    // Check for template literals
    if (expr.includes('${')) {
      result.errors.push(
        'Template literals ${} are not supported. Use string concatenation instead'
      );
    }
  }

  /**
   * Check that all referenced nodes exist
   */
  private static checkNodeReferences(
    result: ExpressionValidationResult,
    context: ExpressionContext
  ): void {
    for (const nodeName of result.usedNodes) {
      if (!context.availableNodes.includes(nodeName)) {
        result.errors.push(
          `Referenced node "${nodeName}" not found in workflow`
        );
      }
    }
  }

  /**
   * Validate all expressions in a node's parameters
   */
  static validateNodeExpressions(
    parameters: any,
    context: ExpressionContext
  ): ExpressionValidationResult {
    const combinedResult: ExpressionValidationResult = {
      valid: true,
      errors: [],
      warnings: [],
      usedVariables: new Set(),
      usedNodes: new Set(),
    };

    const visited = new WeakSet();
    this.validateParametersRecursive(parameters, context, combinedResult, '', visited);
    
    combinedResult.valid = combinedResult.errors.length === 0;
    return combinedResult;
  }

  /**
   * Recursively validate expressions in parameters
   */
  private static validateParametersRecursive(
    obj: any,
    context: ExpressionContext,
    result: ExpressionValidationResult,
    path: string = '',
    visited: WeakSet<object> = new WeakSet()
  ): void {
    // Handle circular references
    if (obj && typeof obj === 'object') {
      if (visited.has(obj)) {
        return; // Skip already visited objects
      }
      visited.add(obj);
    }
    
    if (typeof obj === 'string') {
      if (obj.includes('{{')) {
        const validation = this.validateExpression(obj, context);
        
        // Add path context to errors
        validation.errors.forEach(error => {
          result.errors.push(path ? `${path}: ${error}` : error);
        });
        
        validation.warnings.forEach(warning => {
          result.warnings.push(path ? `${path}: ${warning}` : warning);
        });
        
        // Merge used variables and nodes
        validation.usedVariables.forEach(v => result.usedVariables.add(v));
        validation.usedNodes.forEach(n => result.usedNodes.add(n));
      }
    } else if (Array.isArray(obj)) {
      obj.forEach((item, index) => {
        this.validateParametersRecursive(
          item,
          context,
          result,
          `${path}[${index}]`,
          visited
        );
      });
    } else if (obj && typeof obj === 'object') {
      Object.entries(obj).forEach(([key, value]) => {
        const newPath = path ? `${path}.${key}` : key;
        this.validateParametersRecursive(value, context, result, newPath, visited);
      });
    }
  }
}