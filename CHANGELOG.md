# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.14.12] - 2025-10-03

### Changed
- **✨ True Horizontal Mindmap Layout**: Level-based sticky notes for beautiful aesthetics
  - **OLD**: Sticky notes grouped by category (trigger, condition, etc.) → created tall vertical boxes spanning multiple levels
  - **NEW**: Sticky notes grouped by connection level → compact horizontal boxes flowing left-to-right
  - Each level gets ONE horizontal sticky note with smart summary

- **Smart Level Summaries**: AI-generated descriptions based on actual nodes
  - Level 0: "🎯 Workflow Entry" - "Receives incoming requests and initiates workflow execution"
  - Level 1+: Dynamic titles based on dominant node types (Decision Layer, External Operations, Data Transformation)
  - Cohesive 1-2 sentence summaries describing what each level accomplishes

- **Improved Aesthetics**:
  - Tighter padding (80px instead of 120px) for cleaner look
  - Compact horizontal boxes that only span their level (no multi-level spanning)
  - True mindmap appearance: Trigger → Processing → Actions → Results
  - Professional color coding by function

### Technical Details
- Replaced `createStickyNotesForCategories()` with `createStickyNotesForLevels()`
- New method `generateLevelSummary()`: Analyzes node composition and generates contextual summaries
- Level-based grouping ensures horizontal flow is visually clear

### Files Modified
- `src/services/workflow-layout-engine.ts`: Level-based sticky notes with smart summaries

## [2.14.11] - 2025-10-02

### Fixed
- **Workflow Layout**: Fixed horizontal layout by normalizing connections BEFORE layout application
  - **Root Issue**: Connection normalization was happening AFTER layout, so layout engine saw ID-based connections
  - Moved `normalizeWorkflowConnections()` to run BEFORE layout engine
  - Layout engine updated to use node **names** for all connection lookups (not IDs)
  - Workflows now flow **left-to-right** horizontally as intended
  - Trigger nodes on left, connected nodes spread right based on connection distance

### Technical Details

**Two-Part Fix:**

1. **Execution Order** (`src/mcp/handlers-n8n-manager.ts`):
   - OLD: Layout → Normalize connections (❌ layout saw ID-based connections)
   - NEW: Normalize connections → Layout (✅ layout sees name-based connections)

2. **Layout Engine** (`src/services/workflow-layout-engine.ts`):
   - `calculateNodeLevels()`: Use node names for BFS traversal and connection lookups
   - `positionNodesInLevels()`: Look up levels by node name instead of node ID
   - `buildDependencyGraph()`: Use node names as graph keys
   - `topologicalSort()`: Use node names for visit tracking

### Files Modified
- `src/mcp/handlers-n8n-manager.ts`: Move connection normalization before layout
- `src/services/workflow-layout-engine.ts`: Use node names for all connection lookups

## [2.14.10] - 2025-10-02

### Fixed
- **Workflow Creation**: Automatic connection normalization to prevent node ID vs node name errors
  - Added `normalizeWorkflowConnections()` function to automatically convert node IDs to node names in connections
  - Applies to both `n8n_create_workflow` and `n8n_update_workflow` handlers
  - Fixes validation errors like "Connection uses node ID 'webhook-trigger' but must use node name 'Chat/Email Input'"
  - Common AI mistake when generating workflows - now automatically fixed before validation
  - Prevents 30+ connection validation errors in complex workflows

### Changed
- **Workflow Validation**: Preprocessing step added before validation
  - Connections are automatically normalized to use node names instead of IDs
  - Validation errors now only appear for actual structural issues, not naming format

### Technical Details
- Modified `src/services/n8n-validation.ts`:
  - Added `normalizeWorkflowConnections()` helper function
  - Maps node IDs to names using workflow node list
  - Normalizes both connection sources and targets
- Modified `src/mcp/handlers-n8n-manager.ts`:
  - Added normalization call in `handleCreateWorkflow()` before validation
  - Added normalization call in `handleUpdateWorkflow()` before validation

## [2.14.9] - 2025-10-02

