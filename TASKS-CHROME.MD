# Chrome Extension for n8n Workflow Creation - Implementation Plan

**Project Goal**: Create a Chrome extension that allows users to visually create n8n workflows directly in the browser using AI assistance and the n8n-MCP server deployed at https://mcp.fast-n8n.com/mcp.

**Repository**: This will be implemented in a DIFFERENT REPOSITORY (not n8crwlr).

---

## 1. AI Model Strategy - Hybrid Approach (RECOMMENDED)

### Primary Model: Chrome Built-in AI (Gemini Nano)
- **Cost**: FREE (included in Chrome)
- **Speed**: Extremely fast (local on-device)
- **Privacy**: Complete (no data leaves device)
- **Use Cases**:
  - Simple workflow generation
  - Node suggestions
  - Basic configuration
  - UI interactions
- **Limitations**:
  - Tools only (no resources/prompts yet)
  - Experimental (Chrome 138+ with flags)
  - Limited context window
  - Quality lower than cloud models

### Secondary Model: Gemini 2.5 Pro API (Cloud)
- **Cost**: $0.075 per 1M input tokens, $0.30 per 1M output tokens
- **Speed**: Fast (cloud API)
- **Privacy**: Data sent to Google
- **Use Cases**:
  - Complex workflows (10+ nodes)
  - Advanced validation
  - Natural language to workflow conversion
  - MCP tool orchestration
- **Advantages**:
  - Native MCP support in Gemini SDK
  - Larger context window (2M tokens)
  - Better reasoning quality
  - Function calling built-in

### Optional Model: Claude API (Premium Quality)
- **Cost**: $3 per 1M input tokens, $15 per 1M output tokens (expensive)
- **Speed**: Moderate (cloud API)
- **Privacy**: Data sent to Anthropic
- **Use Cases**:
  - Critical workflows requiring highest quality
  - Complex business logic
  - Users with Claude subscription
- **Note**: Only if user has Claude API key and wants best quality

### Cost Estimation
**Development Phase**:
- Gemini Nano: $0 (local testing)
- Gemini Pro: ~$10-25 for testing (1M-3M tokens)
- Total: ~$25-50

**Operational (Per User/Month)**:
- Light user (10 workflows): ~$0.05
- Medium user (50 workflows): ~$0.25
- Heavy user (200 workflows): ~$1.00
- With Claude option: +$5-20 depending on usage

---

## 2. Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    Chrome Extension                          │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  ┌─────────────┐      ┌──────────────┐      ┌────────────┐ │
│  │  Popup UI   │◄────►│Service Worker│◄────►│Content     │ │
│  │  (React)    │      │              │      │Script      │ │
│  └─────────────┘      └──────────────┘      └────────────┘ │
│         │                    │                     │         │
│         │                    │                     │         │
│         ▼                    ▼                     ▼         │
│  ┌─────────────┐      ┌──────────────┐      ┌────────────┐ │
│  │Workflow     │      │ AI Router    │      │n8n Tab     │ │
│  │Builder      │      │              │      │Monitor     │ │
│  │(React Flow) │      └──────────────┘      └────────────┘ │
│  └─────────────┘             │                              │
│                               │                              │
└───────────────────────────────┼──────────────────────────────┘
                                │
                ┌───────────────┼───────────────┐
                │               │               │
                ▼               ▼               ▼
        ┌──────────┐   ┌──────────────┐  ┌──────────┐
        │ Gemini   │   │   Gemini     │  │ Claude   │
        │  Nano    │   │   2.5 Pro    │  │   API    │
        │ (Local)  │   │   (Cloud)    │  │(Optional)│
        └──────────┘   └──────────────┘  └──────────┘
                                │
                                ▼
                    ┌──────────────────────┐
                    │    MCP Client        │
                    │  (SSE/HTTP)          │
                    └──────────────────────┘
                                │
                                ▼
                    ┌──────────────────────┐
                    │  n8n-MCP Server      │
                    │  (Cloudflare)        │
                    │  mcp.fast-n8n.com    │
                    └──────────────────────┘
                                │
                                ▼
                    ┌──────────────────────┐
                    │   Cloudflare D1      │
                    │   (524 nodes)        │
                    └──────────────────────┘
