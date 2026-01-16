/**
 * Sub-Workflow Validator Service
 *
 * Provides advanced validation for workflows that call other workflows (sub-workflows).
 * Detects circular dependencies, validates data passing, and ensures workflow compatibility.
 */

import { WorkflowJson, WorkflowNode } from './workflow-validator';

export interface SubWorkflowReference {
  parentNodeId: string;
  parentNodeName: string;
  workflowId?: string;
  workflowName?: string;
  workflowJson?: any;
  mode: 'once' | 'each';
  waitForCompletion: boolean;
}

export interface CircularReferenceCheck {
  hasCircular: boolean;
  chain: string[];
  message?: string;
}

export interface SubWorkflowValidationResult {
  valid: boolean;
  errors: Array<{
    type: string;
    nodeId: string;
    message: string;
    details?: any;
  }>;
  warnings: Array<{
    type: string;
    nodeId?: string;
    message: string;
    suggestion?: string;
  }>;
  circularReferences: CircularReferenceCheck[];
  dataFlowIssues: Array<{
    parentNode: string;
    issue: string;
    suggestion: string;
  }>;
}

export class SubWorkflowValidator {
  /**
   * Validate a workflow that contains sub-workflow calls
   */
  static validateWorkflowWithSubWorkflows(
    workflow: WorkflowJson,
    availableWorkflows?: Map<string, WorkflowJson>
  ): SubWorkflowValidationResult {
    const result: SubWorkflowValidationResult = {
      valid: true,
      errors: [],
      warnings: [],
      circularReferences: [],
      dataFlowIssues: []
    };

    // Find all Execute Workflow nodes
    const executeWorkflowNodes = this.findExecuteWorkflowNodes(workflow);

    if (executeWorkflowNodes.length === 0) {
      return result; // No sub-workflows to validate
    }

    // Extract sub-workflow references
    const subWorkflowRefs = this.extractSubWorkflowReferences(executeWorkflowNodes);

    // Check for circular references
    if (workflow.id) {
      for (const ref of subWorkflowRefs) {
        const circularCheck = this.checkCircularReference(
          workflow.id.toString(),
          ref,
          availableWorkflows
        );

        if (circularCheck.hasCircular) {
          result.circularReferences.push(circularCheck);
          result.errors.push({
            type: 'circular_reference',
            nodeId: ref.parentNodeId,
            message: `Circular workflow reference detected: ${circularCheck.message}`,
            details: { chain: circularCheck.chain }
          });
          result.valid = false;
        }
      }
    }

    // Validate data flow between parent and sub-workflows
    for (const ref of subWorkflowRefs) {
      const dataFlowIssues = this.validateDataFlow(workflow, ref);
      result.dataFlowIssues.push(...dataFlowIssues);

      if (dataFlowIssues.length > 0) {
        result.warnings.push({
          type: 'data_flow',
          nodeId: ref.parentNodeId,
          message: `Potential data flow issues in ${ref.parentNodeName}`,
          suggestion: dataFlowIssues.map(i => i.suggestion).join('; ')
        });
      }
    }

    // Check for performance implications
    const performanceWarnings = this.checkPerformanceImplications(subWorkflowRefs);
    result.warnings.push(...performanceWarnings);

    return result;
  }

  /**
   * Find all Execute Workflow nodes in a workflow
   */
  private static findExecuteWorkflowNodes(workflow: WorkflowJson): WorkflowNode[] {
    if (!workflow.nodes) return [];

    return workflow.nodes.filter((node: WorkflowNode) =>
      node.type === 'n8n-nodes-base.executeWorkflow' ||
      node.type === 'nodes-base.executeWorkflow'
    );
  }

