import { Workflow, WorkflowNode } from '../types/n8n-api';
import { NodeRepository } from '../database/node-repository';

/**
 * Represents a credential dependency issue
 */
export interface CredentialDependency {
  nodeId: string;
  nodeName: string;
  nodeType: string;
  credentialType: string;
  isRequired: boolean;
  scopeIssues?: string[];
  conflicts?: string[];
}

/**
 * Represents an external service dependency
 */
export interface ServiceDependency {
  nodeId: string;
  nodeName: string;
  nodeType: string;
  serviceName: string;
  serviceUrl?: string;
  requiresAuthentication: boolean;
  apiVersion?: string;
  availabilityChecks?: {
    endpoint?: string;
    expectedStatus?: number;
  };
}

/**
 * Represents a node version dependency issue
 */
export interface VersionDependency {
  nodeId: string;
  nodeName: string;
  nodeType: string;
  currentVersion: number;
  latestVersion?: number;
  isDeprecated: boolean;
  hasBreakingChanges: boolean;
  migrationPath?: string;
  deprecationWarning?: string;
}

/**
 * Represents a dependency validation issue
 */
export interface DependencyIssue {
  type: 'credential' | 'service' | 'version' | 'configuration';
  severity: 'error' | 'warning' | 'info';
  nodeId: string;
  nodeName: string;
  message: string;
  details?: string;
  suggestion?: string;
  autoFixable?: boolean;
}

/**
 * Result of dependency validation
 */
export interface DependencyValidationResult {
  valid: boolean;
  issues: DependencyIssue[];
  credentials: CredentialDependency[];
  services: ServiceDependency[];
  versions: VersionDependency[];
  summary: {
    totalIssues: number;
    errors: number;
    warnings: number;
    missingCredentials: number;
    deprecatedNodes: number;
    versionConflicts: number;
  };
  recommendations: string[];
}

/**
 * Service for validating workflow dependencies including credentials,
 * external services, and node versions
 */
export class WorkflowDependencyValidator {
  private nodeRepository?: NodeRepository;

  constructor(nodeRepository?: NodeRepository) {
    this.nodeRepository = nodeRepository;
  }

  /**
   * Validate all dependencies in a workflow
   */
  async validateDependencies(workflow: Workflow): Promise<DependencyValidationResult> {
    const issues: DependencyIssue[] = [];

    // Check credential dependencies
    const credentialDeps = await this.checkCredentialDependencies(workflow);
    issues.push(...this.convertCredentialIssuesToIssues(credentialDeps));

    // Check service dependencies
    const serviceDeps = await this.checkServiceDependencies(workflow);
    issues.push(...this.convertServiceIssuesToIssues(serviceDeps));

    // Check version dependencies
    const versionDeps = await this.checkVersionDependencies(workflow);
    issues.push(...this.convertVersionIssuesToIssues(versionDeps));

    // Generate summary
    const summary = this.generateSummary(issues, credentialDeps, versionDeps);

    // Generate recommendations
    const recommendations = this.generateRecommendations(issues, credentialDeps, serviceDeps, versionDeps);

    return {
      valid: issues.filter(i => i.severity === 'error').length === 0,
      issues,
      credentials: credentialDeps,
      services: serviceDeps,
      versions: versionDeps,
      summary,
      recommendations
    };
  }

  /**
   * Check credential dependencies for all nodes in workflow
   */
  private async checkCredentialDependencies(workflow: Workflow): Promise<CredentialDependency[]> {
    const dependencies: CredentialDependency[] = [];

    for (const node of workflow.nodes) {
      const credentialDep = await this.checkNodeCredentials(node);
      if (credentialDep) {
        dependencies.push(credentialDep);
      }
    }

    // Check for credential conflicts (same credential type used with different configs)
    this.detectCredentialConflicts(dependencies);

    return dependencies;
  }

