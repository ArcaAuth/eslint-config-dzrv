# Quick Start Guide

## 5-Minute Setup

### Step 1: Install

```bash
npm install --save-dev eslint-config-dzrv eslint@^9
# or
yarn add -D eslint-config-dzrv eslint@^9
# or
pnpm add -D eslint-config-dzrv eslint@^9
```

### Step 2: Create Config File

Create `eslint.config.js` in your project root:

```javascript
import fullstack from 'eslint-config-dzrv';

export default fullstack.configs['recommended-fullstack'];
```

### Step 3: Add Scripts

Add to your `package.json`:

```json
{
  "scripts": {
    "lint": "eslint .",
    "lint:fix": "eslint . --fix"
  }
}
```

### Step 4: Run!

```bash
npm run lint
# or
yarn lint
# or
pnpm lint
```

## Common Scenarios

### React Frontend Only

```javascript
import fullstack from 'eslint-config-dzrv';

export default fullstack.configs['recommended-react-typescript'];
```

### Node.js Backend Only

```javascript
import fullstack from 'eslint-config-dzrv';

export default fullstack.configs['recommended-node-typescript'];
```

### Monorepo Setup

```javascript
import fullstack from 'eslint-config-dzrv';

export default [
  ...fullstack.configs['recommended-fullstack'],
  
  // Backend overrides
  {
    files: ['backend/**/*.ts', 'api/**/*.ts'],
    rules: {
      'no-console': 'off',
    },
  },
  
  // Frontend overrides
  {
    files: ['frontend/**/*.tsx', 'src/**/*.tsx'],
    rules: {
      'react-hooks/exhaustive-deps': 'error',
    },
  },
];
```

## TypeScript Setup

If using TypeScript, create `tsconfig.json`:

```json
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "ESNext",
    "moduleResolution": "bundler",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "jsx": "react-jsx"
  }
}
```

## VS Code Integration

Install the ESLint extension:

1. Open VS Code
2. Go to Extensions (Ctrl+Shift+X / Cmd+Shift+X)
3. Search for "ESLint"
4. Install the official ESLint extension

Add to `.vscode/settings.json`:

```json
{
  "eslint.enable": true,
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": true
  }
}
```

## Troubleshooting

### "Cannot find module 'typescript'"

Install TypeScript:
```bash
npm install -D typescript
```

### Import resolution errors

Make sure you have a `tsconfig.json` file in your project root.

### React warnings

If you don't have React installed and only want to use Node.js config, use:
```javascript
export default fullstack.configs['recommended-node-typescript'];
```

## Next Steps

- Read the full [README.md](README.md) for detailed configuration options
- Check [examples/](examples/) for real-world usage
- See [CONTRIBUTING.md](CONTRIBUTING.md) to contribute

## Help & Support

- 📖 [Full Documentation](README.md)
- 💬 [Open an Issue](https://github.com/yourusername/eslint-config-dzrv/issues)
- 📝 [Contributing Guide](CONTRIBUTING.md)