```

---

## 3. Tech Stack

### Frontend
- **React 18+**: UI components
- **TypeScript**: Type safety
- **React Flow**: Visual workflow editor
- **Tailwind CSS**: Styling
- **Zustand**: State management (lightweight)
- **React Query**: API data fetching

### Build System
- **Webpack 5**: Module bundling
- **Babel**: Transpilation
- **ESLint**: Code quality
- **Prettier**: Code formatting

### AI Integration
- **Chrome Built-in AI API**: Gemini Nano access
- **@google/generative-ai**: Gemini Pro SDK
- **@anthropic-ai/sdk**: Claude API (optional)

### MCP Integration
- **@modelcontextprotocol/sdk**: MCP client
- **EventSource** or **fetch**: SSE/HTTP transport

### Extension APIs
- **chrome.storage**: Settings persistence
- **chrome.runtime**: Service worker communication
- **chrome.tabs**: Tab monitoring (for n8n.io integration)
- **chrome.identity**: OAuth (future)

---

## 4. Six-Week Implementation Plan

### Phase 1: Foundation (Week 1)
**Goal**: Chrome extension skeleton + Gemini Nano integration + basic UI

#### Tasks:
1. **Initialize Project**
   - Create new repository
   - Set up TypeScript + React + Webpack
   - Configure Chrome extension manifest v3
   - Set up development environment

2. **Chrome Built-in AI Integration**
   - Enable Chrome flags (chrome://flags/#optimization-guide-on-device-model)
   - Implement Prompt API wrapper
   - Create AI router (start with Nano only)
   - Add error handling for unsupported browsers

3. **Basic UI**
   - Create popup with workflow creation form
   - Add simple node list display
   - Implement basic styling with Tailwind

#### Deliverables:
- ✅ Working Chrome extension that loads
- ✅ Gemini Nano can generate simple text responses
- ✅ Basic popup UI with input field

---

### Phase 2: MCP Integration (Week 2)
**Goal**: Connect to n8n-MCP server, list/search nodes, get node info

#### Tasks:
1. **MCP Client Setup**
   - Install @modelcontextprotocol/sdk
   - Create HTTP transport for mcp.fast-n8n.com/mcp
   - Implement authentication (Bearer token)
   - Add CORS handling

2. **Node Discovery Tools**
   - Implement list_nodes (browse 524 nodes)
   - Implement search_nodes (full-text search)
   - Implement get_node_info (detailed node data)
   - Implement get_node_essentials (faster, essential data only)

3. **Service Worker Logic**
   - Create MCP call wrapper functions
   - Add caching layer for node data
   - Implement background sync

#### Deliverables:
- ✅ Extension can call MCP tools
- ✅ Node browsing works in popup
- ✅ Node search functional
- ✅ Node details displayed

---

### Phase 3: Workflow Builder UI (Week 3)
**Goal**: Visual workflow editor using React Flow

#### Tasks:
1. **React Flow Integration**
   - Install react-flow-renderer
   - Create custom node components for n8n nodes
   - Implement drag-and-drop from node palette
   - Add connection validation

2. **Workflow State Management**
   - Set up Zustand store for workflow data
   - Implement add/remove/update node operations
   - Handle node connections
   - Validate workflow structure

3. **Node Configuration Panel**
   - Create side panel for node settings
   - Implement property forms (text, select, number, etc.)
   - Add validation for required fields
   - Show property dependencies

#### Deliverables:
- ✅ Visual workflow canvas
- ✅ Drag-and-drop node creation
- ✅ Node connection drawing
- ✅ Node configuration panel

---

### Phase 4: AI-Powered Workflow Generation (Week 4)
**Goal**: Smart AI routing + natural language to workflow conversion

#### Tasks:
1. **Smart AI Router**
   - Implement complexity analyzer
   - Route simple tasks to Gemini Nano
   - Route complex tasks to Gemini Pro
   - Add fallback logic

2. **Gemini Pro Integration**
   - Set up @google/generative-ai SDK
   - Implement MCP tool calling via Gemini
   - Add API key configuration UI
   - Handle rate limiting

3. **Natural Language Processing**
   - Create prompt templates for workflow generation
   - Implement "Describe what you want" input
   - Parse AI response into workflow JSON
   - Validate and render workflow

4. **MCP Validation Tools**
   - Integrate validate_node_minimal
   - Integrate validate_workflow
   - Show validation errors in UI
   - Suggest fixes for common issues

#### Deliverables:
- ✅ Users can describe workflows in natural language
- ✅ AI generates valid n8n workflows
- ✅ Smart routing based on complexity
- ✅ Validation feedback displayed

---

### Phase 5: Advanced Features (Week 5)
**Goal**: n8n deployment + template system + Claude support

#### Tasks:
1. **n8n API Integration**
   - Add n8n instance URL/token configuration
   - Implement n8n_create_workflow
   - Implement n8n_update_full_workflow
   - Add deployment status feedback

2. **Template System**
   - Integrate list_templates MCP tool
   - Create template browser UI
   - Implement search_templates
   - Allow template customization

3. **Claude API Support (Optional)**
   - Add Claude API key configuration
   - Implement Claude SDK integration
   - Add quality toggle (Nano/Pro/Claude)
   - Show cost estimates

4. **Workflow Import/Export**
   - Export workflow as JSON
   - Import workflow from JSON
   - Copy workflow to clipboard
   - Save to chrome.storage

#### Deliverables:
- ✅ Workflows deployable to n8n instance
- ✅ Template browser functional
- ✅ Claude API option available
- ✅ Import/export working

---

### Phase 6: Polish & Launch (Week 6)
**Goal**: Production ready extension

#### Tasks:
1. **UX Polish**
   - Improve loading states
   - Add helpful tooltips
   - Improve error messages
   - Add onboarding tutorial

2. **Performance Optimization**
   - Minimize bundle size
   - Add lazy loading
   - Optimize React Flow rendering
   - Implement request caching

3. **Testing**
   - Write unit tests for critical functions
   - Test on different Chrome versions
   - Test error scenarios
   - User acceptance testing

4. **Documentation**
   - Write README.md
   - Create usage guide
   - Document API key setup
   - Add troubleshooting section

5. **Chrome Web Store Preparation**
   - Create promotional images
   - Write store description
   - Prepare privacy policy
   - Submit for review

#### Deliverables:
- ✅ Polished, production-ready extension
- ✅ Complete documentation
- ✅ Submitted to Chrome Web Store
- ✅ Launch announcement ready

---

## 5. File Structure

```
n8n-chrome-extension/
├── manifest.json                 # Chrome extension manifest v3
├── package.json
├── tsconfig.json
├── webpack.config.js
├── .eslintrc.js
├── .prettierrc
├── README.md
├── PRIVACY.md
│
├── public/
│   ├── icons/                    # Extension icons (16, 32, 48, 128)
│   └── popup.html                # Popup HTML template
│
├── src/
│   ├── popup/                    # Popup UI (React)
│   │   ├── index.tsx             # Entry point
│   │   ├── App.tsx               # Main app component
│   │   ├── components/
│   │   │   ├── WorkflowCanvas.tsx     # React Flow canvas
│   │   │   ├── NodePalette.tsx        # Node browser/search
│   │   │   ├── NodeConfigPanel.tsx    # Node settings
│   │   │   ├── TemplatesBrowser.tsx   # Template gallery
│   │   │   ├── AIChat.tsx             # Natural language input
│   │   │   └── Settings.tsx           # Configuration
│   │   ├── store/
│   │   │   ├── workflowStore.ts       # Zustand workflow state
│   │   │   └── settingsStore.ts       # Settings state
│   │   └── styles/
│   │       └── index.css              # Tailwind CSS
│   │
│   ├── background/               # Service Worker
│   │   ├── index.ts              # Service worker entry
│   │   ├── mcpClient.ts          # MCP HTTP client
│   │   ├── aiRouter.ts           # AI model routing logic
│   │   ├── geminiNano.ts         # Chrome built-in AI wrapper
│   │   ├── geminiPro.ts          # Gemini Pro SDK wrapper
│   │   ├── claudeApi.ts          # Claude SDK wrapper
│   │   └── cacheManager.ts       # Node data caching
│   │
│   ├── content/                  # Content script (optional)
│   │   └── n8nMonitor.ts         # Monitor n8n.io tabs
│   │
│   ├── shared/
│   │   ├── types/
│   │   │   ├── workflow.ts       # Workflow type definitions
│   │   │   ├── node.ts           # Node type definitions
│   │   │   └── mcp.ts            # MCP protocol types
│   │   ├── utils/
│   │   │   ├── validation.ts     # Validation helpers
│   │   │   ├── formatting.ts     # String formatting
│   │   │   └── errorHandling.ts  # Error handling
│   │   └── constants/
│   │       ├── mcpEndpoint.ts    # MCP server URL
│   │       └── prompts.ts        # AI prompt templates
│   │
│   └── assets/
│       ├── icons/                # UI icons
│       └── images/               # Images
│
└── tests/
    ├── unit/
    ├── integration/
    └── e2e/