  /**
   * Extract sub-workflow references from Execute Workflow nodes
   */
  private static extractSubWorkflowReferences(nodes: WorkflowNode[]): SubWorkflowReference[] {
    return nodes.map(node => {
      const params = node.parameters || {};

      return {
        parentNodeId: node.id,
        parentNodeName: node.name,
        workflowId: params.workflowId,
        workflowName: params.workflowName,
        workflowJson: params.workflowJson,
        mode: params.mode || 'once',
        waitForCompletion: params.waitForSubWorkflow !== false
      };
    });
  }

  /**
   * Check for circular workflow references
   */
  private static checkCircularReference(
    parentWorkflowId: string,
    subWorkflowRef: SubWorkflowReference,
    availableWorkflows?: Map<string, WorkflowJson>,
    visited: Set<string> = new Set(),
    chain: string[] = []
  ): CircularReferenceCheck {
    // Add current workflow to visited set
    visited.add(parentWorkflowId);
    chain.push(parentWorkflowId);

    // Get the sub-workflow ID
    const subWorkflowId = subWorkflowRef.workflowId?.toString();

    if (!subWorkflowId) {
      // Cannot check without ID (might be using name or parameter)
      return { hasCircular: false, chain: [] };
    }

    // Check if sub-workflow calls the parent workflow
    if (subWorkflowId === parentWorkflowId) {
      return {
        hasCircular: true,
        chain: [...chain, subWorkflowId],
        message: `Workflow ${parentWorkflowId} calls itself`
      };
    }

    // Check if we've visited this workflow before (indirect circular reference)
    if (visited.has(subWorkflowId)) {
      return {
        hasCircular: true,
        chain: [...chain, subWorkflowId],
        message: `Circular reference in chain: ${[...chain, subWorkflowId].join(' -> ')}`
      };
    }

    // If we have access to available workflows, check recursively
    if (availableWorkflows && availableWorkflows.has(subWorkflowId)) {
      const subWorkflow = availableWorkflows.get(subWorkflowId)!;
      const subExecuteNodes = this.findExecuteWorkflowNodes(subWorkflow);
      const subRefs = this.extractSubWorkflowReferences(subExecuteNodes);

      for (const subRef of subRefs) {
        const check = this.checkCircularReference(
          subWorkflowId,
          subRef,
          availableWorkflows,
          new Set(visited),
          [...chain]
        );

        if (check.hasCircular) {
          return check;
        }
      }
    }

    return { hasCircular: false, chain: [] };
  }

  /**
   * Validate data flow between parent and sub-workflows
   */
  private static validateDataFlow(
    workflow: WorkflowJson,
    subWorkflowRef: SubWorkflowReference
  ): Array<{ parentNode: string; issue: string; suggestion: string }> {
    const issues: Array<{ parentNode: string; issue: string; suggestion: string }> = [];

    // Find the Execute Workflow node in connections
    const executeNode = workflow.nodes.find((n: WorkflowNode) => n.id === subWorkflowRef.parentNodeId);
    if (!executeNode) return issues;

    // Check if the node has input connections
    const hasInputConnections = Object.keys(workflow.connections || {}).some(sourceNodeName => {
      const connections = (workflow.connections as any)[sourceNodeName];
      if (!connections || !connections.main) return false;

      return connections.main.some((outputConnections: any[]) =>
        outputConnections.some((conn: any) => conn.node === executeNode.name)
      );
    });

    if (!hasInputConnections) {
      issues.push({
        parentNode: subWorkflowRef.parentNodeName,
        issue: 'Execute Workflow node has no input connections',
        suggestion: 'Connect a node to provide data to the sub-workflow'
      });
    }

    // Check for waitForCompletion without output connections
    if (!subWorkflowRef.waitForCompletion) {
      const hasOutputConnections = workflow.connections &&
        (workflow.connections as any)[executeNode.name]?.main?.[0]?.length > 0;

      if (hasOutputConnections) {
        issues.push({
          parentNode: subWorkflowRef.parentNodeName,
          issue: 'waitForSubWorkflow is false but node has output connections',
          suggestion: 'Set waitForSubWorkflow=true if you need the sub-workflow results, or remove output connections'
        });
      }
    }

    // Check for mode "each" with large datasets
    if (subWorkflowRef.mode === 'each') {
      issues.push({
        parentNode: subWorkflowRef.parentNodeName,
        issue: 'Mode "each" will execute sub-workflow for every input item',
        suggestion: 'Consider using mode "once" for better performance if possible'
      });
    }

    return issues;
  }

