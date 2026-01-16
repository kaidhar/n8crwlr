# Automatic MCP Tool Routing for n8n Workflows

## Problem
Users say "Create an n8n workflow..." but Claude doesn't automatically use the MCP tools. Instead, Claude tries to draft workflows from its training knowledge.

## Solution
Add a **custom instruction** in Claude Desktop that tells Claude to automatically recognize n8n requests and use MCP tools.

---

## Method 1: Claude Desktop Custom Instructions (Recommended)

### Step 1: Open Claude Desktop Settings
1. Open Claude Desktop
2. Click Settings (gear icon)
3. Go to "Custom Instructions" or "System Prompt"

### Step 2: Add This Instruction

```
# n8n Workflow Assistant Instructions

When the user mentions any of these keywords:
- "n8n workflow" / "n8n flow"
- "workflow automation"
- "create workflow"
- "build automation"
- "subscription tracking" (or any automation use case)
- Node names like "webhook", "google sheets", "openai", "switch", "filter"

YOU MUST:
1. Recognize this as an n8n workflow request
2. Use your available MCP tools (n8n-mcp server)
3. Start by using `search_nodes` to find appropriate nodes
4. Use `get_node_essentials` for configuration details
5. Use `n8n_create_workflow` to build the complete workflow
6. Apply auto-layout with colored sticky notes

NEVER draft n8n workflows from memory. ALWAYS use the MCP tools.

Example workflow creation flow:
1. User: "Create a subscription tracker"
2. You: <use search_nodes for "webhook", "google sheets", "openai">
3. You: <use get_node_essentials for each node>
4. You: <use n8n_create_workflow with complete node configurations>
5. You: Return the workflow with explanation

Keywords that trigger n8n MCP usage:
- Workflow, automation, flow, integration
- Any n8n node type (webhook, http request, code, set, if, switch, etc.)
- "track", "manage", "automate", "integrate"
- "Google Sheets", "Slack", "Discord", "API", "database"
```

### Step 3: Save and Restart Claude Desktop

---

## Method 2: MCP Server Configuration (Alternative)

If Claude Desktop supports server-level prompts, add this to your `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "n8n-mcp": {
      "command": "node",
      "args": ["/path/to/n8crwlr/dist/index.js"],
      "env": {
        "NODE_DB_PATH": "/path/to/data/n8n-nodes.db"
      },
      "systemPrompt": "You are an n8n workflow expert. When users request workflows or automation, always use the n8n-mcp tools (search_nodes, get_node_essentials, n8n_create_workflow) instead of drafting from memory. Recognize workflow requests from keywords like: workflow, automation, integration, tracking, manage, and node names like webhook, google sheets, openai, switch, filter."
    }
  }
}
```

---

## Method 3: Update MCP Tools with Better Descriptions

Modify your MCP tool definitions to have more comprehensive descriptions that help Claude recognize when to use them.

### Update `src/mcp/tools-documentation.ts`

```typescript
export const TOOLS_DOCUMENTATION = {
  n8n_create_workflow: {
    name: 'n8n_create_workflow',
    description: `
      Create complete n8n workflows for automation use cases.

      WHEN TO USE:
      - User asks to "create a workflow" or "build automation"
      - User describes a process to automate (tracking, integration, data flow)
      - User mentions automation tools or integrations
      - User wants to connect services (Google Sheets, Slack, APIs, databases)

      EXAMPLES OF USER REQUESTS:
      - "Create a subscription tracker"
      - "Build a system to manage customer data"
      - "Automate notifications when X happens"
      - "Connect API A to database B"
      - "Track expenses in Google Sheets"

      This tool automatically:
      - Validates all node parameters (65+ node types supported)
      - Fixes empty or incomplete configurations
      - Applies auto-layout with color-coded sticky notes
      - Suggests native nodes instead of Code nodes
      - Validates expressions and connections
    `,
    inputSchema: { /* ... */ }
  },

  search_nodes: {
    name: 'search_nodes',
    description: `
      Search for n8n nodes by functionality or name.

      WHEN TO USE:
      - Start of any workflow creation request
      - User mentions a service/tool (Google Sheets, Slack, OpenAI)
      - User describes functionality (send email, query database, webhook)

      USE BEFORE n8n_create_workflow to find the right nodes.

      EXAMPLES:
      - User says "webhook" → search for "webhook"
      - User says "Google Sheets" → search for "google sheets"
      - User says "AI extraction" → search for "openai" or "langchain"
    `,
    inputSchema: { /* ... */ }
  }
};
```

---

## Method 4: Add Prompt Detector Service

Create a service that detects n8n-related requests and automatically suggests tool usage.

### Create `src/services/intent-detector.ts`

```typescript
/**
 * Detects if a user request is related to n8n workflows
 * Helps Claude recognize when to use MCP tools
 */

export class IntentDetector {
  private static readonly N8N_KEYWORDS = [
    // Workflow terms
    'workflow', 'automation', 'flow', 'automate', 'integrate', 'integration',

    // Actions
    'create', 'build', 'make', 'setup', 'track', 'manage', 'monitor',

    // n8n node types
    'webhook', 'http request', 'google sheets', 'slack', 'discord',
    'openai', 'code', 'set', 'if', 'switch', 'filter', 'aggregate',
    'database', 'postgres', 'mongodb', 'redis', 'mysql',
    'stripe', 'shopify', 'github', 'jira', 'airtable',

    // Use cases
    'subscription', 'tracking', 'notification', 'alert', 'report',
    'data collection', 'form submission', 'api integration'
  ];

  static isN8nRequest(userMessage: string): boolean {
    const lowerMessage = userMessage.toLowerCase();

    // Check for n8n-specific keywords
    const hasN8nKeyword = this.N8N_KEYWORDS.some(keyword =>
      lowerMessage.includes(keyword.toLowerCase())
    );

    // Check for automation patterns
    const hasAutomationPattern =
      /create.*workflow/i.test(userMessage) ||
      /build.*automation/i.test(userMessage) ||
      /automate.*process/i.test(userMessage) ||
      /integrate.*with/i.test(userMessage) ||
      /connect.*to/i.test(userMessage);

    return hasN8nKeyword || hasAutomationPattern;
  }

  static suggestToolUsage(userMessage: string): string {
    if (!this.isN8nRequest(userMessage)) {
      return '';
    }

    return `
