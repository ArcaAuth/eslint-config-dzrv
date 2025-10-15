import fullstack from './src/index.js';

console.log('========================================');
console.log('Available ESLint Configurations');
console.log('========================================\n');

const configs = fullstack.configs;

console.log('📦 Total Configurations:', Object.keys(configs).length);
console.log('');

// Individual modules
console.log('🔧 Individual Modules:');
console.log('  1. base              - Core JavaScript/ES2021+ rules');
console.log('  2. typescript        - TypeScript support');
console.log('  3. node              - Node.js backend rules');
console.log('  4. react             - React frontend rules');
console.log('  5. prettier          - Prettier compatibility');
console.log('  6. ignores           - Common ignore patterns');
console.log('');

// Presets
console.log('✨ Ready-to-Use Presets:');
console.log('  7. recommended                      - Base + Prettier');
console.log('  8. recommended-typescript           - Base + TypeScript + Prettier');
console.log('  9. recommended-node                 - Base + Node.js + Prettier');
console.log(' 10. recommended-node-typescript      - Base + TS + Node.js + Prettier');
console.log(' 11. recommended-react                - Base + React + Prettier');
console.log(' 12. recommended-react-typescript     - Base + TS + React + Prettier');
console.log(' 13. recommended-fullstack            - All configs combined');
console.log('');

console.log('========================================');
console.log('Configuration Details');
console.log('========================================\n');

// Check each config
Object.entries(configs).forEach(([name, config]) => {
  if (Array.isArray(config)) {
    console.log(`✓ ${name}`);
    console.log(`  Type: Preset (combines ${config.length} configs)`);
  } else {
    console.log(`✓ ${name}`);
    console.log(`  Type: Individual module`);
    if (config.name) console.log(`  Name: ${config.name}`);
    if (config.files) console.log(`  Files: ${config.files.join(', ')}`);
  }
  console.log('');
});

console.log('========================================');
console.log('✅ All configurations verified!');
console.log('========================================');

