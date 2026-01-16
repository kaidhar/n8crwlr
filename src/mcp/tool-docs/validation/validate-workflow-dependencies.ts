import { ToolDocumentation } from '../types';

export const validateWorkflowDependenciesDoc: ToolDocumentation = {
  name: 'validate_workflow_dependencies',
  category: 'validation',
  essentials: {
    description: 'Validate workflow dependencies: credentials, external services, node versions. Detects missing credentials, deprecated nodes, and service availability issues.',
    keyParameters: ['workflow'],
    example: 'validate_workflow_dependencies({workflow: {nodes: [...], connections: {...}}})',
    performance: 'Fast (20-100ms depending on node count)',
    tips: [
      'Run before deploying workflows to catch credential issues',
      'Check for deprecated node versions to ensure compatibility',
      'Verify external service URLs are valid and accessible',
      'Use recommendations to fix issues before deployment'
    ]
  },
  full: {
    description: 'Performs comprehensive dependency validation for n8n workflows. Checks credential requirements, external service dependencies, and node version compatibility. Identifies missing credentials, invalid service URLs, deprecated node versions, and breaking changes. Provides detailed analysis with severity levels (error, warning, info) and actionable recommendations for fixing issues.',
    parameters: {
      workflow: {
        type: 'object',
        required: true,
        description: 'The complete workflow JSON to validate. Must include nodes array and connections object. Credentials and typeVersion fields are checked if present.'
      }
    },
    returns: 'Object with validation status (valid boolean), detailed issues array, dependency breakdowns (credentials, services, versions), summary statistics, and actionable recommendations',
    examples: [
      'validate_workflow_dependencies({workflow: myWorkflow}) - Get full dependency report',
      'const result = validate_workflow_dependencies({workflow: myWorkflow}); console.log(result.summary.errors) - Check for errors',
      'const result = validate_workflow_dependencies({workflow: myWorkflow}); console.log(result.recommendations) - Get fix suggestions',
      'const credIssues = validate_workflow_dependencies({workflow: myWorkflow}).credentials.filter(c => c.scopeIssues.length > 0) - Find credential problems'
    ],
    useCases: [
      'Pre-deployment validation to catch configuration errors',
      'Identify missing or misconfigured credentials',
      'Detect deprecated nodes that need upgrading',
      'Verify external service dependencies are properly configured',
      'Check for node version compatibility issues',
      'Audit workflows for breaking changes before migration',
      'Generate dependency reports for compliance and documentation',
      'Identify workflows that need credential updates'
    ],
    performance: 'Fast (20-100ms). Validation time depends on workflow size and node count. Repository lookups add 10-30ms. Typical workflows complete in under 50ms.',
    bestPractices: [
      'Run validation before every workflow deployment',
      'Fix all errors (severity: error) before going to production',
      'Address warnings (deprecated nodes, version conflicts) during maintenance',
      'Review info-level issues for optimization opportunities',
      'Keep node versions up to date to avoid breaking changes',
      'Document external service dependencies in workflow comments',
      'Use named credentials for better tracking and sharing',
      'Test credential changes in development environment first'
    ],
    pitfalls: [
      'Validation cannot test if credentials actually work - only checks if they are configured',
      'External service availability is not checked - only URL format validation',
      'Some node version info may be unavailable without node repository',
      'Credential sharing warnings may be false positives for intentional sharing',
      'Breaking changes detection is heuristic-based, not exhaustive',
      'Custom/community nodes may not have version information',
      'API version compatibility cannot be verified without calling the service'
    ],
    relatedTools: [
      'validate_workflow',
      'analyze_workflow_complexity',
      'n8n_validate_workflow',
      'n8n_autofix_workflow',
      'get_node_info'
    ],
    validationCategories: {
      credentials: {
        description: 'Checks if nodes have required credentials configured',
        checks: [
          'Missing credentials for nodes that require authentication',
          'Invalid or malformed credential references',
          'Credential type mismatches',
          'Credential scope issues',
          'Potential credential conflicts (same type used multiple times)'
        ],
        severities: {
          error: 'Required credentials are missing or invalid',
          warning: 'Optional credentials are not configured',
          info: 'Credential sharing detected (may be intentional)'
        }
      },
      services: {
        description: 'Validates external service dependencies and configurations',
        checks: [
          'Service URL format validation',
          'HTTP/HTTPS protocol verification',
          'Authentication requirement detection',
          'API version extraction',
          'Service endpoint configuration'
        ],
        severities: {
          error: 'Invalid service URL or missing required configuration',
          warning: 'Service configuration could be improved',
          info: 'External service dependency detected'
        }
      },
      versions: {
        description: 'Checks node version compatibility and deprecation status',
        checks: [
          'Outdated node versions',
          'Deprecated node versions',
          'Breaking changes between versions',
          'Migration path availability',
          'Version upgrade recommendations'
        ],
        severities: {
          error: 'Node version is no longer supported',
          warning: 'Node version is deprecated or has breaking changes',
          info: 'Newer version available with enhancements'
        }
      }
    },
    issueStructure: {
      type: 'Category: credential, service, version, or configuration',
      severity: 'Error (blocks deployment), Warning (should fix soon), Info (optional improvement)',
      nodeId: 'Unique identifier of the affected node',
      nodeName: 'Human-readable name of the affected node',
      message: 'Brief description of the issue',
      details: 'Additional context and technical information',
      suggestion: 'Actionable recommendation for fixing the issue',
      autoFixable: 'Boolean indicating if the issue can be automatically fixed'
    },
    summaryMetrics: {
      totalIssues: 'Count of all detected issues across all categories',
      errors: 'Count of critical issues that block deployment',
      warnings: 'Count of issues that should be addressed',
      missingCredentials: 'Number of nodes with credential configuration problems',
      deprecatedNodes: 'Number of nodes using deprecated versions',
      versionConflicts: 'Number of nodes with breaking version changes'
    },
    dependencyDetails: {
      credentials: {
        fields: 'nodeId, nodeName, nodeType, credentialType, isRequired, scopeIssues, conflicts',
        description: 'Detailed credential requirements for each node'
      },
      services: {
        fields: 'nodeId, nodeName, nodeType, serviceName, serviceUrl, requiresAuthentication, apiVersion',
        description: 'External service dependencies with connection details'
      },
      versions: {
        fields: 'nodeId, nodeName, nodeType, currentVersion, latestVersion, isDeprecated, hasBreakingChanges, migrationPath',
        description: 'Node version information and upgrade paths'
      }
    },
    recommendations: {
      description: 'Actionable suggestions prioritized by impact',
      types: [
        'Configure missing credentials (critical)',
        'Verify external service accessibility',
        'Upgrade deprecated nodes',
        'Fix errors before deployment',
        'Review version compatibility'
      ],
      prioritization: 'Errors first, then warnings, then info. Within each severity, credentials > versions > services.'
    }
  }
};