  /**
   * Check if a node requires credentials and validate them
   */
  private async checkNodeCredentials(node: WorkflowNode): Promise<CredentialDependency | null> {
    // Get credential requirements from node parameters
    const credentials = node.credentials;
    if (!credentials || Object.keys(credentials).length === 0) {
      // Check if node type requires credentials but none are configured
      if (this.nodeRepository) {
        const nodeInfo = this.nodeRepository.getNodeByType(node.type);
        if (nodeInfo?.credentials && nodeInfo.credentials.length > 0) {
          // Node requires credentials but none are configured
          return {
            nodeId: node.id,
            nodeName: node.name,
            nodeType: node.type,
            credentialType: nodeInfo.credentials[0].name,
            isRequired: nodeInfo.credentials[0].required ?? true,
            scopeIssues: ['No credentials configured for node that requires authentication']
          };
        }
      }
      return null;
    }

    // Get the first credential (most nodes only have one)
    const credentialType = Object.keys(credentials)[0];
    const credential = credentials[credentialType];

    const dependency: CredentialDependency = {
      nodeId: node.id,
      nodeName: node.name,
      nodeType: node.type,
      credentialType,
      isRequired: true,
      scopeIssues: [],
      conflicts: []
    };

    // Check for scope issues
    if (this.nodeRepository) {
      const nodeInfo = this.nodeRepository.getNodeByType(node.type);
      const credInfo = nodeInfo?.credentials?.find((c: any) => c.name === credentialType);

      if (credInfo) {
        dependency.isRequired = credInfo.required ?? true;

        // Check if credential is configured but might have scope issues
        if (!credential || !(credential as any).id) {
          dependency.scopeIssues?.push('Credential reference is missing or invalid');
        }
      }
    }

    return dependency;
  }

  /**
   * Detect conflicts between credential configurations
   */
  private detectCredentialConflicts(dependencies: CredentialDependency[]): void {
    const credentialMap = new Map<string, CredentialDependency[]>();

    // Group by credential type
    for (const dep of dependencies) {
      const existing = credentialMap.get(dep.credentialType) || [];
      existing.push(dep);
      credentialMap.set(dep.credentialType, existing);
    }

    // Check for potential conflicts (same type used by different nodes)
    for (const [credType, deps] of credentialMap) {
      if (deps.length > 1) {
        // Multiple nodes using same credential type - might be intentional but worth noting
        const nodeNames = deps.map(d => d.nodeName).join(', ');
        for (const dep of deps) {
          dep.conflicts = dep.conflicts || [];
          dep.conflicts.push(
            `Credential type '${credType}' is used by multiple nodes: ${nodeNames}. Ensure they share the same credential instance if intended.`
          );
        }
      }
    }
  }

  /**
   * Check external service dependencies
   */
  private async checkServiceDependencies(workflow: Workflow): Promise<ServiceDependency[]> {
    const dependencies: ServiceDependency[] = [];

    for (const node of workflow.nodes) {
      const serviceDep = await this.detectServiceDependency(node);
      if (serviceDep) {
        dependencies.push(serviceDep);
      }
    }

    return dependencies;
  }

  /**
   * Detect if a node depends on an external service
   */
  private async detectServiceDependency(node: WorkflowNode): Promise<ServiceDependency | null> {
    const serviceNodeTypes = [
      'n8n-nodes-base.httpRequest',
      'n8n-nodes-base.webhook',
      '@n8n/n8n-nodes-langchain.agent',
      '@n8n/n8n-nodes-langchain.chainLlm',
      '@n8n/n8n-nodes-langchain.openAi'
    ];

    // Check if node is a known service node
    const isServiceNode = serviceNodeTypes.some(type =>
      node.type === type || node.type.includes('Api') || node.type.includes('HTTP')
    );

    if (!isServiceNode && !this.isExternalServiceNode(node)) {
      return null;
    }

    const dependency: ServiceDependency = {
      nodeId: node.id,
      nodeName: node.name,
      nodeType: node.type,
      serviceName: this.extractServiceName(node),
      requiresAuthentication: !!node.credentials && Object.keys(node.credentials).length > 0
    };

    // Extract service URL if available
    if (node.parameters) {
      dependency.serviceUrl = this.extractServiceUrl(node.parameters);
      dependency.apiVersion = this.extractApiVersion(node.parameters);
    }

    return dependency;
  }

