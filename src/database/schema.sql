-- Ultra-simple schema for MVP
CREATE TABLE IF NOT EXISTS nodes (
  node_type TEXT PRIMARY KEY,
  package_name TEXT NOT NULL,
  display_name TEXT NOT NULL,
  description TEXT,
  category TEXT,
  development_style TEXT CHECK(development_style IN ('declarative', 'programmatic')),
  is_ai_tool INTEGER DEFAULT 0,
  is_ai_agent INTEGER DEFAULT 0,
  ai_node_type TEXT,
  is_trigger INTEGER DEFAULT 0,
  is_webhook INTEGER DEFAULT 0,
  is_versioned INTEGER DEFAULT 0,
  version TEXT,
  documentation TEXT,
  properties_schema TEXT,
  operations TEXT,
  credentials_required TEXT,
  outputs TEXT, -- JSON array of output definitions
  output_names TEXT, -- JSON array of output names
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Minimal indexes for performance
CREATE INDEX IF NOT EXISTS idx_package ON nodes(package_name);
CREATE INDEX IF NOT EXISTS idx_ai_tool ON nodes(is_ai_tool);
CREATE INDEX IF NOT EXISTS idx_ai_agent ON nodes(is_ai_agent);
CREATE INDEX IF NOT EXISTS idx_ai_node_type ON nodes(ai_node_type);
CREATE INDEX IF NOT EXISTS idx_category ON nodes(category);

-- Templates table for n8n workflow templates
CREATE TABLE IF NOT EXISTS templates (
  id INTEGER PRIMARY KEY,
  workflow_id INTEGER UNIQUE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  author_name TEXT,
  author_username TEXT,
  author_verified INTEGER DEFAULT 0,
  nodes_used TEXT, -- JSON array of node types
  workflow_json TEXT, -- Complete workflow JSON (deprecated, use workflow_json_compressed)
  workflow_json_compressed TEXT, -- Compressed workflow JSON (base64 encoded gzip)
  categories TEXT, -- JSON array of categories
  views INTEGER DEFAULT 0,
  created_at DATETIME,
  updated_at DATETIME,
  url TEXT,
  scraped_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  metadata_json TEXT, -- Structured metadata from OpenAI (JSON)
  metadata_generated_at DATETIME, -- When metadata was generated

  -- New fields for Phase 2 enhancement (workflow dump integration)
  source TEXT DEFAULT 'n8n_io' CHECK(source IN ('n8n_io', 'training_dataset')),
  prompt TEXT, -- Original natural language prompt (from training datasets)
  prompt_cleaned TEXT, -- Cleaned version of prompt for display
  node_count INTEGER, -- Number of nodes in workflow
  ai_nodes TEXT, -- JSON array of AI/LangChain nodes used
  complexity TEXT CHECK(complexity IN ('simple', 'moderate', 'advanced')),
  estimated_setup_minutes INTEGER, -- Estimated setup time in minutes
  required_services TEXT, -- JSON array of required external services
  use_cases TEXT, -- JSON array of use cases
  tags TEXT, -- JSON array of tags
  workflow_hash TEXT, -- SHA256 hash for deduplication

  -- Phase 2.1G: Curation fields
  featured INTEGER DEFAULT 0, -- 1 if template is in featured collection
  collection TEXT -- Comma-separated collection tags: 'beginner', 'advanced', 'ai', 'slack', etc.
);

-- Templates indexes
CREATE INDEX IF NOT EXISTS idx_template_nodes ON templates(nodes_used);
CREATE INDEX IF NOT EXISTS idx_template_updated ON templates(updated_at);
CREATE INDEX IF NOT EXISTS idx_template_name ON templates(name);
CREATE INDEX IF NOT EXISTS idx_template_metadata ON templates(metadata_generated_at);

-- Phase 2 indexes for enhanced search
CREATE INDEX IF NOT EXISTS idx_template_source ON templates(source);
CREATE INDEX IF NOT EXISTS idx_template_complexity ON templates(complexity);
CREATE INDEX IF NOT EXISTS idx_template_node_count ON templates(node_count);
CREATE INDEX IF NOT EXISTS idx_template_hash ON templates(workflow_hash);
CREATE INDEX IF NOT EXISTS idx_template_tags ON templates(tags);

-- Phase 2.1G: Curation indexes
CREATE INDEX IF NOT EXISTS idx_template_featured ON templates(featured);
CREATE INDEX IF NOT EXISTS idx_template_collection ON templates(collection);

-- Note: FTS5 tables are created conditionally at runtime if FTS5 is supported
-- FTS5 will include: name, description, prompt_cleaned, tags for full-text search
-- See template-repository.ts initializeFTS5() method

-- Package version tracking table (Phase 5: Automation)
CREATE TABLE IF NOT EXISTS package_versions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  package_name TEXT NOT NULL,
  version TEXT NOT NULL,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  node_count INTEGER DEFAULT 0,
  notes TEXT
);

CREATE INDEX IF NOT EXISTS idx_package_versions_name ON package_versions(package_name);
CREATE INDEX IF NOT EXISTS idx_package_versions_updated ON package_versions(updated_at DESC);