```

---

## 6. Key Components Implementation

### 6.1 Service Worker: AI Router

```typescript
// src/background/aiRouter.ts

export type AIModel = 'nano' | 'pro' | 'claude';

interface TaskComplexity {
  nodeCount: number;
  hasLoops: boolean;
  hasConditionals: boolean;
  requiresMCP: boolean;
}

export class AIRouter {
  async analyzeComplexity(userRequest: string): Promise<TaskComplexity> {
    // Analyze user request to determine complexity
    const keywords = {
      loops: /loop|repeat|iterate|foreach/i,
      conditionals: /if|when|condition|switch/i,
      complex: /complex|advanced|multiple|integrate/i,
    };

    return {
      nodeCount: this.estimateNodeCount(userRequest),
      hasLoops: keywords.loops.test(userRequest),
      hasConditionals: keywords.conditionals.test(userRequest),
      requiresMCP: this.requiresMCPLookup(userRequest),
    };
  }

  selectModel(complexity: TaskComplexity, availableModels: AIModel[]): AIModel {
    // Simple tasks: Use Nano (free, fast)
    if (complexity.nodeCount <= 3 && !complexity.requiresMCP && availableModels.includes('nano')) {
      return 'nano';
    }

    // Medium tasks: Use Pro (cost-effective)
    if (complexity.nodeCount <= 10 && availableModels.includes('pro')) {
      return 'pro';
    }

    // Complex tasks: Use Claude if available, otherwise Pro
    if (availableModels.includes('claude')) {
      return 'claude';
    }

    return 'pro'; // Fallback
  }