  /**
   * Check if node type indicates external service dependency
   */
  private isExternalServiceNode(node: WorkflowNode): boolean {
    const servicePatterns = [
      /api/i,
      /http/i,
      /webhook/i,
      /database/i,
      /sql/i,
      /mongo/i,
      /redis/i,
      /elasticsearch/i,
      /aws/i,
      /google/i,
      /azure/i,
      /slack/i,
      /discord/i,
      /telegram/i
    ];

    return servicePatterns.some(pattern => pattern.test(node.type) || pattern.test(node.name));
  }

  /**
   * Extract service name from node
   */
  private extractServiceName(node: WorkflowNode): string {
    // Try to extract from node type
    const parts = node.type.split('.');
    if (parts.length > 1) {
      return parts[parts.length - 1];
    }

    // Use node type as fallback
    return node.type;
  }

  /**
   * Extract service URL from node parameters
   */
  private extractServiceUrl(parameters: Record<string, any>): string | undefined {
    const urlFields = ['url', 'baseUrl', 'host', 'endpoint', 'uri'];

    for (const field of urlFields) {
      if (parameters[field] && typeof parameters[field] === 'string') {
        return parameters[field];
      }
    }

    return undefined;
  }

  /**
   * Extract API version from node parameters
   */
  private extractApiVersion(parameters: Record<string, any>): string | undefined {
    const versionFields = ['apiVersion', 'version', 'api_version'];

    for (const field of versionFields) {
      if (parameters[field]) {
        return String(parameters[field]);
      }
    }

    return undefined;
  }

  /**
   * Check node version dependencies
   */
  private async checkVersionDependencies(workflow: Workflow): Promise<VersionDependency[]> {
    const dependencies: VersionDependency[] = [];

    if (!this.nodeRepository) {
      return dependencies; // Cannot check versions without node repository
    }

    for (const node of workflow.nodes) {
      const versionDep = await this.checkNodeVersion(node);
      if (versionDep) {
        dependencies.push(versionDep);
      }
    }

    return dependencies;
  }

  /**
   * Check if node has version issues
   */
  private async checkNodeVersion(node: WorkflowNode): Promise<VersionDependency | null> {
    if (!this.nodeRepository) {
      return null;
    }

    try {
      const nodeInfo = this.nodeRepository.getNodeByType(node.type);
      if (!nodeInfo) {
        return null; // Node type not found in database
      }

      const currentVersion = node.typeVersion || 1;
      const latestVersion = nodeInfo.version;

      const dependency: VersionDependency = {
        nodeId: node.id,
        nodeName: node.name,
        nodeType: node.type,
        currentVersion,
        latestVersion,
        isDeprecated: false,
        hasBreakingChanges: false
      };

      // Check if using outdated version
      if (latestVersion && currentVersion < latestVersion) {
        dependency.hasBreakingChanges = this.hasBreakingChangesBetweenVersions(
          currentVersion,
          latestVersion
        );

        if (dependency.hasBreakingChanges) {
          dependency.migrationPath = `Upgrade from v${currentVersion} to v${latestVersion} requires parameter changes. Review node documentation for migration guide.`;
        }
      }

      // Check for deprecation (typically version 1 nodes that have been updated)
      if (currentVersion === 1 && latestVersion && latestVersion > 2) {
        dependency.isDeprecated = true;
        dependency.deprecationWarning = `Node is using v${currentVersion} which is deprecated. Latest version is v${latestVersion}. Consider upgrading soon.`;
      }

      // Only return if there are issues
      if (dependency.isDeprecated || dependency.hasBreakingChanges ||
          (currentVersion < (latestVersion || currentVersion))) {
        return dependency;
      }

      return null;
    } catch (error) {
      return null;
    }
  }