### Fixed
- **Template Layouts**: All 57 workflow templates now use horizontal layout (left-to-right flow)
  - Created `reprocess-template-layouts.ts` script to apply horizontal layout engine to existing templates
  - Templates were previously imported with vertical layouts from n8n.io
  - Now all templates display in mindmap-style horizontal format with proper grouping
  - Added `npm run rebuild:layouts` command for future template reprocessing

### Files Created
- `src/scripts/reprocess-template-layouts.ts` - Template layout reprocessing script

### Database
- Updated all 57 templates with horizontal layouts
- Database size: 12MB with 525 nodes

## [2.14.8] - 2025-10-02

### 🎉 Milestone: Phase 4 Complete!
All validation system improvements delivered: complexity analysis, dependency validation, and performance estimation.

### Added

#### Workflow Complexity Analysis (Phase 4.1)
- **WorkflowComplexityAnalyzer service** (`src/services/workflow-complexity-analyzer.ts`)
  - Multi-dimensional complexity scoring (0-100 scale)
    - Node count (30%): Workflow size impact
    - Connection complexity (30%): Branches, loops, parallel paths
    - Expression complexity (20%): Simple, complex, and nested expressions
    - Nesting depth (20%): Sub-workflow levels
  - Complexity classifications: simple (<25), moderate (25-49), complex (50-74), very complex (75-100)
  - Execution time estimation based on node types
  - Detailed breakdown: nodes, connections, expressions, sub-workflows
  - Actionable recommendations with types (warning, suggestion, best-practice) and impact levels

- **MCP Tool**: `analyze_workflow_complexity`
  - Fast analysis (10-50ms)
  - Returns complexity metrics and recommendations
  - Helps identify when to split workflows into sub-workflows
  - Estimates workflow execution time for planning

#### Dependency Validation (Phase 4.2)
- **WorkflowDependencyValidator service** (`src/services/workflow-dependency-validator.ts`)
  - **Credential dependency checking**:
    - Detects missing credentials
    - Warns about credential scope issues
    - Identifies credential conflicts (same type used by multiple nodes)
    - Validates credential references and configuration
  - **External service validation**:
    - Detects required external services
    - Validates service URL formats
    - Identifies authentication requirements
    - Extracts API versions
  - **Node version dependencies**:
    - Detects outdated node versions
    - Identifies deprecated nodes
    - Flags breaking changes between versions
    - Provides migration paths for upgrades

- **Issue categorization**:
  - Severity levels: error (blocks deployment), warning (should fix soon), info (optional)
  - Types: credential, service, version, configuration
  - Detailed suggestions with autoFixable flags

- **MCP Tool**: `validate_workflow_dependencies`
  - Fast validation (20-100ms)
  - Pre-deployment validation reports
  - Actionable recommendations
  - Comprehensive dependency breakdown

#### Performance Impact Estimation (Phase 4.3)
- **WorkflowPerformanceEstimator service** (`src/services/workflow-performance-estimator.ts`)
  - **Execution time prediction**:
    - Node-by-node execution estimates with confidence levels
    - Critical path calculation (longest execution path)
    - Parallelization analysis (time saved by parallel execution)
    - Factors: batch size, loops, API timeouts, file operations
  - **Resource usage estimation**:
    - Memory: estimated and peak usage per node
    - CPU: intensity levels (low/medium/high) and parallelizability
    - Network: bandwidth estimation and request counting
  - **Performance recommendations**:
    - Execution optimization (caching, batching, parallelization)
    - Memory optimization (streaming, smaller batches)
    - Network optimization (batch API calls, caching)
    - Architecture improvements (sub-workflows, better parallelization)
    - Priority levels: critical, high, medium, low
    - Difficulty assessment: easy, medium, hard
    - Expected improvement quantification

- **Node-specific heuristics**:
  - HTTP/API: ~1000ms (network latency)
  - Database: ~500ms (query execution)
  - AI nodes: ~3000-5000ms (LLM inference)
  - Logic nodes: ~50ms (minimal processing)
  - File operations: ~200-300ms (I/O)

- **MCP Tool**: `estimate_workflow_performance`
  - Fast estimation (30-150ms)
  - Overall performance rating: excellent/good/fair/poor
  - Bottleneck identification
  - Quick wins for easy optimizations
  - Detailed execution time breakdown

