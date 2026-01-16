/**
 * Cloudflare D1 Database Adapter
 *
 * Implements the DatabaseAdapter interface for Cloudflare D1,
 * providing SQLite-compatible database operations in Workers runtime.
 */

export class CloudflareD1Adapter {
  private db: D1Database;

  constructor(db: D1Database) {
    this.db = db;
  }

  /**
   * Execute a SELECT query and return all results
   */
  async all<T = any>(sql: string, params: any[] = []): Promise<T[]> {
    try {
      const stmt = this.db.prepare(sql);
      const result = await stmt.bind(...params).all<T>();

      if (!result.success) {
        throw new Error(`D1 query failed: ${result.error || 'Unknown error'}`);
      }

      return result.results || [];
    } catch (error) {
      console.error('D1 all() error:', error);
      throw error;
    }
  }

  /**
   * Execute a SELECT query and return first result
   */
  async get<T = any>(sql: string, params: any[] = []): Promise<T | null> {
    try {
      const stmt = this.db.prepare(sql);
      const result = await stmt.bind(...params).first<T>();

      return result || null;
    } catch (error) {
      console.error('D1 get() error:', error);
      throw error;
    }
  }

  /**
   * Execute an INSERT, UPDATE, or DELETE query
   */
  async run(sql: string, params: any[] = []): Promise<{ changes: number; lastInsertRowid: number }> {
    try {
      const stmt = this.db.prepare(sql);
      const result = await stmt.bind(...params).run();

      if (!result.success) {
        throw new Error(`D1 query failed: ${result.error || 'Unknown error'}`);
      }

      return {
        changes: result.meta?.changes || 0,
        lastInsertRowid: result.meta?.last_row_id || 0,
      };
    } catch (error) {
      console.error('D1 run() error:', error);
      throw error;
    }
  }

  /**
   * Execute a prepared statement (alternative syntax)
   */
  prepare(sql: string) {
    return new D1PreparedStatement(this.db, sql);
  }

  /**
   * Execute multiple statements in batch
   * Note: D1 doesn't support transactions, so this executes statements sequentially
   */
  async batch(statements: Array<{ sql: string; params: any[] }>): Promise<any[]> {
    const results = [];

    for (const stmt of statements) {
      const result = await this.run(stmt.sql, stmt.params);
      results.push(result);
    }

    return results;
  }

  /**
   * Close the database connection (no-op for D1)
   */
  close(): void {
    // D1 connections are managed by Cloudflare Workers runtime
    // No explicit close needed
  }

  // ====================
  // Node-specific methods
  // ====================

  /**
   * Get node by type
   */
  async getNodeByType(nodeType: string): Promise<any> {
    const sql = `
      SELECT * FROM nodes
      WHERE node_type = ?
      LIMIT 1
    `;

    return await this.get(sql, [nodeType]);
  }

  /**
   * Search nodes by name or type
   */
  async searchNodes(query: string, limit: number = 20): Promise<any[]> {
    // Use FTS5 if available
    const sql = `
      SELECT * FROM nodes_fts
      WHERE nodes_fts MATCH ?
      LIMIT ?
    `;

    try {
      return await this.all(sql, [query, limit]);
    } catch (error) {
      // Fallback to LIKE search if FTS5 not available
      const fallbackSql = `
        SELECT * FROM nodes
        WHERE node_type LIKE ? OR display_name LIKE ? OR description LIKE ?
        LIMIT ?
      `;

      const likeQuery = `%${query}%`;
      return await this.all(fallbackSql, [likeQuery, likeQuery, likeQuery, limit]);
    }
  }

  /**
   * List all nodes with pagination
   */
  async listNodes(limit: number = 100, offset: number = 0): Promise<any[]> {
    const sql = `
      SELECT * FROM nodes
      ORDER BY display_name ASC
      LIMIT ? OFFSET ?
    `;

    return await this.all(sql, [limit, offset]);
  }

  /**
   * Get node count
   */
  async getNodeCount(): Promise<number> {
    const sql = `SELECT COUNT(*) as count FROM nodes`;
    const result = await this.get<{ count: number }>(sql);

    return result?.count || 0;
  }

  // ====================
  // Template-specific methods
  // ====================

  /**
   * Get template by ID
   */
  async getTemplateById(id: number): Promise<any> {
    const sql = `SELECT * FROM templates WHERE id = ?`;
    return await this.get(sql, [id]);
  }

  /**
   * Search templates
   */
  async searchTemplates(query: string, limit: number = 10): Promise<any[]> {
    const sql = `
      SELECT * FROM templates
      WHERE name LIKE ? OR description LIKE ?
      LIMIT ?
    `;

    const likeQuery = `%${query}%`;
    return await this.all(sql, [likeQuery, likeQuery, limit]);
  }

  /**
   * Get templates by category
   */
  async getTemplatesByCategory(category: string, limit: number = 10): Promise<any[]> {
    const sql = `
      SELECT * FROM templates
      WHERE category = ?
      LIMIT ?
    `;

    return await this.all(sql, [category, limit]);
  }
}

/**
 * Wrapper class for D1 prepared statements
 */
class D1PreparedStatement {
  private db: D1Database;
  private sql: string;

  constructor(db: D1Database, sql: string) {
    this.db = db;
    this.sql = sql;
  }

  /**
   * Bind parameters and execute query
   */
  bind(...params: any[]) {
    return {
      all: async <T = any>(): Promise<T[]> => {
        const stmt = this.db.prepare(this.sql);
        const result = await stmt.bind(...params).all<T>();

        if (!result.success) {
          throw new Error(`D1 query failed: ${result.error || 'Unknown error'}`);
        }

        return result.results || [];
      },

      first: async <T = any>(): Promise<T | null> => {
        const stmt = this.db.prepare(this.sql);
        const result = await stmt.bind(...params).first<T>();

        return result || null;
      },

      run: async (): Promise<{ changes: number; lastInsertRowid: number }> => {
        const stmt = this.db.prepare(this.sql);
        const result = await stmt.bind(...params).run();

        if (!result.success) {
          throw new Error(`D1 query failed: ${result.error || 'Unknown error'}`);
        }

        return {
          changes: result.meta?.changes || 0,
          lastInsertRowid: result.meta?.last_row_id || 0,
        };
      },
    };
  }

  /**
   * Execute query without parameters
   */
  async get<T = any>(): Promise<T | null> {
    const stmt = this.db.prepare(this.sql);
    const result = await stmt.first<T>();

    return result || null;
  }

  async all<T = any>(): Promise<T[]> {
    const stmt = this.db.prepare(this.sql);
    const result = await stmt.all<T>();

    if (!result.success) {
      throw new Error(`D1 query failed: ${result.error || 'Unknown error'}`);
    }

    return result.results || [];
  }
}