This appears to be an n8n workflow request. I should use the MCP tools:

1. search_nodes - Find appropriate n8n nodes
2. get_node_essentials - Get configuration details
3. n8n_create_workflow - Create the complete workflow

Let me start by searching for the nodes we'll need.
    `.trim();
  }
}
```

---

## Method 5: Update README with User Guidance

Add a section to your README that explains the best way to request workflows:

```markdown
## 💡 How to Request Workflows

Claude automatically recognizes n8n workflow requests! Just describe what you want to automate:

✅ **Good Examples:**
- "Create a subscription tracker"
- "Build a system to notify me when new emails arrive"
- "Automate data collection from an API to Google Sheets"
- "Track customer interactions in Airtable"

🤖 **Claude will automatically:**
- Search for the right n8n nodes
- Configure them with proper parameters
- Create a complete, working workflow
- Apply visual layout with colored grouping

❌ **You DON'T need to say:**
- "Use MCP tools"
- "Search for nodes"
- "Use n8n_create_workflow"

Just describe your automation need naturally!
```

---

## Method 6: Tool Schema Enhancement

Update your MCP tool schemas to include more trigger patterns in the description:

```typescript
{
  name: 'n8n_create_workflow',
  description: `
    Creates n8n workflows for automation.

    AUTOMATICALLY TRIGGERED WHEN USER SAYS:
    - "create [a/an] workflow [for/to/that]..."
    - "build [a/an] automation..."
    - "automate [the process of]..."
    - "I need to track/manage/monitor..."
    - "connect [service A] to [service B]"
    - "[service name] → [action] → [service name]"

    RECOGNIZES THESE USE CASES:
    - Subscription tracking
    - Data synchronization
    - Notification systems
    - Form processing
    - API integrations
    - Report generation
    - Customer management
    - Content moderation
    - Analytics dashboards
  `
}
```

---

## Recommended Approach

**Use a combination:**

1. ✅ **Add Custom Instructions in Claude Desktop** (Method 1)
   - Most direct control over Claude's behavior
   - Works immediately without code changes

2. ✅ **Enhance Tool Descriptions** (Method 3)
   - Helps Claude understand when to use tools
   - Provides context for better routing

3. ✅ **Add README guidance** (Method 5)
   - Helps users phrase requests naturally
   - Sets expectations for how the system works

---

## Testing the Solution

### Test 1: Direct Request
```
User: "Create a subscription tracker"
Expected: Claude uses search_nodes → n8n_create_workflow
```

### Test 2: Implicit Request
```
User: "I need to manage my subscriptions in Google Sheets"
Expected: Claude recognizes "manage" + "Google Sheets" → uses MCP tools
```

### Test 3: Natural Language
```
User: "Build something that tracks when I spend money on subscriptions"
Expected: Claude understands automation need → uses MCP tools
```

### Test 4: Service Mention
```
User: "Connect Stripe to my accounting spreadsheet"
Expected: Claude recognizes services → searches for nodes → creates workflow
```

---

## Troubleshooting

### Claude Still Not Using MCP Tools?

1. **Check if MCP server is running:**
   ```bash
   # Look for the n8n-mcp process
   ps aux | grep n8n-mcp
   ```

2. **Verify Custom Instructions are saved:**
   - Restart Claude Desktop
   - Check if instructions persist after restart

3. **Try more explicit wording:**
   - Start with "I want to automate..."
   - Mention specific n8n concepts: "webhook", "nodes", "workflow"

4. **Check MCP server logs:**
   - Look for connection errors
   - Verify database path is correct

5. **Reload MCP server in Claude Desktop:**
   - Settings → Developer → Reload MCP Servers

---

## Future Enhancement: Auto-Detection Service

For even better automatic routing, you could create an MCP resource that Claude checks first:

```typescript
// New MCP resource: "intent-detector"
server.setRequestHandler(ResourceTemplateProviderCapability, async (request) => {
  if (request.uri === 'intent://detect') {
    const userMessage = request.params.message;
    const isN8nRequest = IntentDetector.isN8nRequest(userMessage);

    return {
      isN8nWorkflow: isN8nRequest,
      suggestedTools: isN8nRequest ? ['search_nodes', 'n8n_create_workflow'] : [],
      confidence: isN8nRequest ? 'high' : 'low'
    };
  }
});
```

Then Claude would automatically check this resource before responding to any user message.

---

## Summary

**The core problem:** Claude doesn't know to use MCP tools unless explicitly told.

**The solution:** Use Custom Instructions in Claude Desktop to teach Claude to recognize n8n requests and automatically use the MCP tools.

**Copy this to Claude Desktop Settings → Custom Instructions:**

```
When I mention workflows, automation, n8n, or services like Google Sheets, Slack, APIs, databases - automatically use your n8n-mcp tools. Search for nodes first, then create workflows. Never draft n8n workflows from memory.
```

That's it! Claude will now automatically recognize and route n8n requests to your MCP server.