  /**
   * Determine if there are breaking changes between versions
   */
  private hasBreakingChangesBetweenVersions(from: number, to: number): boolean {
    // Major version changes (1 -> 2, 2 -> 3) typically have breaking changes
    // Minor version changes within same major typically don't
    const versionDiff = to - from;

    // If difference is 1, it's likely a major version change with breaking changes
    // If difference is more than 1, definitely has breaking changes
    return versionDiff >= 1;
  }

  /**
   * Convert credential dependencies to issues
   */
  private convertCredentialIssuesToIssues(deps: CredentialDependency[]): DependencyIssue[] {
    const issues: DependencyIssue[] = [];

    for (const dep of deps) {
      // Check for missing credentials
      if (dep.scopeIssues && dep.scopeIssues.length > 0) {
        for (const issue of dep.scopeIssues) {
          issues.push({
            type: 'credential',
            severity: dep.isRequired ? 'error' : 'warning',
            nodeId: dep.nodeId,
            nodeName: dep.nodeName,
            message: `Credential issue in ${dep.nodeName}`,
            details: issue,
            suggestion: `Configure ${dep.credentialType} credentials for node ${dep.nodeName}`,
            autoFixable: false
          });
        }
      }

      // Check for credential conflicts
      if (dep.conflicts && dep.conflicts.length > 0) {
        for (const conflict of dep.conflicts) {
          issues.push({
            type: 'credential',
            severity: 'info',
            nodeId: dep.nodeId,
            nodeName: dep.nodeName,
            message: `Credential sharing detected`,
            details: conflict,
            suggestion: 'Verify that shared credentials are intentional',
            autoFixable: false
          });
        }
      }
    }

    return issues;
  }

  /**
   * Convert service dependencies to issues
   */
  private convertServiceIssuesToIssues(deps: ServiceDependency[]): DependencyIssue[] {
    const issues: DependencyIssue[] = [];

    for (const dep of deps) {
      // Warn about external service dependencies
      if (dep.serviceUrl) {
        // Check if URL is a valid format
        if (!this.isValidUrl(dep.serviceUrl)) {
          issues.push({
            type: 'service',
            severity: 'error',
            nodeId: dep.nodeId,
            nodeName: dep.nodeName,
            message: `Invalid service URL in ${dep.nodeName}`,
            details: `URL '${dep.serviceUrl}' is not valid`,
            suggestion: 'Provide a valid HTTP/HTTPS URL',
            autoFixable: false
          });
        } else if (dep.requiresAuthentication && !dep.serviceUrl.includes('localhost')) {
          // Info about authenticated external service
          issues.push({
            type: 'service',
            severity: 'info',
            nodeId: dep.nodeId,
            nodeName: dep.nodeName,
            message: `External service dependency: ${dep.serviceName}`,
            details: `Node ${dep.nodeName} connects to ${dep.serviceUrl}`,
            suggestion: 'Ensure service is accessible and credentials are valid',
            autoFixable: false
          });
        }
      }
    }

    return issues;
  }

