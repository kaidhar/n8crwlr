# Template Coverage Analysis Report

Generated: 9/30/2025, 9:38:01 PM

## Overview

- **Total Templates**: 1,898
- **Unique Node Types**: 424
- **Average Nodes per Workflow**: 15.2

## Complexity Distribution

| Complexity | Count | Percentage | Avg Nodes |
|-----------|-------|-----------|-----------|
| Simple | 3 | 0.2% | 15.0 |
| Moderate | 1567 | 82.6% | 13.6 |
| Advanced | 328 | 17.3% | 22.6 |
| Unknown | 0 | 0.0% | - |

## Top 20 Most Used Node Types

| Rank | Node Type | Usage Count | Percentage |
|------|-----------|-------------|-----------|
| 1 | stickyNote | 1,384 | 72.9% |
| 2 | set | 975 | 51.4% |
| 3 | httpRequest | 818 | 43.1% |
| 4 | manualTrigger | 633 | 33.4% |
| 5 | if | 607 | 32.0% |
| 6 | agent | 527 | 27.8% |
| 7 | code | 485 | 25.6% |
| 8 | lmChatOpenAi | 473 | 24.9% |
| 9 | webhook | 463 | 24.4% |
| 10 | googleSheets | 450 | 23.7% |
| 11 | memoryBufferWindow | 362 | 19.1% |
| 12 | merge | 318 | 16.8% |
| 13 | scheduleTrigger | 292 | 15.4% |
| 14 | splitOut | 274 | 14.4% |
| 15 | noOp | 226 | 11.9% |
| 16 | slack | 217 | 11.4% |
| 17 | toolVectorStore | 212 | 11.2% |
| 18 | switch | 206 | 10.9% |
| 19 | splitInBatches | 205 | 10.8% |
| 20 | textSplitterCharacterTextSplitter | 190 | 10.0% |

## Top 20 Services

| Rank | Service | Template Count | Percentage |
|------|---------|---------------|-----------|
| 1 | StickyNote | 1,384 | 72.9% |
| 2 | Agent | 527 | 27.8% |
| 3 | LmChatOpenAi | 473 | 24.9% |
| 4 | GoogleSheets | 450 | 23.7% |
| 5 | MemoryBufferWindow | 362 | 19.1% |
| 6 | NoOp | 226 | 11.9% |
| 7 | Slack | 217 | 11.4% |
| 8 | ToolVectorStore | 212 | 11.2% |
| 9 | OpenAi | 196 | 10.3% |
| 10 | ChainLlm | 175 | 9.2% |
| 11 | ChatTrigger | 162 | 8.5% |
| 12 | Telegram | 157 | 8.3% |
| 13 | GoogleDrive | 157 | 8.3% |
| 14 | Gmail | 152 | 8.0% |
| 15 | EmbeddingsOpenAi | 149 | 7.9% |
| 16 | OutputParserStructured | 142 | 7.5% |
| 17 | ExtractFromFile | 108 | 5.7% |
| 18 | Airtable | 103 | 5.4% |
| 19 | FormTrigger | 101 | 5.3% |
| 20 | LmChatGoogleGemini | 98 | 5.2% |

## Coverage Gaps

### Underrepresented Nodes (231)

Nodes with fewer than 5 templates:

- **klicktipp**: 4 templates
- **debugHelper**: 4 templates
- **toolThink**: 4 templates
- **microsoftOneDrive**: 4 templates
- **theHive**: 4 templates
- **googleCloudNaturalLanguage**: 4 templates
- **vonage**: 4 templates
- **clickUp**: 4 templates
- **vectorStoreMilvus**: 4 templates
- **mongoDb**: 4 templates
- **asana**: 4 templates
- **webflowTrigger**: 4 templates
- **dropcontact**: 4 templates
- **googleSlides**: 4 templates
- **readPDF**: 4 templates

_...and 216 more_

### Popular Services with Few Templates

These popular services need more example templates:

- **AirtableTrigger**: Only 9 templates
- **GithubTrigger**: Only 8 templates
- **TelegramTool**: Only 3 templates
- **NotionTool**: Only 3 templates
- **SlackTrigger**: Only 2 templates
- **DiscordTool**: Only 2 templates

### Complexity Imbalances

- Very few simple templates (3) - need more beginner-friendly examples
- Too many advanced templates compared to simple ones - beginners may be overwhelmed

### Simple Templates with Many Nodes

These templates might be mis-categorized:

- **Backup workflows to git repository** (ID: 1790): 17 nodes
- **Extract text from PDF and image using Vertex AI (Gemini) into CSV** (ID: 1799): 16 nodes
- **Notion Job Board Poster** (ID: 1897): 12 nodes

### Advanced Templates with Few Nodes

These templates might be mis-categorized:

- **Loading data into a spreadsheet** (ID: 128): 4 nodes
- **Get analytics of a website and store it Airtable** (ID: 1527): 4 nodes

## Use Case Coverage

Total distinct use cases identified: 13

### Top 10 Use Case Categories

| Category | Template Count |
|----------|---------------|
| Workflow automation | 1898 |
| Automation | 1797 |
| AI/ML | 1603 |
| Data Processing | 1360 |
| Content Creation | 1229 |
| Webhooks | 1078 |
| Notifications | 824 |
| Monitoring | 763 |
| File Management | 605 |
| Data Sync | 471 |

### Potential Missing Use Cases

- E-commerce order processing
- Customer support automation
- Lead generation and nurturing
- Social media management
- Invoice and billing automation
- Inventory management
- Employee onboarding
- Meeting scheduling
- Document generation
- Quality assurance automation

## Recommendations

### High Priority

1. **Create more simple/beginner templates** (Complexity Balance)
   - Only 3 simple templates exist. Beginners need more accessible examples to get started.

2. **Add more AirtableTrigger integration templates** (Service Coverage)
   - Popular service with only 9 templates. High demand for integration examples.

3. **Add more GithubTrigger integration templates** (Service Coverage)
   - Popular service with only 8 templates. High demand for integration examples.

4. **Add more TelegramTool integration templates** (Service Coverage)
   - Popular service with only 3 templates. High demand for integration examples.

5. **Add more NotionTool integration templates** (Service Coverage)
   - Popular service with only 3 templates. High demand for integration examples.

6. **Add more SlackTrigger integration templates** (Service Coverage)
   - Popular service with only 2 templates. High demand for integration examples.

7. **Balance template complexity distribution** (Learning Path)
   - Very few simple templates (3) - need more beginner-friendly examples Too many advanced templates compared to simple ones - beginners may be overwhelmed

### Medium Priority

1. **Create templates using Asana** (Node Coverage)
   - Important node with only 4 templates. More examples would help users understand its capabilities.

2. **Create templates using Stripe Trigger** (Node Coverage)
   - Important node with only 4 templates. More examples would help users understand its capabilities.

3. **Create templates using Stripe** (Node Coverage)
   - Important node with only 4 templates. More examples would help users understand its capabilities.

4. **Create templates using Notion Tool** (Node Coverage)
   - Important node with only 3 templates. More examples would help users understand its capabilities.

5. **Create templates using Shopify** (Node Coverage)
   - Important node with only 3 templates. More examples would help users understand its capabilities.

6. **Create templates for E-commerce order processing** (Use Case Coverage)
   - Common automation pattern not well represented in current template collection.

7. **Create templates for Customer support automation** (Use Case Coverage)
   - Common automation pattern not well represented in current template collection.

8. **Create templates for Lead generation and nurturing** (Use Case Coverage)
   - Common automation pattern not well represented in current template collection.

## Statistics Summary

| Metric | Value |
|--------|-------|
| Total Templates Analyzed | 1,898 |
| Unique Node Types Used | 424 |
| Total Node Usages | 15,799 |
| Total Services Identified | 371 |
| Nodes Without Templates | 0 |
| Underrepresented Nodes | 231 |
| Coverage Gaps Identified | 15 |