  /**
   * Check for performance implications of sub-workflow configuration
   */
  private static checkPerformanceImplications(
    refs: SubWorkflowReference[]
  ): Array<{ type: string; message: string; suggestion: string }> {
    const warnings: Array<{ type: string; message: string; suggestion: string }> = [];

    // Count sub-workflow calls
    if (refs.length > 3) {
      warnings.push({
        type: 'performance',
        message: `Workflow has ${refs.length} sub-workflow calls which may impact performance`,
        suggestion: 'Consider consolidating sub-workflows or optimizing workflow structure'
      });
    }

    // Count "each" mode executions
    const eachModeCount = refs.filter(ref => ref.mode === 'each').length;
    if (eachModeCount > 1) {
      warnings.push({
        type: 'performance',
        message: `${eachModeCount} sub-workflows configured with mode "each"`,
        suggestion: 'Multiple "each" mode sub-workflows can cause exponential executions'
      });
    }

    // Count async executions (waitForCompletion = false)
    const asyncCount = refs.filter(ref => !ref.waitForCompletion).length;
    if (asyncCount > 0) {
      warnings.push({
        type: 'best_practice',
        message: `${asyncCount} sub-workflows configured for async execution`,
        suggestion: 'Async sub-workflows cannot return data to parent workflow'
      });
    }

    return warnings;
  }

  /**
   * Validate sub-workflow existence and accessibility
   */
  static validateSubWorkflowExists(
    workflowIdOrName: string,
    availableWorkflows: Map<string, any>
  ): { exists: boolean; message?: string } {
    if (availableWorkflows.has(workflowIdOrName)) {
      return { exists: true };
    }

    // Check by name (less reliable)
    const foundByName = Array.from(availableWorkflows.values()).some(
      (wf: any) => wf.name === workflowIdOrName
    );

    if (foundByName) {
      return { exists: true };
    }

    return {
      exists: false,
      message: `Sub-workflow "${workflowIdOrName}" not found in available workflows`
    };
  }

  /**
   * Analyze sub-workflow depth (how many levels of nesting)
   */
  static analyzeSubWorkflowDepth(
    workflow: WorkflowJson,
    availableWorkflows: Map<string, WorkflowJson>,
    maxDepth: number = 10
  ): { depth: number; chain: string[]; exceeded: boolean } {
    const result = { depth: 0, chain: [workflow.name || 'root'], exceeded: false };

    const calculateDepth = (wf: WorkflowJson, currentDepth: number, chain: string[]): number => {
      if (currentDepth >= maxDepth) {
        result.exceeded = true;
        return currentDepth;
      }

      const executeNodes = this.findExecuteWorkflowNodes(wf);
      if (executeNodes.length === 0) {
        return currentDepth;
      }

      let maxSubDepth = currentDepth;

      for (const node of executeNodes) {
        const workflowId = node.parameters?.workflowId?.toString();
        if (workflowId && availableWorkflows.has(workflowId)) {
          const subWorkflow = availableWorkflows.get(workflowId)!;
          const subDepth = calculateDepth(
            subWorkflow,
            currentDepth + 1,
            [...chain, subWorkflow.name || workflowId]
          );

          if (subDepth > maxSubDepth) {
            maxSubDepth = subDepth;
            result.chain = [...chain, subWorkflow.name || workflowId];
          }
        }
      }

      return maxSubDepth;
    };

    result.depth = calculateDepth(workflow, 0, result.chain);
    return result;
  }
}
