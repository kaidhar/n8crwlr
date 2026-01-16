/**
 * validate_sub_workflow_chain - Validate sub-workflow chains and detect circular references
 */

import { DatabaseAdapter } from '../../../database/database-adapter';
import { SubWorkflowValidator, SubWorkflowValidationResult } from '../../../services/sub-workflow-validator';
import { ToolDefinition, ToolResponse } from '../types';

export const validateSubWorkflowChainTool: ToolDefinition = {
  name: 'validate_sub_workflow_chain',
  description: `Validate workflows that call other workflows (sub-workflows). Detects circular references, analyzes data flow, and checks for performance issues.

Use this tool when:
- Creating workflows that call other workflows using Execute Workflow nodes
- Debugging sub-workflow execution issues
- Optimizing complex workflow chains
- Ensuring no circular dependencies exist

The tool provides:
- Circular reference detection (workflow A calls B, which calls A)
- Data flow validation between parent and child workflows
- Performance impact analysis
- Sub-workflow depth analysis
- Best practice recommendations

Example use cases:
- "Check if this workflow has circular sub-workflow calls"
- "Validate my workflow chain before deployment"
- "Analyze the depth of my sub-workflow structure"`,

  inputSchema: {
    type: 'object',
    properties: {
      workflow: {
        type: 'object',
        description: 'The parent workflow JSON containing Execute Workflow nodes',
        properties: {
          id: { type: 'string', description: 'Workflow ID' },
          name: { type: 'string', description: 'Workflow name' },
          nodes: { type: 'array', description: 'Array of workflow nodes' },
          connections: { type: 'object', description: 'Node connections' }
        },
        required: ['nodes']
      },
      checkDepth: {
        type: 'boolean',
        description: 'Whether to analyze sub-workflow nesting depth (default: true)',
        default: true
      },
      maxDepth: {
        type: 'number',
        description: 'Maximum allowed sub-workflow depth (default: 10)',
        default: 10
      }
    },
    required: ['workflow']
  }
};

export async function validateSubWorkflowChain(
  db: DatabaseAdapter,
  params: {
    workflow: any;
    checkDepth?: boolean;
    maxDepth?: number;
  }
): Promise<ToolResponse> {
  try {
    const { workflow, checkDepth = true, maxDepth = 10 } = params;

    if (!workflow || !workflow.nodes) {
      return {
        content: [{
          type: 'text',
          text: JSON.stringify({
            success: false,
            error: {
              code: 'INVALID_INPUT',
              message: 'Workflow must contain nodes array',
              fix: 'Provide a valid workflow JSON with nodes array'
            }
          }, null, 2)
        }],
        isError: true
      };
    }

    // Validate the workflow with sub-workflows
    const validationResult: SubWorkflowValidationResult = SubWorkflowValidator.validateWorkflowWithSubWorkflows(
      workflow
    );

    // Analyze depth if requested
    let depthAnalysis: any = null;
    if (checkDepth) {
      try {
        const availableWorkflows = new Map(); // Could be enhanced to fetch from API
        depthAnalysis = SubWorkflowValidator.analyzeSubWorkflowDepth(
          workflow,
          availableWorkflows,
          maxDepth
        );
      } catch (error) {
        // Depth analysis is optional, don't fail the whole validation
        depthAnalysis = {
          error: 'Could not analyze depth without access to sub-workflow definitions'
        };
      }
    }

    // Count Execute Workflow nodes
    const executeWorkflowNodes = workflow.nodes.filter((node: any) =>
      node.type === 'n8n-nodes-base.executeWorkflow' ||
      node.type === 'nodes-base.executeWorkflow'
    );

    const response = {
      success: validationResult.valid,
      workflow: {
        id: workflow.id || 'unknown',
        name: workflow.name || 'Unnamed Workflow',
        totalNodes: workflow.nodes.length,
        executeWorkflowNodes: executeWorkflowNodes.length
      },
      validation: {
        valid: validationResult.valid,
        hasCircularReferences: validationResult.circularReferences.length > 0,
        circularReferenceCount: validationResult.circularReferences.length,
        errorCount: validationResult.errors.length,
        warningCount: validationResult.warnings.length
      },
      errors: validationResult.errors,
      warnings: validationResult.warnings,
      circularReferences: validationResult.circularReferences,
      dataFlowIssues: validationResult.dataFlowIssues,
      ...(depthAnalysis && { depthAnalysis }),
      recommendations: validationResult.valid
        ? ['Sub-workflow chain is valid', 'No circular references detected']
        : ['Fix circular references before deploying', 'Review error messages for specific issues']
    };

    // Add specific recommendations based on findings
    if (executeWorkflowNodes.length === 0) {
      response.recommendations = ['No Execute Workflow nodes found in this workflow'];
    } else if (executeWorkflowNodes.length > 3) {
      response.recommendations.push(`Workflow has ${executeWorkflowNodes.length} sub-workflow calls - consider consolidating for better performance`);
    }

    if (validationResult.dataFlowIssues.length > 0) {
      response.recommendations.push('Review data flow issues to ensure proper data passing between workflows');
    }

    return {
      content: [{
        type: 'text',
        text: JSON.stringify(response, null, 2)
      }]
    };
  } catch (error) {
    return {
      content: [{
        type: 'text',
        text: JSON.stringify({
          success: false,
          error: {
            code: 'VALIDATION_ERROR',
            message: error instanceof Error ? error.message : 'Sub-workflow validation failed',
            details: error instanceof Error ? error.stack : undefined
          }
        }, null, 2)
      }],
      isError: true
    };
  }
}