### Files Created
- `src/services/workflow-complexity-analyzer.ts` - Complexity analysis (~650 lines)
- `src/services/workflow-dependency-validator.ts` - Dependency validation (~650 lines)
- `src/services/workflow-performance-estimator.ts` - Performance estimation (~750 lines)
- `src/mcp/tool-docs/validation/analyze-workflow-complexity.ts` - Tool documentation
- `src/mcp/tool-docs/validation/validate-workflow-dependencies.ts` - Tool documentation
- `src/mcp/tool-docs/validation/estimate-workflow-performance.ts` - Tool documentation

### Enhanced
- `src/mcp/tool-docs/types.ts` - Added support for additional documentation fields
- `src/mcp/tool-docs/validation/index.ts` - Exported new validation tools

### Impact
- **Phase 4**: 100% Complete (all 3 sub-phases completed)
- **New Services**: 3 comprehensive validation services
- **New MCP Tools**: 3 validation tools for AI assistants
- **Code Volume**: ~2,050 lines of new validation logic
- **Documentation**: ~450 lines of tool documentation
- **Validation Coverage**: Complexity, dependencies, and performance now fully validated
- **AI Agent Support**: Rich validation feedback enables better workflow optimization

### Developer Experience
- Pre-deployment validation catches configuration errors
- Performance bottlenecks identified before production
- Dependency issues detected early
- Clear, actionable recommendations
- Confidence levels for estimation accuracy
- Comprehensive error reporting with severity levels

## [2.14.7] - 2025-10-02

### 🎉 Milestone: Phase 3 Complete!
All AI documentation enhancements, task template expansions, and rich metadata delivered.

### Added

#### Task Template Expansion (Phase 3.3A)
- **Expanded from 31 to 93 comprehensive task templates** (+62 new templates)
- **New template categories**:
  - Schedule Triggers (3): Interval, Cron, Business Hours
  - Loop Processing (2): Serial, Rate-limited
  - HTTP Methods (5): PUT, DELETE, Multipart, File Download, Pagination
  - Google Sheets (4): Append, Update, Lookup, Upsert
  - Workflow Control (4): Execute Workflow, Sub-workflows, Wait nodes
  - Error Handling (1): Error Trigger
  - Edit Fields (3): Add, Remove, Replace fields (modern Set node)
  - Date & Time (2): Format, Calculate
  - Binary Data (2): JSON ↔ Binary conversion
  - Item Lists (2): Split Out, Aggregate
  - Additional Databases (3): Supabase, Firebase, QuestDB
  - Additional Communication (3): Telegram, WhatsApp, Pushover

- **Node type coverage**: Expanded from 9 to 30+ node types
  - scheduleTrigger, splitInBatches, googleSheets, executeWorkflow
  - wait, dateTime, moveBinaryData, itemLists
  - supabase, firebaseFirestore, questDb, telegram, pushover

#### Workflow Creation Guides (Phase 3.2)
- **7 Complete Step-by-Step Guides** (`docs/WORKFLOW_CREATION_GUIDES.md`, 7,500+ lines)
  1. Building Your First n8n Workflow (15 min, beginner)
  2. Webhook to Database Workflow (30 min, intermediate)
  3. Scheduled Data Sync Workflow (45 min, intermediate)
  4. API Integration Workflow (40 min, intermediate)
  5. AI Automation Workflow (50 min, advanced)
  6. Multi-Step Approval Workflow (45 min, advanced)
  7. Error Handling and Monitoring (40 min, advanced)

- **4 Node Selection Decision Trees** (`docs/NODE_SELECTION_DECISION_TREES.md`, 1,400+ lines)
  - Trigger Node Selection (20+ trigger types)
  - Data Transformation Node Selection
  - Communication Node Selection
  - Storage Node Selection

- **Common Workflow Mistakes** (`docs/COMMON_WORKFLOW_MISTAKES.md`, 700+ lines)
  - 10 major categories with examples
  - Node connection mistakes
  - Missing error handling
  - Inefficient data transformations
  - Security issues
  - Performance anti-patterns
  - Expression errors
  - Credential management
  - Testing and validation
  - Workflow organization
  - Node-specific mistakes

#### Template Validation (Phase 3.3B)
- **Template validation script** (`scripts/validate-task-templates.ts`)
  - Validates 93 templates for structural correctness
  - Checks required fields, node types, configuration objects
  - Validates expression syntax and common typos
  - Result: ✅ 0 errors, 2 warnings (LangChain nodes), 23 info messages