  private estimateNodeCount(request: string): number {
    // Heuristic: count action verbs
    const actionWords = request.match(/\b(send|get|create|update|delete|fetch|process|transform|filter|map)\b/gi);
    return Math.max(2, actionWords?.length || 2);
  }

  private requiresMCPLookup(request: string): boolean {
    // Check if request mentions specific services or needs node discovery
    const services = /slack|google|discord|notion|airtable|webhook|http/i;
    return services.test(request);
  }
}
```

### 6.2 MCP Client Wrapper

```typescript
// src/background/mcpClient.ts

import { Client } from '@modelcontextprotocol/sdk/client/index.js';
import { SSEClientTransport } from '@modelcontextprotocol/sdk/client/sse.js';

export class N8nMCPClient {
  private client: Client | null = null;
  private baseUrl = 'https://mcp.fast-n8n.com/mcp';
  private apiKey = 'Sweety-1990'; // From chrome.storage

  async connect(): Promise<void> {
    const transport = new SSEClientTransport(
      new URL(this.baseUrl),
      {
        headers: {
          'Authorization': `Bearer ${this.apiKey}`,
        },
      }
    );

    this.client = new Client({
      name: 'n8n-chrome-extension',
      version: '1.0.0',
    }, {
      capabilities: {
        tools: {},
      },
    });

    await this.client.connect(transport);
  }

  async callTool(name: string, args: any): Promise<any> {
    if (!this.client) await this.connect();

    const result = await this.client!.callTool({
      name,
      arguments: args,
    });

    return result.content;
  }

