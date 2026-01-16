import { ToolDocumentation } from '../types';

export const n8nDeleteWorkflowDoc: ToolDocumentation = {
  name: 'n8n_delete_workflow',
  category: 'workflow_management',
  essentials: {
    description: 'DESTRUCTIVE: Permanently delete a workflow. ONLY use when user EXPLICITLY requests deletion. NEVER use for modifying workflows - use n8n_update_partial_workflow instead. This action cannot be undone.',
    keyParameters: ['id'],
    example: 'n8n_delete_workflow({id: "workflow_123"})',
    performance: 'Fast (50-150ms)',
    tips: [
      'ONLY use when user explicitly requests deletion',
      'NEVER delete to recreate - use updates instead',
      'ALWAYS confirm with user before deleting',
      'Action is irreversible',
      'Deletes all execution history',
      'Check workflow first with get_minimal'
    ]
  },
  full: {
    description: 'DESTRUCTIVE OPERATION: Permanently deletes a workflow from n8n including all associated data, execution history, and settings. This is an irreversible operation that should ONLY be used when the user explicitly requests deletion. NEVER use this to modify a workflow - always use n8n_update_partial_workflow or n8n_update_full_workflow instead. Before using this tool, ALWAYS confirm with the user that they want to permanently delete the workflow.',
    parameters: {
      id: { type: 'string', required: true, description: 'Workflow ID to delete permanently' }
    },
    returns: 'Success confirmation or error if workflow not found/cannot be deleted',
    examples: [
      'n8n_delete_workflow({id: "abc123"}) - Delete specific workflow ONLY after user confirmation',
      'if (userConfirmedDeletion) { n8n_delete_workflow({id: wf.id}); } // With explicit confirmation'
    ],
    useCases: [
      'Remove obsolete workflows (user must explicitly request)',
      'Clean up test workflows (user must confirm)',
      'Delete failed experiments (only if user asks)',
      'Manage workflow limits (with user permission)',
      'Remove duplicates (after user confirmation)'
    ],
    performance: 'Fast operation - typically 50-150ms. May take longer if workflow has extensive execution history.',
    bestPractices: [
      'ALWAYS confirm with user before deletion',
      'NEVER use for workflow modifications - use updates instead',
      'NEVER delete and recreate workflows',
      'Check workflow with get_minimal first',
      'Consider deactivating instead of deleting',
      'Export workflow before deletion for backup',
      'Only use when user explicitly says "delete" or "remove permanently"'
    ],
    pitfalls: [
      'Requires N8N_API_URL and N8N_API_KEY configured',
      'Cannot be undone - permanent deletion',
      'Deletes all execution history',
      'Active workflows can be deleted',
      'No built-in confirmation'
    ],
    relatedTools: ['n8n_get_workflow_minimal', 'n8n_list_workflows', 'n8n_update_partial_workflow', 'n8n_delete_execution']
  }
};