#### Rich Metadata System (Phase 3.3C)
- **Enhanced TaskTemplate interface** with metadata fields:
  - `difficulty`: beginner | intermediate | advanced
  - `category`: Primary category from existing taxonomy
  - `subcategory`: More specific grouping
  - `tags`: Searchable keywords
  - `useCases`: Real-world scenarios (3 per template)
  - `prerequisites`: Required credentials/setup
  - `relatedTemplates`: Suggested next templates (5 per template)
  - `estimatedTime`: Configuration time estimate
  - `version`: Template version tracking

- **Metadata generation script** (`scripts/add-template-metadata.ts`)
  - Automatically generates metadata for all 93 templates
  - Infers difficulty from configuration complexity
  - Extracts tags from descriptions and node types
  - Identifies prerequisites from node types
  - Suggests related templates from categories

- **Metadata statistics**:
  - Beginner: 24 templates
  - Intermediate: 59 templates
  - Advanced: 10 templates
  - 19 categories with proper distribution
  - All 93 templates have complete metadata

- **New TaskTemplates methods**:
  - `getTemplateWithMetadata(task)`: Returns template with rich metadata
  - `getAllTemplatesWithMetadata()`: Returns all templates with metadata
  - `searchByMetadata(options)`: Search by difficulty, category, or tag
  - `getTemplatesByDifficulty()`: Group templates by skill level

### Files Created
- `scripts/validate-task-templates.ts` - Template validation
- `scripts/add-template-metadata.ts` - Metadata generation
- `scripts/test-template-metadata.ts` - Metadata integration tests
- `data/template-metadata.json` - Generated metadata (93 templates)
- `docs/WORKFLOW_CREATION_GUIDES.md` - 7 complete guides
- `docs/NODE_SELECTION_DECISION_TREES.md` - 4 decision trees
- `docs/COMMON_WORKFLOW_MISTAKES.md` - Mistake documentation

### Enhanced
- `src/services/task-templates.ts` - Expanded from 1,747 to 4,220 lines
  - 93 comprehensive templates (was 31)
  - Rich metadata support
  - Enhanced searchability
  - Metadata loading and caching

### Impact
- **Phase 3**: 100% Complete (all 3 sub-phases completed)
- **Template Library**: 93 templates (200% increase)
- **Node Coverage**: 30+ node types (233% increase)
- **Documentation**: 9,600+ lines of guides and documentation
- **Searchability**: Templates now searchable by difficulty, category, and tags
- **AI Agent Support**: Rich metadata enables smarter template selection

## [2.14.6] - 2025-10-02

### 🎉 Milestone: Phase 2 Complete!
All priority node templates, multi-step patterns, and documentation delivered.

### Added
- **51 Priority Node Templates** for common automation patterns:
  - HTTP Request: 10 templates (GET, POST, PUT, DELETE, Auth, Retry, Error Handling)
  - Code Node: 10 templates (Transform, Filter, Aggregate, Sort, Group, Deduplicate)
  - Set Node: 5 templates (Extract, Timestamp, Combine, Convert, Normalize)
  - IF Node: 5 templates (Value Check, AND/OR Logic, Exists, Regex)
  - Webhook: 5 templates (POST, GET, Custom Response, Auth, File Upload)
  - Switch: 3 templates (Route by Status, Priority, Type)
  - Loop: 3 templates (Serial, Batch, Rate-Limited)
  - Merge: 5 templates (Combine, Join, Enrich, Append, Multiplex)
  - Filter/Sort/Limit: 5 templates (Filter, Deduplicate, Sort, Limit)

- **6 Multi-Step Automation Patterns** for end-to-end workflows:
  - Fetch-Transform-Store (5 nodes): ETL processes, data synchronization, scheduled imports
  - Webhook-Process-Notify (8 nodes): Real-time event processing with multi-channel notifications
  - Schedule-Batch-Report (7 nodes): Batch processing with rate limiting and reporting
  - Form-Validate-Route (8 nodes): Form submission handling with conditional routing
  - Fetch-Enrich-Distribute (8 nodes): Data enrichment from multiple sources with parallel distribution
  - Monitor-Alert-Remediate (10 nodes): Service health monitoring with automatic remediation