  // Convenience methods
  async listNodes(filters?: { category?: string; aiCapable?: boolean }): Promise<any> {
    return this.callTool('list_nodes', filters);
  }

  async searchNodes(query: string, limit = 10): Promise<any> {
    return this.callTool('search_nodes', { query, limit });
  }

  async getNodeInfo(nodeType: string): Promise<any> {
    return this.callTool('get_node_info', { nodeType });
  }

  async validateWorkflow(workflow: any): Promise<any> {
    return this.callTool('validate_workflow', { workflow });
  }

  async createWorkflow(name: string, nodes: any[], connections: any): Promise<any> {
    return this.callTool('n8n_create_workflow', { name, nodes, connections });
  }
}
```

### 6.3 Gemini Pro with MCP Tools

```typescript
// src/background/geminiPro.ts

import { GoogleGenerativeAI } from '@google/generative-ai';
import { N8nMCPClient } from './mcpClient';

export class GeminiProAgent {
  private genAI: GoogleGenerativeAI;
  private mcpClient: N8nMCPClient;

  constructor(apiKey: string, mcpClient: N8nMCPClient) {
    this.genAI = new GoogleGenerativeAI(apiKey);
    this.mcpClient = mcpClient;
  }

  async generateWorkflow(userRequest: string): Promise<any> {
    const model = this.genAI.getGenerativeModel({
      model: 'gemini-2.0-flash-exp',
      tools: [
        {
          functionDeclarations: [
            {
              name: 'search_nodes',
              description: 'Search for n8n nodes by keyword',
              parameters: {
                type: 'object',
                properties: {
                  query: { type: 'string', description: 'Search query' },
                  limit: { type: 'number', description: 'Max results' },
                },
                required: ['query'],
              },
            },
            {
              name: 'get_node_info',
              description: 'Get detailed information about a specific n8n node',
              parameters: {
                type: 'object',
                properties: {
                  nodeType: { type: 'string', description: 'Node type (e.g., n8n-nodes-base.slack)' },
                },
                required: ['nodeType'],
              },
            },
            // Add more MCP tools as needed
          ],
        },
      ],
    });

    const chat = model.startChat({
      systemInstruction: `You are an expert n8n workflow builder. Given a user request, you must:
1. Use search_nodes to find appropriate nodes
2. Use get_node_info to understand node configuration
3. Generate a valid n8n workflow JSON with nodes and connections
4. Return workflow in format: {"nodes": [...], "connections": {...}}`,
    });

    const result = await chat.sendMessage(userRequest);
    const response = result.response;

    // Handle function calls
    if (response.functionCalls) {
      for (const call of response.functionCalls) {
        const functionResult = await this.handleFunctionCall(call);
        // Send function result back to model
        await chat.sendMessage([{
          functionResponse: {
            name: call.name,
            response: functionResult,
          },
        }]);
      }
    }

    return response.text();
  }

  private async handleFunctionCall(call: any): Promise<any> {
    const { name, args } = call;

    switch (name) {
      case 'search_nodes':
        return await this.mcpClient.searchNodes(args.query, args.limit);
      case 'get_node_info':
        return await this.mcpClient.getNodeInfo(args.nodeType);
      default:
        throw new Error(`Unknown function: ${name}`);
    }
  }
}
```

### 6.4 React Flow Workflow Canvas

```typescript
// src/popup/components/WorkflowCanvas.tsx

import React, { useCallback } from 'react';
import ReactFlow, {
  Node,
  Edge,
  addEdge,
  Connection,
  useNodesState,
  useEdgesState,
  Controls,
  Background,
  MiniMap,
} from 'react-flow-renderer';
import { useWorkflowStore } from '../store/workflowStore';
import { CustomNode } from './CustomNode';

const nodeTypes = {
  n8nNode: CustomNode,
};

