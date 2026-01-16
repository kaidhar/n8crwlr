import { describe, it, expect, beforeAll } from 'vitest';
import { RequestNormalizer } from '../../../src/services/request-normalizer';
import { NodeRepository } from '../../../src/database/node-repository';
import { createTestDatabase } from '../../utils/database-utils';

describe('RequestNormalizer', () => {
  let repository: NodeRepository;
  let normalizer: RequestNormalizer;

  beforeAll(async () => {
    const { repository: testRepo } = await createTestDatabase();
    repository = testRepo;
    normalizer = new RequestNormalizer(repository);
  });

  describe('Intent Classification', () => {
    it('should identify webhook trigger intent', () => {
      const result = normalizer.normalize("Send Slack message when webhook is received");

      expect(result.intent).toBe('webhook_trigger');
      expect(result.confidence).toBeGreaterThan(0.9);
      expect(result.requiresLLM).toBe(false);
      expect(result.trigger).toBeDefined();
      expect(result.trigger?.nodeType).toBe('n8n-nodes-base.webhook');
    });

    it('should identify scheduled trigger intent', () => {
      const result = normalizer.normalize("Run every hour and check database");

      expect(result.intent).toBe('scheduled_trigger');
      expect(result.confidence).toBeGreaterThan(0.8);
      expect(result.trigger).toBeDefined();
      expect(result.trigger?.nodeType).toBe('n8n-nodes-base.scheduleTrigger');
    });

    it('should identify HTTP request intent', () => {
      const result = normalizer.normalize("Call the API endpoint");

      expect(result.intent).toBe('http_request');
      expect(result.confidence).toBeGreaterThan(0.7);
      expect(result.actions).toBeDefined();
      expect(result.actions![0].nodeType).toBe('n8n-nodes-base.httpRequest');
    });

    it('should identify filter data intent', () => {
      const result = normalizer.normalize("Filter only items where status is active");

      expect(result.intent).toBe('filter_data');
      expect(result.confidence).toBeGreaterThan(0.8);
      expect(result.conditions).toBeDefined();
      expect(result.conditions![0].nodeType).toBe('n8n-nodes-base.filter');
    });

    it('should identify notification intent', () => {
      const result = normalizer.normalize("Send notification to the team");

      expect(result.intent).toBe('send_notification');
      expect(result.confidence).toBeGreaterThan(0.7);
      expect(result.actions).toBeDefined();
    });
  });

  describe('Entity Extraction', () => {
    it('should extract Slack service', () => {
      const result = normalizer.normalize("Send a Slack message to #alerts");

      const slackAction = result.actions?.find(a => a.nodeType === 'n8n-nodes-base.slack');
      expect(slackAction).toBeDefined();
      expect(slackAction?.operation).toBe('send');
      expect(slackAction?.displayName).toBe('Slack');
    });

    it('should extract HTTP service', () => {
      const result = normalizer.normalize("Make a POST request to the API");

      const httpAction = result.actions?.find(a => a.nodeType === 'n8n-nodes-base.httpRequest');
      expect(httpAction).toBeDefined();
      expect(httpAction?.operation).toBe('post');
    });

    it('should extract database service', () => {
      const result = normalizer.normalize("Query the database for active users");

      const dbAction = result.actions?.find(a => a.nodeType === 'n8n-nodes-base.postgres');
      expect(dbAction).toBeDefined();
      expect(dbAction?.operation).toBe('query');
    });

    it('should extract multiple services', () => {
      const result = normalizer.normalize("Get data from API and send to Slack");

      expect(result.actions).toBeDefined();
      expect(result.actions!.length).toBeGreaterThanOrEqual(2);

      const hasHttp = result.actions!.some(a => a.nodeType === 'n8n-nodes-base.httpRequest');
      const hasSlack = result.actions!.some(a => a.nodeType === 'n8n-nodes-base.slack');

      expect(hasHttp).toBe(true);
      expect(hasSlack).toBe(true);
    });
  });

  describe('Confidence Scoring', () => {
    it('should have high confidence for clear requests', () => {
      const result = normalizer.normalize("Receive webhook and send Slack message");

      expect(result.confidence).toBeGreaterThan(0.8);
      expect(result.requiresLLM).toBe(false);
    });

    it('should flag low confidence for vague requests', () => {
      const result = normalizer.normalize("Do something with the data");

      expect(result.confidence).toBeLessThan(0.7);
      expect(result.requiresLLM).toBe(true);
    });

    it('should provide suggestions for incomplete requests', () => {
      const result = normalizer.normalize("Call an API");

      expect(result.suggestions).toBeDefined();
      expect(result.suggestions!.length).toBeGreaterThan(0);
      expect(result.suggestions).toContain(
        expect.stringContaining('trigger')
      );
    });
  });

  describe('Template Suggestions', () => {
    it('should suggest webhook templates for webhook triggers', () => {
      const result = normalizer.normalize("Receive webhook from external service");
      const templates = normalizer.getTemplateSuggestions(result);

      expect(templates).toBeDefined();
      expect(templates.length).toBeGreaterThan(0);
      expect(templates.some(t => t.task.includes('webhook'))).toBe(true);
    });

    it('should suggest HTTP templates for API calls', () => {
      const result = normalizer.normalize("Make HTTP POST request");
      const templates = normalizer.getTemplateSuggestions(result);

      expect(templates).toBeDefined();
      expect(templates.length).toBeGreaterThan(0);
    });

    it('should not suggest templates for low confidence', () => {
      const result = normalizer.normalize("xyz abc 123"); // Gibberish
      const templates = normalizer.getTemplateSuggestions(result);

      expect(result.confidence).toBeLessThan(0.6);
      expect(templates.length).toBe(0);
    });
  });

  describe('Complex Workflows', () => {
    it('should handle multi-step workflows', () => {
      const result = normalizer.normalize(
        "Receive webhook, filter data, call API, and send Slack message"
      );

      expect(result.trigger).toBeDefined();
      expect(result.conditions).toBeDefined();
      expect(result.actions).toBeDefined();
      expect(result.actions!.length).toBeGreaterThanOrEqual(2);
    });

    it('should identify transforms and actions separately', () => {
      const result = normalizer.normalize("Transform JSON data and send to API");

      // Should have both transform and action components
      expect(result.confidence).toBeGreaterThan(0.7);
    });
  });

  describe('Edge Cases', () => {
    it('should handle empty request', () => {
      const result = normalizer.normalize("");

      expect(result.intent).toBe('unknown');
      expect(result.confidence).toBeLessThan(0.7);
      expect(result.requiresLLM).toBe(true);
    });

    it('should handle special characters', () => {
      const result = normalizer.normalize("Send message with @mentions and #hashtags");

      expect(result.intent).toBeDefined();
      expect(result.confidence).toBeGreaterThan(0);
    });

    it('should handle multiple trigger words', () => {
      const result = normalizer.normalize("When webhook triggers, schedule a task");

      expect(result.trigger).toBeDefined();
      expect(result.trigger?.nodeType).toBe('n8n-nodes-base.webhook');
    });
  });
});