- **Template Usage Guide** (`docs/TEMPLATE_USAGE_GUIDE.md`)
  - How to find and apply templates
  - Customization patterns and examples
  - Authentication configuration
  - Common modifications (error handling, retry, logging)
  - Best practices and troubleshooting
  - Complete GitHub API example

- **Multi-Step Patterns Guide** (`docs/MULTI_STEP_PATTERNS_GUIDE.md`)
  - Detailed pattern descriptions and use cases
  - Node-by-node breakdown of each pattern
  - Customization strategies for each pattern
  - Real-world implementation examples
  - Pattern comparison table
  - Best practices for multi-node workflows

### Scripts
- `scripts/generate-templates.ts` - Priority node template definitions
- `scripts/import-priority-templates.ts` - Priority templates database import
- `scripts/import-multi-step-patterns.ts` - Multi-step patterns database import

### Impact
- **Phase 2**: 100% Complete (all 3 sub-phases, 12 hours invested)
- **Template Library**: 57 total templates (51 single-node + 6 multi-step patterns)
- **Coverage**: Templates for 9 most-used node types + 6 common workflow patterns
- **Documentation**: Two comprehensive guides with examples and best practices

### Database
- 51 single-node templates imported into `data/nodes.db`
- 6 multi-step patterns imported into `data/nodes.db`
- Tagged for easy search: http, api, code, transform, webhook, pattern, etc.
- Complexity levels: simple (31), moderate (20), advanced (6)

## [2.14.5] - 2025-10-01

### 🎉 Milestone: Phase 1 Complete!
All 14 core workflow validation and creation features delivered.

### Added
- **AI Expression Helpers Validator** (217 lines, 8 validation checks)
  - Validates `$fromAI()` usage: empty node names, deep nesting, array access
  - Checks AI response parsing patterns: hardcoded indexes, direct API paths
  - Validates JSON mode configurations: prompt instructions, temperature, output parser
  - Integrated into `enhanced-config-validator.ts` (runs for all nodes)

- **Static Data Validation** (83 lines, 5 validation checks)
  - Structure validation (must be object)
  - Circular reference detection
  - Size warnings (>1MB)
  - Sensitive information detection (password, secret, apiKey, token, credential)
  - Depth warnings (>10 levels)

- **Pin Data Validation** (148 lines, 7 validation checks)
  - Structure validation (must be object with array values)
  - Node existence check (pinned nodes must exist in workflow)
  - Entry structure validation (must have json property)
  - Size warnings (>500KB per node)
  - Over-reliance warnings (>50% of nodes pinned)
  - Empty pinData warnings
  - Stale data suggestions (for nodes with operation/resource changes)

- **Error Handling Validation** (224 lines)
  - **Error Trigger Validation** (88 lines)
    - Detects disconnected Error Trigger nodes
    - Warns about Error Triggers not receiving error inputs
    - Validates Error Triggers only receive error connections
    - Suggests Error Trigger for workflows with 3+ error outputs
    - Warns about multiple Error Trigger nodes
  - **Error Propagation Analysis** (120 lines)
    - Traces error chains through workflow
    - Warns about complex error chains (3+ nodes)
    - Detects orphaned error handler nodes
    - Analyzes error coverage across workflow
    - Identifies dead-end error paths
  - Added `traceErrorChain()` helper method (16 lines)

- **Template Coverage Analysis Tool** (302 lines)
  - Analyzes all 525 nodes for template coverage
  - Identifies nodes with 0 templates
  - Identifies nodes with <3 templates
  - Priority list for template creation
  - Generates 3 report formats: TXT, CSV, Markdown
  - Reports saved to `reports/` directory

### Enhanced
- **AI Node Coverage** (Phase 3.1)
  - Expanded from 266 to 345 AI-friendly nodes (+79 nodes, +29.7%)
  - LangChain coverage: 100% (was 22.3%)
  - Overall coverage: 65.71% (was 50.67%)
  - Enhanced `detectAIToolCapability()` in `property-extractor.ts`

- **Workflow Validator**
  - Added `checkErrorTriggerUsage()` method
  - Added `analyzeErrorPropagation()` method
  - Integrated error handling validation into main flow