export const WorkflowCanvas: React.FC = () => {
  const { workflow, updateWorkflow } = useWorkflowStore();
  const [nodes, setNodes, onNodesChange] = useNodesState(workflow.nodes || []);
  const [edges, setEdges, onEdgesChange] = useEdgesState(workflow.edges || []);

  const onConnect = useCallback(
    (connection: Connection) => {
      const newEdges = addEdge(connection, edges);
      setEdges(newEdges);
      updateWorkflow({ edges: newEdges });
    },
    [edges, setEdges, updateWorkflow]
  );

  return (
    <div style={{ width: '100%', height: '600px' }}>
      <ReactFlow
        nodes={nodes}
        edges={edges}
        onNodesChange={onNodesChange}
        onEdgesChange={onEdgesChange}
        onConnect={onConnect}
        nodeTypes={nodeTypes}
        fitView
      >
        <Controls />
        <MiniMap />
        <Background gap={12} size={1} />
      </ReactFlow>
    </div>
  );
};
```

---

## 7. Chrome Extension Manifest v3

```json
{
  "manifest_version": 3,
  "name": "n8n Workflow Builder",
  "version": "1.0.0",
  "description": "Create n8n workflows visually with AI assistance",
  "permissions": [
    "storage",
    "aiLanguageModelOriginTrial"
  ],
  "host_permissions": [
    "https://mcp.fast-n8n.com/*",
    "https://generativelanguage.googleapis.com/*",
    "https://api.anthropic.com/*"
  ],
  "action": {
    "default_popup": "popup.html",
    "default_icon": {
      "16": "icons/icon16.png",
      "32": "icons/icon32.png",
      "48": "icons/icon48.png",
      "128": "icons/icon128.png"
    }
  },
  "background": {
    "service_worker": "background.js",
    "type": "module"
  },
  "content_scripts": [
    {
      "matches": ["https://app.n8n.io/*"],
      "js": ["content.js"]
    }
  ],
  "content_security_policy": {
    "extension_pages": "script-src 'self'; object-src 'self'; connect-src https://mcp.fast-n8n.com https://generativelanguage.googleapis.com https://api.anthropic.com"
  },
  "icons": {
    "16": "icons/icon16.png",
    "32": "icons/icon32.png",
    "48": "icons/icon48.png",
    "128": "icons/icon128.png"
  }
}
```

---

## 8. Security & Privacy Considerations

### Data Handling
1. **API Keys**: Store in chrome.storage.local (encrypted by Chrome)
2. **Workflow Data**: Keep in memory, sync to storage only on user action
3. **MCP Communication**: Use HTTPS only (mcp.fast-n8n.com)
4. **AI Processing**:
   - Gemini Nano: Local (no data leaves device)
   - Gemini Pro: Data sent to Google (privacy policy required)
   - Claude: Data sent to Anthropic (privacy policy required)

### Permissions
- **storage**: Required for saving settings and workflows
- **aiLanguageModelOriginTrial**: Required for Gemini Nano
- **host_permissions**: Only for MCP server and AI APIs

### Privacy Policy Requirements
1. Disclose what data is sent to Google/Anthropic
2. Explain how API keys are stored
3. Clarify that Gemini Nano is local/private
4. Provide opt-out for cloud models

---

## 9. Testing Strategy

### Unit Tests
- AI router logic
- MCP client wrapper functions
- Workflow validation
- Node configuration validation

### Integration Tests
- Gemini Nano connection
- MCP tool calls
- Workflow generation end-to-end
- n8n API deployment

### Manual Testing
- Test on Chrome Stable, Beta, Dev channels
- Test with/without Chrome AI flags enabled
- Test offline mode (Nano only)
- Test various workflow complexity levels

---

## 10. Success Metrics

### MVP Success (End of Week 6)
- ✅ 100+ installs from Chrome Web Store
- ✅ 50+ workflows created
- ✅ < 5% error rate on workflow generation
- ✅ 4+ star average rating

### Beta Success (Month 2)
- ✅ 1,000+ installs
- ✅ 500+ workflows deployed to n8n
- ✅ 70%+ retention rate (users return within 7 days)
- ✅ < 2% error rate

### Launch Success (Month 6)
- ✅ 10,000+ installs
- ✅ 5,000+ active users
- ✅ Featured on Chrome Web Store
- ✅ Positive reviews from n8n community

---

## 11. Risks & Mitigation

### Risk 1: Chrome AI Experimental
**Mitigation**: Make Gemini Pro the default, Nano as optional enhancement

### Risk 2: MCP Server Downtime
**Mitigation**: Add local caching, fallback to static node data

### Risk 3: High API Costs
**Mitigation**: Implement request batching, caching, and user rate limits

### Risk 4: Complex UI in Small Popup
**Mitigation**: Add fullscreen mode option, optimize layout for small screens

### Risk 5: n8n API Changes
**Mitigation**: Version lock MCP tools, add API compatibility checks

---

## 12. Future Enhancements (Post-Launch)

1. **AI Workflow Optimization**: Suggest improvements to existing workflows
2. **Template Marketplace**: Community-contributed workflow templates
3. **Collaboration**: Share workflows with team members
4. **Workflow Analytics**: Track workflow performance
5. **Multi-Instance Support**: Connect to multiple n8n instances
6. **Mobile Companion**: React Native app for iOS/Android
7. **VS Code Extension**: Workflow development in IDE
8. **Workflow Debugging**: Step-through execution in extension

---

## 13. Resources & References

### Documentation
- [Chrome Built-in AI](https://developer.chrome.com/docs/ai/built-in)
- [Model Context Protocol](https://modelcontextprotocol.io/)
- [n8n API](https://docs.n8n.io/api/)
- [React Flow](https://reactflow.dev/)
- [Gemini API](https://ai.google.dev/docs)

### Existing Projects
- [MCP Chrome Extension](https://github.com/modelcontextprotocol/chrome-extension)
- [Claude Code Chrome Extension](https://docs.anthropic.com/en/docs/build-with-claude/claude-code)
- [n8n Community Nodes](https://github.com/n8n-io/n8n/tree/master/packages/%40n8n/nodes-langchain)

### n8n-MCP Server
- **URL**: https://mcp.fast-n8n.com/mcp
- **Auth**: Bearer Sweety-1990
- **Tools**: 58 tools (discovery, templates, validation, workflow management)
- **Database**: 524 n8n nodes with full documentation

---

## 14. Getting Started

### Prerequisites
1. Chrome 138+ (for Gemini Nano support)
2. Node.js 18+ and npm
3. n8n instance (optional, for deployment)
4. Gemini API key (for cloud features)

### Quick Start
```bash
# Clone the new repository
git clone https://github.com/yourusername/n8n-chrome-extension.git
cd n8n-chrome-extension

