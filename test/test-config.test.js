import { strict as assert } from 'assert';
import fullstack from '../src/index.js';

describe('ESLint Config Fullstack Tests', () => {
  describe('Configuration Loading', () => {
    it('should load configuration without errors', () => {
      assert.ok(fullstack, 'Configuration should load successfully');
      assert.ok(fullstack.configs, 'Configs object should exist');
    });

    it('should have correct number of configurations', () => {
      const configNames = Object.keys(fullstack.configs);
      assert.strictEqual(configNames.length, 13, 'Should have 13 configurations');
    });

    it('should export all expected configurations', () => {
      const expectedConfigs = [
        'base',
        'typescript',
        'node',
        'react',
        'prettier',
        'ignores',
        'recommended',
        'recommended-typescript',
        'recommended-node',
        'recommended-node-typescript',
        'recommended-react',
        'recommended-react-typescript',
        'recommended-fullstack'
      ];

      expectedConfigs.forEach(configName => {
        assert.ok(fullstack.configs[configName], `Should have ${configName} configuration`);
      });
    });
  });

  describe('Individual Module Configurations', () => {
    it('base config should have correct structure', () => {
      const baseConfig = fullstack.configs.base;
      assert.ok(baseConfig.name, 'Base config should have name');
      assert.ok(baseConfig.languageOptions, 'Base config should have languageOptions');
      assert.ok(baseConfig.plugins, 'Base config should have plugins');
      assert.ok(baseConfig.rules, 'Base config should have rules');
    });

    it('typescript config should target TypeScript files', () => {
      const tsConfig = fullstack.configs.typescript;
      assert.ok(tsConfig.files, 'TypeScript config should have files pattern');
      assert.ok(tsConfig.languageOptions.parser, 'TypeScript config should have parser');
      assert.ok(tsConfig.plugins['@typescript-eslint'], 'TypeScript config should have TypeScript plugin');
    });

    it('node config should target appropriate files', () => {
      const nodeConfig = fullstack.configs.node;
      assert.ok(nodeConfig.files, 'Node config should have files pattern');
      assert.ok(nodeConfig.plugins.n, 'Node config should have n plugin');
      assert.ok(nodeConfig.plugins.promise, 'Node config should have promise plugin');
    });

    it('react config should target JSX files', () => {
      const reactConfig = fullstack.configs.react;
      assert.ok(reactConfig.files, 'React config should have files pattern');
      assert.ok(reactConfig.plugins.react, 'React config should have react plugin');
      assert.ok(reactConfig.plugins['react-hooks'], 'React config should have react-hooks plugin');
    });

    it('prettier config should have rules', () => {
      const prettierConfig = fullstack.configs.prettier;
      assert.ok(prettierConfig.rules, 'Prettier config should have rules');
    });

    it('ignores config should have ignore patterns', () => {
      const ignoresConfig = fullstack.configs.ignores;
      assert.ok(ignoresConfig.ignores, 'Ignores config should have ignore patterns');
      assert.ok(Array.isArray(ignoresConfig.ignores), 'Ignores should be an array');
    });
  });

  describe('Preset Configurations', () => {
    it('recommended preset should combine base and prettier', () => {
      const recommended = fullstack.configs.recommended;
      assert.ok(Array.isArray(recommended), 'Recommended should be an array');
      assert.ok(recommended.includes(fullstack.configs.base), 'Should include base config');
      assert.ok(recommended.includes(fullstack.configs.prettier), 'Should include prettier config');
    });

    it('recommended-typescript should include typescript config', () => {
      const recommendedTs = fullstack.configs['recommended-typescript'];
      assert.ok(Array.isArray(recommendedTs), 'Recommended TypeScript should be an array');
      assert.ok(recommendedTs.includes(fullstack.configs.typescript), 'Should include typescript config');
    });

    it('recommended-fullstack should include all configs', () => {
      const fullstackConfig = fullstack.configs['recommended-fullstack'];
      assert.ok(Array.isArray(fullstackConfig), 'Fullstack should be an array');
      assert.ok(fullstackConfig.includes(fullstack.configs.base), 'Should include base config');
      assert.ok(fullstackConfig.includes(fullstack.configs.typescript), 'Should include typescript config');
      assert.ok(fullstackConfig.includes(fullstack.configs.node), 'Should include node config');
      assert.ok(fullstackConfig.includes(fullstack.configs.react), 'Should include react config');
      assert.ok(fullstackConfig.includes(fullstack.configs.prettier), 'Should include prettier config');
    });
  });

  describe('Configuration Rules', () => {
    it('base config should have security rules', () => {
      const baseConfig = fullstack.configs.base;
      assert.ok(baseConfig.rules['security/detect-object-injection'], 'Should have object injection rule');
      assert.ok(baseConfig.rules['security/detect-unsafe-regex'], 'Should have unsafe regex rule');
    });

    it('typescript config should have TypeScript-specific rules', () => {
      const tsConfig = fullstack.configs.typescript;
      assert.ok(tsConfig.rules['@typescript-eslint/no-explicit-any'], 'Should have no-explicit-any rule');
      assert.ok(tsConfig.rules['@typescript-eslint/consistent-type-imports'], 'Should have consistent type imports rule');
    });

    it('node config should have Node.js specific rules', () => {
      const nodeConfig = fullstack.configs.node;
      assert.ok(nodeConfig.rules['n/no-deprecated-api'], 'Should have no-deprecated-api rule');
      assert.ok(nodeConfig.rules['promise/always-return'], 'Should have promise rules');
    });

    it('react config should have React-specific rules', () => {
      const reactConfig = fullstack.configs.react;
      assert.ok(reactConfig.rules['react/jsx-uses-react'], 'Should have React JSX rules');
      assert.ok(reactConfig.rules['react-hooks/rules-of-hooks'], 'Should have React hooks rules');
      assert.ok(reactConfig.rules['jsx-a11y/alt-text'], 'Should have accessibility rules');
    });
  });

  describe('Rule Severities', () => {
    it('should have appropriate error and warning levels', () => {
      const baseConfig = fullstack.configs.base;

      // Security rules should be errors
      assert.strictEqual(baseConfig.rules['security/detect-unsafe-regex'], 'error');
      assert.strictEqual(baseConfig.rules['no-console'], 'warn'); // Should be warning, not error

      // Code quality rules should be warnings
      assert.strictEqual(baseConfig.rules['complexity'], 'warn');
      assert.strictEqual(baseConfig.rules['max-depth'], 'warn');
    });
  });
});