### Testing
- **test-static-pin-data.ts** (357 lines, 15 test cases)
  - Tests static data validation (5 tests)
  - Tests pin data validation (7 tests)
  - Tests combined validation (3 tests)

- **test-error-handling-validation.ts** (336 lines, 10 test cases)
  - Tests Error Trigger validation (5 tests)
  - Tests error propagation analysis (5 tests)

- **analyze-node-template-coverage.ts** (302 lines)
  - Comprehensive template coverage analysis
  - Priority node identification

### Documentation
- Updated Tasks.MD with Phase 1 completion
- Added executive summary with all metrics
- Added major files summary
- Updated CHANGELOG.md

### Impact
- **Phase 1**: 100% Complete (14/14 tasks, 54 hours, 5,164+ lines)
- **Phase 2**: Core Complete (2.1 + 2.2A done, 21 hours)
- **Phase 3**: In Progress (3.1 complete)
- **Total Lines Added**: 5,164+ production code + 13 templates
- **Total Time**: 75+ hours invested

### Metrics
- **525 nodes** fully supported with validation
- **345 nodes** (65.71%) marked as AI-friendly
- **1,903 templates** in database
- **55 MCP tools** for workflow management
- **4 validation profiles** (minimal, runtime, ai-friendly, strict)
- **Test Coverage**: 90%+ across core modules

## [2.14.4] - 2025-09-30

### Added
- **Workflow Cleanup Operations**: Two new operations for `n8n_update_partial_workflow`
  - `cleanStaleConnections`: Automatically removes connections referencing non-existent nodes
  - `replaceConnections`: Replace entire connections object in a single operation
- **Graceful Error Handling**: Enhanced `removeConnection` with `ignoreErrors` flag
- **Best-Effort Mode**: New `continueOnError` mode for `WorkflowDiffRequest`
  - Apply valid operations even if some fail
  - Returns detailed results with `applied` and `failed` operation indices
  - Maintains atomic mode as default for safety

### Enhanced
- Tool documentation for workflow cleanup scenarios
- Type system with new operation interfaces
- 15 new tests covering all new features

### Impact
- Reduces broken workflow fix time from 10-15 minutes to 30 seconds
- Token efficiency: `cleanStaleConnections` is 1 operation vs 10+ manual operations
- 100% backwards compatibility maintained

## [2.14.3] - 2025-09-30

### Added
- Incremental template updates with `npm run fetch:templates:update`
- Smart filtering for new templates (5-10 min vs 30-40 min full rebuild)
- 48 new templates (2,598 → 2,646 total)

### Fixed
- Template metadata generation: Updated to `gpt-4o-mini-2025-08-07` model
- Removed unsupported `temperature` parameter from OpenAI Batch API
- Template sanitization: Added Airtable PAT and GitHub token detection
- Sanitized 24 templates removing API tokens

### Updated
- n8n: 1.112.3 → 1.113.3
- n8n-core: 1.111.0 → 1.112.1
- n8n-workflow: 1.109.0 → 1.110.0
- @n8n/n8n-nodes-langchain: 1.111.1 → 1.112.2
- Node database rebuilt with 536 nodes from n8n v1.113.3

## [2.14.2] - 2025-09-29

### Fixed
- Validation false positives for Google Drive nodes with 'fileFolder' resource
  - Added node type normalization to handle both `n8n-nodes-base.` and `nodes-base.` prefixes correctly
  - Fixed resource validation to properly recognize all valid resource types
  - Default operations are now properly applied when not specified
  - Property visibility is now correctly checked with defaults applied
- Code node validation incorrectly flagging valid n8n expressions as syntax errors
  - Removed overly aggressive regex pattern `/\)\s*\)\s*{/` that flagged valid expressions
  - Valid patterns like `$('NodeName').first().json` are now correctly recognized
  - Function chaining and method chaining no longer trigger false positives
- Enhanced error handling in repository methods based on code review feedback
  - Added try-catch blocks to `getNodePropertyDefaults` and `getDefaultOperationForResource`
  - Validates data structures before accessing to prevent crashes with malformed node data
  - Returns safe defaults on errors to ensure validation continues