# Install dependencies
npm install

# Configure environment
cp .env.example .env
# Add Gemini API key to .env

# Build extension
npm run build

# Load in Chrome
# 1. Go to chrome://extensions
# 2. Enable Developer Mode
# 3. Click "Load unpacked"
# 4. Select the dist/ folder
```

### Enable Chrome AI
```bash
# Required for Gemini Nano support
1. Navigate to chrome://flags/#optimization-guide-on-device-model
2. Set to "Enabled BypassPerfRequirement"
3. Navigate to chrome://flags/#prompt-api-for-gemini-nano
4. Set to "Enabled"
5. Restart Chrome
6. Verify: Open DevTools Console and run:
   await ai.canCreateTextSession()
   // Should return "readily" or "after-download"
```

---

## 15. Timeline Summary

| Week | Phase | Key Deliverables |
|------|-------|------------------|
| 1 | Foundation | Extension skeleton, Gemini Nano, basic UI |
| 2 | MCP Integration | Node browsing, search, details |
| 3 | Workflow Builder | React Flow canvas, drag-and-drop |
| 4 | AI Generation | Natural language → workflow, smart routing |
| 5 | Advanced Features | n8n deployment, templates, Claude support |
| 6 | Polish & Launch | Testing, documentation, store submission |

---

## 16. Contact & Support

**MCP Server Issues**: Report to [n8crwlr repository](https://github.com/yourusername/n8crwlr/issues)

**Extension Issues**: Will be reported to the new repository (TBD)

---

**Document Version**: 1.0
**Created**: 2025-10-04
**Last Updated**: 2025-10-04
**Status**: Ready for implementation in separate repository