  /**
   * Convert version dependencies to issues
   */
  private convertVersionIssuesToIssues(deps: VersionDependency[]): DependencyIssue[] {
    const issues: DependencyIssue[] = [];

    for (const dep of deps) {
      if (dep.isDeprecated) {
        issues.push({
          type: 'version',
          severity: 'warning',
          nodeId: dep.nodeId,
          nodeName: dep.nodeName,
          message: `Deprecated node version in ${dep.nodeName}`,
          details: dep.deprecationWarning || `Node is using deprecated version ${dep.currentVersion}`,
          suggestion: `Upgrade to latest version (v${dep.latestVersion})`,
          autoFixable: !dep.hasBreakingChanges
        });
      } else if (dep.hasBreakingChanges) {
        issues.push({
          type: 'version',
          severity: 'warning',
          nodeId: dep.nodeId,
          nodeName: dep.nodeName,
          message: `Node version needs update`,
          details: `${dep.nodeName} is using v${dep.currentVersion}, latest is v${dep.latestVersion}`,
          suggestion: dep.migrationPath || 'Review documentation for upgrade path',
          autoFixable: false
        });
      } else if (dep.latestVersion && dep.currentVersion < dep.latestVersion) {
        issues.push({
          type: 'version',
          severity: 'info',
          nodeId: dep.nodeId,
          nodeName: dep.nodeName,
          message: `Newer version available for ${dep.nodeName}`,
          details: `Current: v${dep.currentVersion}, Latest: v${dep.latestVersion}`,
          suggestion: 'Consider upgrading to latest version for new features and fixes',
          autoFixable: true
        });
      }
    }

    return issues;
  }

  /**
   * Generate summary of validation results
   */
  private generateSummary(
    issues: DependencyIssue[],
    credentialDeps: CredentialDependency[],
    versionDeps: VersionDependency[]
  ): DependencyValidationResult['summary'] {
    return {
      totalIssues: issues.length,
      errors: issues.filter(i => i.severity === 'error').length,
      warnings: issues.filter(i => i.severity === 'warning').length,
      missingCredentials: credentialDeps.filter(d =>
        d.scopeIssues && d.scopeIssues.length > 0
      ).length,
      deprecatedNodes: versionDeps.filter(d => d.isDeprecated).length,
      versionConflicts: versionDeps.filter(d => d.hasBreakingChanges).length
    };
  }

  /**
   * Generate actionable recommendations
   */
  private generateRecommendations(
    issues: DependencyIssue[],
    credentialDeps: CredentialDependency[],
    serviceDeps: ServiceDependency[],
    versionDeps: VersionDependency[]
  ): string[] {
    const recommendations: string[] = [];

    // Credential recommendations
    const missingCreds = credentialDeps.filter(d => d.scopeIssues && d.scopeIssues.length > 0);
    if (missingCreds.length > 0) {
      recommendations.push(
        `Configure missing credentials for ${missingCreds.length} node(s): ${missingCreds.map(d => d.nodeName).join(', ')}`
      );
    }

    // Service recommendations
    const externalServices = serviceDeps.filter(d => d.serviceUrl && !d.serviceUrl.includes('localhost'));
    if (externalServices.length > 0) {
      recommendations.push(
        `Workflow depends on ${externalServices.length} external service(s). Ensure they are accessible before deployment.`
      );
    }

    // Version recommendations
    const outdatedNodes = versionDeps.filter(d =>
      d.latestVersion && d.currentVersion < d.latestVersion
    );
    if (outdatedNodes.length > 0) {
      recommendations.push(
        `${outdatedNodes.length} node(s) are using outdated versions. Consider upgrading: ${outdatedNodes.map(d => `${d.nodeName} (v${d.currentVersion} -> v${d.latestVersion})`).join(', ')}`
      );
    }

    const deprecatedNodes = versionDeps.filter(d => d.isDeprecated);
    if (deprecatedNodes.length > 0) {
      recommendations.push(
        `${deprecatedNodes.length} deprecated node(s) should be upgraded: ${deprecatedNodes.map(d => d.nodeName).join(', ')}`
      );
    }

    // Error recommendations
    const errors = issues.filter(i => i.severity === 'error');
    if (errors.length > 0) {
      recommendations.push(
        `Fix ${errors.length} critical error(s) before deploying workflow`
      );
    }

    // General recommendations
    if (recommendations.length === 0) {
      recommendations.push('All dependencies are properly configured. Workflow is ready for deployment.');
    }

    return recommendations;
  }

  /**
   * Validate if string is a valid URL
   */
  private isValidUrl(url: string): boolean {
    try {
      new URL(url);
      return true;
    } catch {
      return false;
    }
  }
}
