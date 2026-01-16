export interface ToolDocumentation {
  name: string;
  category: string;
  essentials: {
    description: string;
    keyParameters: string[];
    example: string;
    performance: string;
    tips: string[];
  };
  full: {
    description: string;
    parameters: Record<string, {
      type: string;
      description: string;
      required?: boolean;
      default?: any;
      examples?: string[];
      enum?: string[];
    }>;
    returns: string;
    examples: string[];
    useCases: string[];
    performance: string;
    bestPractices: string[];
    pitfalls: string[];
    relatedTools: string[];
    [key: string]: any; // Allow additional documentation fields
  };
}

// Export types for tool definitions
export interface ToolDefinition {
  name: string;
  description: string;
  inputSchema: {
    type: string;
    properties: Record<string, any>;
    required?: string[];
  };
  handler?: (args: any, context?: any) => Promise<any>;
}

export interface ToolResponse {
  content: Array<{
    type: string;
    text: string;
  }>;
  isError?: boolean;
}