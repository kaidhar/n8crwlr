# Node Selection Decision Trees

Complete decision trees to help you choose the right n8n nodes for your workflow needs.

## Table of Contents

1. [Trigger Node Selection](#1-trigger-node-selection)
2. [Data Transformation Node Selection](#2-data-transformation-node-selection)
3. [Communication Node Selection](#3-communication-node-selection)
4. [Storage Node Selection](#4-storage-node-selection)

---

## 1. Trigger Node Selection

### Decision Tree: Which Trigger Node Should I Use?

```
START: What initiates your workflow?
│
├─ **External Event** (something happens outside n8n)
│  │
│  ├─ HTTP Request received?
│  │  │
│  │  ├─ Need webhook URL? ────────────────────> **Webhook Trigger**
│  │  │                                           - Best for: Form submissions, API callbacks
│  │  │                                           - Provides: Unique webhook URL
│  │  │                                           - Supports: GET, POST, PUT, DELETE
│  │  │
│  │  └─ Have n8n instance URL? ───────────────> **Webhook Trigger (Production)**
│  │                                              - Use path parameter for clean URLs
│  │                                              - Add authentication if needed
│  │
│  ├─ File arrives in folder?
│  │  │
│  │  ├─ Local folder? ───────────────────────> **Local File Trigger**
│  │  │                                         - Best for: Local file monitoring
│  │  │                                         - Watches: Specific folder
│  │  │                                         - Triggers: On new/modified files
│  │  │
│  │  ├─ Google Drive? ───────────────────────> **Google Drive Trigger**
│  │  │                                         - Best for: Cloud file monitoring
│  │  │                                         - Triggers: On file upload/change
│  │  │
│  │  └─ Dropbox/Box/OneDrive? ───────────────> **[Service] Trigger**
│  │                                            - Use service-specific trigger
│  │
│  ├─ Email received?
│  │  │
│  │  ├─ Gmail? ──────────────────────────────> **Gmail Trigger**
│  │  │                                         - Best for: Gmail monitoring
│  │  │                                         - Filters: By label, sender, subject
│  │  │                                         - Processes: Attachments, body
│  │  │
│  │  ├─ IMAP server? ────────────────────────> **Email Trigger (IMAP)**
│  │  │                                         - Best for: Any IMAP email server
│  │  │                                         - Universal: Works with most providers
│  │  │
│  │  └─ Microsoft 365? ──────────────────────> **Microsoft Outlook Trigger**
│  │                                            - Best for: Office 365 accounts
│  │
│  ├─ Database change?
│  │  │
│  │  ├─ PostgreSQL? ─────────────────────────> **Postgres Trigger**
│  │  │                                         - Best for: Database events
│  │  │                                         - Watches: Specific table
│  │  │                                         - Triggers: INSERT, UPDATE, DELETE
│  │  │
│  │  └─ Other DB? ──────────────────────────> **[Database] Trigger**
│  │                                           - Use database-specific trigger
│  │                                           - Alternative: Polling with Schedule
│  │
│  ├─ Chat message?
│  │  │
│  │  ├─ Slack message? ──────────────────────> **Slack Trigger**
│  │  │                                         - Best for: Slack events
│  │  │                                         - Triggers: Messages, reactions, mentions
│  │  │
│  │  ├─ Discord message? ────────────────────> **Discord Trigger**
│  │  │                                         - Best for: Discord events
│  │  │
│  │  └─ Teams message? ──────────────────────> **Microsoft Teams Trigger**
│  │                                            - Best for: Teams events
│  │
│  ├─ Form submission?
│  │  │
│  │  ├─ Typeform? ──────────────────────────> **Typeform Trigger**
│  │  │                                         - Best for: Typeform responses
│  │  │                                         - Direct integration
│  │  │
│  │  ├─ Google Forms? ──────────────────────> **Google Forms Trigger** (via Sheets)
│  │  │                                         - Use Google Sheets Trigger
│  │  │                                         - Form responses go to Sheets
│  │  │
│  │  └─ Custom form? ────────────────────────> **Webhook Trigger**
│  │                                            - Best for: Any HTML form
│  │                                            - Use webhook URL as form action
│  │
│  └─ Application event?
│     │
│     ├─ GitHub? ─────────────────────────────> **GitHub Trigger**
│     │                                         - Best for: Repo events
│     │                                         - Triggers: Push, PR, issues
│     │
│     ├─ GitLab? ─────────────────────────────> **GitLab Trigger**
│     │                                         - Best for: GitLab events
│     │
│     ├─ Calendar event? ─────────────────────> **Google Calendar Trigger**
│     │                                         - Best for: Calendar events
│     │                                         - Triggers: New/updated events
│     │
│     └─ Other app? ──────────────────────────> **[App Name] Trigger**
│                                               - Check available triggers
│                                               - Alternative: Webhook if supported
│
└─ **Time-Based** (scheduled execution)
   │
   ├─ Regular intervals?
   │  │
   │  ├─ Every X minutes/hours? ──────────────> **Schedule Trigger** (interval)
   │  │                                         - Best for: Simple schedules
   │  │                                         - Options: Minutes, hours, days, weeks
   │  │                                         - Example: Every 15 minutes
   │  │
   │  └─ Every X days at specific time? ──────> **Schedule Trigger** (daily)
   │                                            - Best for: Daily tasks
   │                                            - Specify: Exact time (e.g., 9 AM)
   │
   ├─ Complex schedule?
   │  │
   │  ├─ Business days only? ─────────────────> **Schedule Trigger** (cron)
   │  │                                         - Use cron: 0 9 * * 1-5
   │  │                                         - Monday-Friday at 9 AM
   │  │
   │  ├─ First day of month? ─────────────────> **Schedule Trigger** (cron)
   │  │                                         - Use cron: 0 0 1 * *
   │  │                                         - 1st of every month at midnight
   │  │
   │  ├─ Last day of month? ──────────────────> **Schedule Trigger** (cron + code)
   │  │                                         - Cron + Code node to check
   │  │
   │  └─ Multiple specific times? ────────────> **Multiple Schedule Triggers**
   │                                            - Create separate schedule per time
   │
   ├─ Manual testing?
   │  │
   │  └─ Testing workflow? ───────────────────> **Manual Trigger**
   │                                            - Best for: Development/testing
   │                                            - Click to execute
   │                                            - Replace with real trigger later
   │
   └─ Start from another workflow?
      │
      └─ Called by another workflow? ─────────> **Execute Workflow Trigger**
                                                - Best for: Sub-workflows
                                                - Receives: Data from parent workflow

```

### Quick Reference

| Use Case | Best Trigger | When to Use |
|----------|--------------|-------------|
| API webhooks | Webhook Trigger | Form submissions, 3rd party integrations |
| Daily reports | Schedule Trigger | Regular time-based tasks |
| Email processing | Gmail/IMAP Trigger | Incoming email automation |
| File uploads | Google Drive Trigger | Process new files |
| Chat commands | Slack/Discord Trigger | Bot interactions |
| Database changes | Postgres Trigger | Real-time DB events |
| Manual testing | Manual Trigger | Development phase |
| Sub-workflows | Execute Workflow Trigger | Workflow composition |

---

## 2. Data Transformation Node Selection

### Decision Tree: Which Data Transformation Node Should I Use?

```
START: What do you need to do with your data?
│
├─ **Simple Field Operations**
│  │
│  ├─ Add/rename/remove fields? ──────────────> **Set Node**
│  │                                            - Best for: Field manipulation
│  │                                            - Actions: Add, rename, delete fields
│  │                                            - Mode: Manual (drag-drop)
│  │                                            - When: Simple transformations
│  │
│  ├─ Keep only specific fields? ─────────────> **Set Node** (keep mode)
│  │                                            - Select: Fields to keep
│  │                                            - Removes: All other fields
│  │                                            - Alternative: Use include list
│  │
│  ├─ Change field types? ────────────────────> **Set Node**
│  │                                            - Convert: string ↔ number ↔ boolean
│  │                                            - Format: Dates, arrays, objects
│  │
│  └─ Combine multiple fields? ───────────────> **Set Node**
│                                               - Use expressions: {{ $json.field1 + $json.field2 }}
│                                               - Join strings, sum numbers
│
├─ **Complex Transformations**
│  │
│  ├─ Custom logic needed? ───────────────────> **Code Node**
│  │                                            - Best for: Complex transformations
│  │                                            - Language: JavaScript
│  │                                            - Access: Full item data
│  │                                            - When: Set node not enough
│  │
│  ├─ Need loops/conditions? ─────────────────> **Code Node**
│  │                                            - Iterate: Over arrays
│  │                                            - Conditional: Complex if/else
│  │                                            - Transform: Nested objects
│  │
│  ├─ Call external library? ─────────────────> **Code Node** (with npm)
│  │                                            - Install: npm packages
│  │                                            - Examples: moment, lodash
│  │                                            - Note: n8n cloud limitations
│  │
│  └─ Parse/format complex data? ──────────────> **Code Node**
│                                               - Parse: JSON, XML, CSV
│                                               - Format: Custom output
│
├─ **Filtering & Sorting**
│  │
│  ├─ Remove items by condition? ─────────────> **Filter Node**
│  │                                            - Best for: Filtering items
│  │                                            - Keep/Remove: Based on rules
│  │                                            - Conditions: Multiple criteria
│  │
│  ├─ Remove duplicates? ─────────────────────> **Remove Duplicates Node**
│  │                                            - Best for: Deduplication
│  │                                            - By: Specific field(s)
│  │                                            - Fast: Built-in operation
│  │
│  ├─ Sort items? ────────────────────────────> **Sort Node**
│  │                                            - Best for: Ordering data
│  │                                            - By: Field(s), ascending/descending
│  │                                            - Multiple: Sort levels
│  │
│  └─ Limit number of items? ─────────────────> **Limit Node**
│                                               - Best for: Restricting output
│                                               - Keep: First/Last N items
│                                               - Pagination: Top results
│
├─ **Aggregation & Grouping**
│  │
│  ├─ Calculate sum/average/count? ───────────> **Aggregate Node**
│  │                                            - Best for: Statistical operations
│  │                                            - Operations: Sum, avg, min, max, count
│  │                                            - Group by: Optional grouping
│  │
│  ├─ Group items by field? ──────────────────> **Aggregate Node** (group by)
│  │                                            - Group by: One or more fields
│  │                                            - Aggregate: Within groups
│  │
│  └─ Complex aggregation? ───────────────────> **Code Node**
│                                               - Custom: Aggregation logic
│                                               - Multiple: Operations
│
├─ **Data Splitting**
│  │
│  ├─ Process items individually? ────────────> **Split In Batches Node**
│  │                                            - Best for: Batch processing
│  │                                            - Size: Items per batch
│  │                                            - Use case: Rate limiting
│  │
│  ├─ Split array into items? ────────────────> **Split Out Node**
│  │                                            - Best for: Array flattening
│  │                                            - Converts: Array → separate items
│  │                                            - Example: [1,2,3] → three items
│  │
│  └─ Split by condition? ────────────────────> **IF/Switch Node**
│                                               - Route: To different paths
│                                               - Based on: Conditions
│
├─ **Data Merging**
│  │
│  ├─ Combine multiple inputs? ───────────────> **Merge Node**
│  │  │
│  │  ├─ Combine all data? ──────────────────> **Merge Node** (Append)
│  │  │                                         - Mode: Append/Combine
│  │  │                                         - Result: All items together
│  │  │
│  │  ├─ Wait for all inputs? ───────────────> **Merge Node** (Wait)
│  │  │                                         - Mode: Multiplex
│  │  │                                         - Waits: For all branches
│  │  │
│  │  ├─ Join by key? ─────────────────────> **Merge Node** (Join)
│  │  │                                         - Mode: Combine by key
│  │  │                                         - Like: SQL JOIN
│  │  │
│  │  └─ Match records? ─────────────────────> **Merge Node** (Match)
│  │                                            - Match: By field value
│  │                                            - Enrich: Data from multiple sources
│  │
│  └─ Append to existing data? ───────────────> **Set Node** (keep + add)
│                                               - Keep: Original fields
│                                               - Add: New fields
│
├─ **Text Operations**
│  │
│  ├─ Extract text with regex? ───────────────> **Code Node** or **Set Node**
│  │                                            - Regex: pattern matching
│  │                                            - Extract: Specific parts
│  │
│  ├─ Convert case? ──────────────────────────> **Set Node**
│  │                                            - Expression: .toLowerCase()
│  │                                            - Expression: .toUpperCase()
│  │
│  ├─ Split text? ────────────────────────────> **Set Node**
│  │                                            - Expression: .split(',')
│  │                                            - Creates: Array
│  │
│  ├─ Replace text? ──────────────────────────> **Set Node**
│  │                                            - Expression: .replace()
│  │                                            - Regex: For patterns
│  │
│  └─ Extract emails/URLs? ───────────────────> **Code Node**
│                                               - Regex: Email/URL patterns
│                                               - Complex: Validation
│
├─ **Date/Time Operations**
│  │
│  ├─ Format date? ───────────────────────────> **Set Node** + **Expression**
│  │                                            - Use: $now, Date functions
│  │                                            - Format: .toISO(), .toFormat()
│  │
│  ├─ Calculate date difference? ──────────────> **Code Node**
│  │                                            - Calculate: Between dates
│  │                                            - Units: Days, hours, minutes
│  │
│  ├─ Add/subtract time? ──────────────────────> **Set Node** + **Expression**
│  │                                            - Expression: Date math
│  │                                            - Example: .plus({ days: 7 })
│  │
│  └─ Complex date logic? ─────────────────────> **Code Node**
│                                               - Business days
│                                               - Timezone conversion
│
└─ **Special Transformations**
   │
   ├─ HTML/XML parsing? ─────────────────────> **HTML Node** / **XML Node**
   │                                            - Extract: From markup
   │                                            - Query: CSS selectors, XPath
   │
   ├─ Binary file operations? ───────────────> **Move Binary Data Node**
   │                                            - Convert: Binary ↔ JSON
   │                                            - Access: File data
   │
   ├─ Compress/decompress? ──────────────────> **Compression Node**
   │                                            - Formats: gzip, zip
   │                                            - Operation: Compress/decompress
   │
   └─ Encrypt/decrypt? ───────────────────────> **Crypto Node**
                                                - Operations: Hash, encrypt, decrypt
                                                - Algorithms: MD5, SHA, AES
```

### Quick Reference

| Transformation Type | Best Node | Use When |
|---------------------|-----------|----------|
| Add/rename fields | Set Node | Simple field operations |
| Custom logic | Code Node | Complex transformations |
| Filter items | Filter Node | Conditional removal |
| Remove duplicates | Remove Duplicates | Deduplication needed |
| Sort data | Sort Node | Ordering required |
| Calculate stats | Aggregate Node | Sum, average, count |
| Combine data | Merge Node | Multiple data sources |
| Process in batches | Split In Batches | Rate limiting needed |
| Array flattening | Split Out Node | Array to items |
| Text extraction | Code Node | Regex patterns |
| Date formatting | Set Node | Date/time operations |
| HTML parsing | HTML Node | Web scraping |

---

## 3. Communication Node Selection

### Decision Tree: Which Communication Node Should I Use?

```
START: How do you need to communicate?
│
├─ **Email**
│  │
│  ├─ Send email?
│  │  │
│  │  ├─ Gmail account? ──────────────────────> **Gmail Node**
│  │  │                                         - Best for: Gmail sending
│  │  │                                         - Features: Rich formatting, attachments
│  │  │                                         - Auth: OAuth2
│  │  │
│  │  ├─ Microsoft 365? ──────────────────────> **Microsoft Outlook Node**
│  │  │                                         - Best for: Office 365
│  │  │                                         - Features: Calendar, contacts
│  │  │
│  │  ├─ SendGrid/Mailgun? ───────────────────> **[Service] Node**
│  │  │                                         - Best for: Transactional email
│  │  │                                         - Features: Templates, tracking
│  │  │
│  │  └─ Any SMTP server? ────────────────────> **Email Send Node** (SMTP)
│  │                                            - Universal: Any email server
│  │                                            - Configuration: SMTP settings
│  │
│  └─ Read email?
│     │
│     ├─ Gmail? ──────────────────────────────> **Gmail Node**
│     │                                         - Operations: Read, search, labels
│     │                                         - Download: Attachments
│     │
│     ├─ Microsoft 365? ──────────────────────> **Microsoft Outlook Node**
│     │                                         - Operations: Read, search, folders
│     │
│     └─ IMAP server? ────────────────────────> **Email Read (IMAP) Node**
│                                               - Universal: Any IMAP server
│
├─ **Chat / Messaging**
│  │
│  ├─ Send Slack message?
│  │  │
│  │  ├─ Simple text message? ────────────────> **Slack Node** (post message)
│  │  │                                         - Best for: Quick notifications
│  │  │                                         - Features: Channels, DMs, formatting
│  │  │
│  │  ├─ Rich message with buttons? ──────────> **Slack Node** (post message + blocks)
│  │  │                                         - Features: Interactive elements
│  │  │                                         - Use: Block Kit Builder
│  │  │
│  │  ├─ Update existing message? ────────────> **Slack Node** (update message)
│  │  │                                         - Requires: Message ID
│  │  │                                         - Use case: Status updates
│  │  │
│  │  └─ Upload file? ────────────────────────> **Slack Node** (upload file)
│  │                                            - Types: Images, PDFs, CSVs
│  │
│  ├─ Send Discord message? ──────────────────> **Discord Node**
│  │                                            - Features: Channels, embeds
│  │                                            - Webhooks: For simple posting
│  │
│  ├─ Send Teams message? ────────────────────> **Microsoft Teams Node**
│  │                                            - Best for: Office 365 orgs
│  │                                            - Features: Channels, chats
│  │
│  ├─ Send Telegram message? ─────────────────> **Telegram Node**
│  │                                            - Features: Bots, groups
│  │                                            - Use: Bot token
│  │
│  ├─ Send WhatsApp message? ─────────────────> **Twilio Node** (WhatsApp)
│  │                                            - Via: Twilio API
│  │                                            - Business: Account required
│  │
│  └─ Send SMS? ──────────────────────────────> **Twilio Node** (SMS)
│                                               - Best for: Text messages
│                                               - Alternative: AWS SNS
│
├─ **Voice / Video**
│  │
│  ├─ Make phone call? ───────────────────────> **Twilio Node** (voice)
│  │                                            - Features: Calls, recordings
│  │                                            - TwiML: Call scripts
│  │
│  ├─ Send voicemail? ────────────────────────> **Twilio Node** (recording)
│  │                                            - Upload: Audio file
│  │
│  ├─ Schedule meeting? ───────────────────────> **Zoom/Google Meet Node**
│  │                                            - Create: Video meetings
│  │                                            - Features: Calendar integration
│  │
│  └─ Create calendar event? ─────────────────> **Google Calendar Node**
│                                               - Events: Meetings, reminders
│                                               - Invites: Add attendees
│
├─ **Social Media**
│  │
│  ├─ Post to Twitter? ───────────────────────> **Twitter Node**
│  │                                            - Operations: Tweet, reply, DM
│  │                                            - Media: Images, videos
│  │
│  ├─ Post to LinkedIn? ──────────────────────> **LinkedIn Node**
│  │                                            - Features: Posts, comments
│  │                                            - Scope: Personal/Company pages
│  │
│  ├─ Post to Facebook? ───────────────────────> **Facebook Node**
│  │                                            - Operations: Posts, comments
│  │                                            - Pages: Personal/Business
│  │
│  └─ Post to Instagram? ──────────────────────> **HTTP Request Node** (Graph API)
│                                               - Via: Facebook Graph API
│                                               - Requirements: Business account
│
├─ **Push Notifications**
│  │
│  ├─ Web push notification? ─────────────────> **OneSignal Node** / **Pusher Node**
│  │                                            - Platforms: Web, mobile
│  │                                            - Targeting: User segments
│  │
│  ├─ Mobile push (iOS/Android)? ─────────────> **Firebase Node**
│  │                                            - Features: FCM messaging
│  │                                            - Platforms: iOS, Android
│  │
│  └─ Desktop notification? ───────────────────> **Pushover Node** / **Pushbullet Node**
│                                               - Platforms: Desktop, mobile
│
├─ **Internal Notifications**
│  │
│  ├─ Alert team in Slack/Teams? ─────────────> **Slack/Teams Node**
│  │                                            - Best for: Team alerts
│  │                                            - Channels: #alerts, #monitoring
│  │
│  ├─ Page on-call engineer? ─────────────────> **PagerDuty Node**
│  │                                            - Best for: Incident response
│  │                                            - Features: Escalation policies
│  │
│  ├─ Create support ticket? ──────────────────> **Zendesk/Jira Node**
│  │                                            - Features: Issue tracking
│  │                                            - Assignment: To team members
│  │
│  └─ Log to monitoring system? ───────────────> **HTTP Request Node**
│                                               - Services: Datadog, New Relic
│                                               - Metrics: Custom events
│
└─ **Webhook / API Callback**
   │
   ├─ Call webhook URL? ─────────────────────> **HTTP Request Node**
   │                                            - Method: POST/PUT
   │                                            - Payload: JSON data
   │
   ├─ Return data to webhook caller? ────────> **Respond to Webhook Node**
   │                                            - Use with: Webhook Trigger
   │                                            - Custom: Response format
   │
   └─ Call external API? ────────────────────> **HTTP Request Node**
                                                - Custom: API integration
                                                - Auth: API key, OAuth
```

### Quick Reference

| Communication Type | Best Node | Use When |
|--------------------|-----------|----------|
| Gmail | Gmail Node | Google Workspace |
| Generic email | Email Send (SMTP) | Any email server |
| Slack | Slack Node | Team collaboration |
| Discord | Discord Node | Community/gaming |
| SMS | Twilio Node | Text messaging |
| Phone calls | Twilio Node | Voice communication |
| Push notifications | OneSignal/Firebase | Mobile/web apps |
| Social media | Platform-specific nodes | Social posting |
| PagerDuty | PagerDuty Node | Incident management |
| Webhook | HTTP Request Node | API callbacks |

---

## 4. Storage Node Selection

### Decision Tree: Which Storage Node Should I Use?

```
START: Where do you need to store data?
│
├─ **Cloud Storage**
│  │
│  ├─ Store files?
│  │  │
│  │  ├─ Google Drive? ──────────────────────> **Google Drive Node**
│  │  │                                         - Best for: Google Workspace
│  │  │                                         - Features: Folders, sharing
│  │  │                                         - Operations: Upload, download, list
│  │  │
│  │  ├─ Dropbox? ───────────────────────────> **Dropbox Node**
│  │  │                                         - Best for: File sync
│  │  │                                         - Features: Sharing, versioning
│  │  │
│  │  ├─ AWS S3? ────────────────────────────> **AWS S3 Node**
│  │  │                                         - Best for: Large-scale storage
│  │  │                                         - Features: Buckets, ACLs
│  │  │                                         - Cost: Pay per GB
│  │  │
│  │  ├─ Microsoft OneDrive? ─────────────────> **Microsoft OneDrive Node**
│  │  │                                         - Best for: Office 365
│  │  │                                         - Integration: Office apps
│  │  │
│  │  └─ Generic cloud storage? ──────────────> **HTTP Request Node** (API)
│  │                                            - Custom: Cloud provider API
│  │
│  └─ Store documents?
│     │
│     ├─ Google Docs? ───────────────────────> **Google Docs Node**
│     │                                         - Create/update: Documents
│     │                                         - Format: Rich text
│     │
│     ├─ Notion? ────────────────────────────> **Notion Node**
│     │                                         - Best for: Knowledge base
│     │                                         - Features: Pages, databases
│     │
│     └─ Confluence? ─────────────────────────> **Confluence Node**
│                                               - Best for: Team wiki
│                                               - Features: Spaces, pages
│
├─ **Spreadsheets**
│  │
│  ├─ Google Sheets?
│  │  │
│  │  ├─ Append rows? ───────────────────────> **Google Sheets Node** (append)
│  │  │                                         - Best for: Logging data
│  │  │                                         - Operation: Add to bottom
│  │  │
│  │  ├─ Update specific rows? ──────────────> **Google Sheets Node** (update)
│  │  │                                         - Operation: Update by ID/row
│  │  │                                         - Match: By column value
│  │  │
│  │  ├─ Read data? ─────────────────────────> **Google Sheets Node** (read)
│  │  │                                         - Operation: Get rows
│  │  │                                         - Options: Range, filter
│  │  │
│  │  └─ Complex operations? ─────────────────> **Google Sheets Node** (lookup/upsert)
│  │                                            - Lookup: Find specific rows
│  │                                            - Upsert: Update or insert
│  │
│  ├─ Microsoft Excel?
│  │  │
│  │  ├─ Excel Online? ──────────────────────> **Microsoft Excel Node**
│  │  │                                         - Office 365 only
│  │  │                                         - Operations: Similar to Sheets
│  │  │
│  │  └─ Local Excel? ───────────────────────> **Spreadsheet File Node**
│  │                                            - Read/write: .xlsx files
│  │                                            - Local: File system
│  │
│  └─ Airtable? ──────────────────────────────> **Airtable Node**
│                                               - Best for: Structured data + UI
│                                               - Features: Views, formulas, linking
│
├─ **Databases**
│  │
│  ├─ SQL Database?
│  │  │
│  │  ├─ PostgreSQL? ────────────────────────> **Postgres Node**
│  │  │                                         - Best for: Relational data
│  │  │                                         - Operations: Query, insert, update
│  │  │                                         - Features: Transactions, triggers
│  │  │
│  │  ├─ MySQL/MariaDB? ─────────────────────> **MySQL Node**
│  │  │                                         - Best for: Web applications
│  │  │                                         - Compatible: MariaDB
│  │  │
│  │  ├─ Microsoft SQL Server? ───────────────> **Microsoft SQL Node**
│  │  │                                         - Best for: Windows environments
│  │  │                                         - Enterprise: SQL Server features
│  │  │
│  │  └─ SQLite? ─────────────────────────────> **SQLite Node**
│  │                                            - Best for: Local/embedded DB
│  │                                            - File-based: Single file
│  │
│  ├─ NoSQL Database?
│  │  │
│  │  ├─ MongoDB? ───────────────────────────> **MongoDB Node**
│  │  │                                         - Best for: Document storage
│  │  │                                         - Features: Flexible schema
│  │  │                                         - Operations: CRUD, aggregation
│  │  │
│  │  ├─ Redis? ─────────────────────────────> **Redis Node**
│  │  │                                         - Best for: Caching, queues
│  │  │                                         - Types: Key-value, sets, lists
│  │  │                                         - Speed: In-memory
│  │  │
│  │  ├─ Firebase? ─────────────────────────> **Firebase Firestore Node**
│  │  │                                         - Best for: Real-time apps
│  │  │                                         - Features: Auto-sync, offline
│  │  │
│  │  └─ Supabase? ─────────────────────────> **Supabase Node**
│  │                                            - Best for: Postgres + realtime
│  │                                            - Features: Auth, storage
│  │
│  └─ Graph Database?
│     │
│     ├─ Neo4j? ──────────────────────────────> **Neo4j Node**
│     │                                         - Best for: Connected data
│     │                                         - Query: Cypher language
│     │
│     └─ Other graph DB? ─────────────────────> **HTTP Request Node**
│                                               - Custom: Graph DB API
│
├─ **CRM / Business Tools**
│  │
│  ├─ Salesforce? ─────────────────────────────> **Salesforce Node**
│  │                                            - Operations: Leads, contacts, opportunities
│  │                                            - Features: Custom objects
│  │
│  ├─ HubSpot? ────────────────────────────────> **HubSpot Node**
│  │                                            - Operations: Contacts, deals, tickets
│  │                                            - Marketing: Campaigns, forms
│  │
│  ├─ Pipedrive? ──────────────────────────────> **Pipedrive Node**
│  │                                            - Best for: Sales pipeline
│  │                                            - Features: Deals, activities
│  │
│  └─ Zoho CRM? ───────────────────────────────> **Zoho CRM Node**
│                                               - Operations: Modules, records
│
├─ **Project Management**
│  │
│  ├─ Jira? ───────────────────────────────────> **Jira Node**
│  │                                            - Operations: Issues, projects
│  │                                            - Features: Workflow, sprints
│  │
│  ├─ Asana? ──────────────────────────────────> **Asana Node**
│  │                                            - Operations: Tasks, projects
│  │                                            - Features: Sections, tags
│  │
│  ├─ Trello? ─────────────────────────────────> **Trello Node**
│  │                                            - Operations: Cards, boards
│  │                                            - Features: Lists, labels
│  │
│  ├─ ClickUp? ────────────────────────────────> **ClickUp Node**
│  │                                            - Operations: Tasks, spaces
│  │                                            - Features: Custom fields
│  │
│  └─ Monday.com? ─────────────────────────────> **Monday Node**
│                                               - Operations: Items, boards
│                                               - Features: Columns, groups
│
├─ **E-commerce**
│  │
│  ├─ Shopify? ────────────────────────────────> **Shopify Node**
│  │                                            - Operations: Products, orders
│  │                                            - Features: Inventory, customers
│  │
│  ├─ WooCommerce? ────────────────────────────> **WooCommerce Node**
│  │                                            - Operations: Products, orders
│  │                                            - WordPress: Integration
│  │
│  ├─ Stripe? ─────────────────────────────────> **Stripe Node**
│  │                                            - Operations: Charges, customers
│  │                                            - Features: Subscriptions
│  │
│  └─ PayPal? ─────────────────────────────────> **PayPal Node**
│                                               - Operations: Payments, invoices
│
└─ **Local Storage**
   │
   ├─ Local file system? ────────────────────> **Write/Read Binary File Node**
   │                                            - Operations: Read, write files
   │                                            - Path: Local filesystem
   │                                            - Use case: Self-hosted n8n
   │
   ├─ Temporary storage? ────────────────────> **Sticky Note Node**
   │                                            - Scope: Workflow execution
   │                                            - Lifetime: Until workflow ends
   │                                            - Use case: Passing data between nodes
   │
   └─ In-memory cache? ───────────────────────> **Redis Node**
                                                - Best for: Temporary caching
                                                - TTL: Expiration support
```

### Quick Reference

| Storage Type | Best Node | Use When |
|--------------|-----------|----------|
| Google Sheets | Google Sheets Node | Spreadsheet data, logging |
| Airtable | Airtable Node | Structured data + UI |
| PostgreSQL | Postgres Node | Relational database |
| MongoDB | MongoDB Node | Document database |
| Redis | Redis Node | Caching, queues |
| Google Drive | Google Drive Node | File storage |
| AWS S3 | AWS S3 Node | Large file storage |
| Salesforce | Salesforce Node | CRM data |
| HubSpot | HubSpot Node | Marketing/CRM |
| Jira | Jira Node | Issue tracking |
| Notion | Notion Node | Knowledge base |
| Shopify | Shopify Node | E-commerce |
| Local files | Read/Write Binary | Self-hosted n8n |

---

## General Decision-Making Tips

### 1. Start Simple
- Use basic nodes first (Set, IF, HTTP Request)
- Move to specialized nodes as needs grow
- Code node is powerful but harder to maintain

### 2. Consider Integration
- Use native nodes when available (better support)
- HTTP Request node for custom APIs
- Check n8n integrations directory first

### 3. Think About Scale
- Batch processing for large datasets
- Rate limiting for API calls
- Caching for repeated data access

### 4. Security Matters
- Use credentials manager (never hardcode)
- Validate input data
- Sanitize outputs

### 5. Error Handling
- Always add error handling to critical nodes
- Use retry logic for transient failures
- Log errors for debugging

### 6. Performance
- Minimize data passed between nodes
- Use filters early in workflow
- Consider async execution

---

## Common Patterns

### Pattern: Load → Transform → Store

```
Trigger → Fetch Data → Transform (Set/Code) → Store (DB/Sheets) → Notify
```

**When to Use**: Data sync, ETL pipelines

### Pattern: Webhook → Validate → Route → Process

```
Webhook → Validate (IF) → Route (Switch) → Process → Respond
```

**When to Use**: API endpoints, form processing

### Pattern: Schedule → Batch → Report

```
Schedule → Fetch → Split Batches → Process → Aggregate → Send Report
```

**When to Use**: Regular reports, batch jobs

### Pattern: Monitor → Alert → Remediate

```
Schedule → Check Health → IF (unhealthy) → Alert → Fix → Verify
```

**When to Use**: Monitoring, auto-remediation

---

## Next Steps

After choosing your nodes:
1. Check node documentation: `get_node_documentation`
2. Find examples: `search_templates`
3. Validate configuration: `validate_node_operation`
4. Test with sample data
5. Add error handling
6. Deploy to production

## Resources

- [n8n Node Reference](https://docs.n8n.io/integrations/builtin/)
- [Workflow Creation Guides](./WORKFLOW_CREATION_GUIDES.md)
- [Common Mistakes](./COMMON_WORKFLOW_MISTAKES.md)
- [Template Library](./TEMPLATE_USAGE_GUIDE.md)