### Added
- Comprehensive test coverage for validation fixes in `tests/unit/services/validation-fixes.test.ts`
- New repository methods for better default value handling:
  - `getNodePropertyDefaults()` - retrieves default values for node properties
  - `getDefaultOperationForResource()` - gets default operation for a specific resource

### Changed
- Enhanced `filterPropertiesByMode` to return both filtered properties and config with defaults applied
- Improved node type validation to accept both valid prefix formats

## [2.14.1] - 2025-09-26

### Changed
- **BREAKING**: Refactored telemetry system with major architectural improvements
  - Split 636-line TelemetryManager into 7 focused modules (event-tracker, batch-processor, event-validator, rate-limiter, circuit-breaker, workflow-sanitizer, config-manager)
  - Changed TelemetryManager constructor to private, use `getInstance()` method now
  - Implemented lazy initialization pattern to avoid early singleton creation

### Added
- Security & Privacy enhancements for telemetry:
  - Comprehensive input validation with Zod schemas
  - Enhanced sanitization of sensitive data (URLs, API keys, emails)
  - Expanded sensitive key detection patterns (25+ patterns)
  - Row Level Security on Supabase backend
  - Data deletion contact info (romuald@n8n-mcp.com)
- Performance & Reliability improvements:
  - Sliding window rate limiter (100 events/minute)
  - Circuit breaker pattern for network failures
  - Dead letter queue for failed events
  - Exponential backoff with jitter for retries
  - Performance monitoring with overhead tracking (<5%)
  - Memory-safe array limits in rate limiter
- Comprehensive test coverage enhancements:
  - Added 662 lines of new telemetry tests
  - Enhanced config-manager tests with 17 new edge cases
  - Enhanced workflow-sanitizer tests with 19 new edge cases
  - Improved coverage from 63% to 91% for telemetry module
  - Branch coverage improved from 69% to 87%

### Fixed
- TypeScript lint errors in telemetry test files
  - Corrected variable name conflicts in integration tests
  - Fixed process.exit mock implementation in batch-processor tests
  - Fixed tuple type annotations for workflow node positions
  - Resolved MockInstance type import issues
- Test failures in CI pipeline
  - Fixed test timeouts caused by improper fake timer usage
  - Resolved Timer.unref() compatibility issues
  - Fixed event validator filtering standalone 'key' property
  - Corrected batch processor circuit breaker behavior
- TypeScript error in telemetry test preventing CI build
- Added @supabase/supabase-js to Docker builder stage and runtime dependencies

## [2.14.0] - 2025-09-26

### Added
- Anonymous telemetry system with Supabase integration to understand usage patterns
  - Tracks active users with deterministic anonymous IDs
  - Records MCP tool usage frequency and error rates
  - Captures sanitized workflow structures on successful validation
  - Monitors common error patterns for improvement insights
  - Zero-configuration design with opt-out support via N8N_MCP_TELEMETRY_DISABLED environment variable

- Enhanced telemetry tracking methods:
  - `trackSearchQuery` - Records search patterns and result counts
  - `trackValidationDetails` - Captures validation errors and warnings
  - `trackToolSequence` - Tracks AI agent tool usage sequences
  - `trackNodeConfiguration` - Records common node configuration patterns
  - `trackPerformanceMetric` - Monitors operation performance

- Privacy-focused workflow sanitization:
  - Removes all sensitive data (URLs, API keys, credentials)
  - Generates workflow hashes for deduplication
  - Preserves only structural information

- Comprehensive test coverage for telemetry components (91%+ coverage)

### Fixed
- Fixed TypeErrors in `get_node_info`, `get_node_essentials`, and `get_node_documentation` tools that were affecting 50% of calls
- Added null safety checks for undefined node properties
- Fixed multi-process telemetry issues with immediate flush strategy
- Resolved RLS policy and permission issues with Supabase

### Changed
- Updated Docker configuration to include Supabase client for telemetry support
- Enhanced workflow validation tools to track validated workflows
- Improved error handling with proper null coalescing operators

### Documentation
- Added PRIVACY.md with comprehensive privacy policy
- Added telemetry configuration instructions to README
- Updated CLAUDE.md with telemetry system architecture

## Previous Versions

For changes in previous versions, please refer to the git history and release notes.