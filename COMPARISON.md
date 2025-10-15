# Comparison with Other Configs

## Why Choose eslint-config-dzrv?

| Feature | eslint-config-fullstack | eslint-config-airbnb | @typescript-eslint/recommended | eslint-config-dzrv |
|---------|------------------------|---------------------|-------------------------------|-------------------|
| **ESLint v9 Support** | ✅ Flat Config | ❌ Old format | ✅ | ✅ |
| **Full-Stack Focus** | ✅ Frontend + Backend | Frontend only | ❌ No framework rules | Frontend only |
| **Node.js Rules** | ✅ Comprehensive | ❌ Minimal | ❌ None | ❌ None |
| **React Support** | ✅ React 17+ | ✅ | ❌ None | ✅ |
| **TypeScript** | ✅ Type-aware | ✅ | ✅ | ✅ |
| **Security Rules** | ✅ Built-in | ❌ Separate package | ❌ None | ✅ |
| **Accessibility** | ✅ jsx-a11y | ✅ jsx-a11y | ❌ None | ✅ |
| **Monorepo Ready** | ✅ Yes | ⚠️ Complex setup | ⚠️ Manual | ⚠️ Manual |
| **Import Ordering** | ✅ Auto-sorted | ✅ | ❌ Basic | ✅ |
| **Unused Imports** | ✅ Auto-removed | ❌ Manual | ⚠️ Basic | ✅ |
| **Promise Rules** | ✅ Yes | ❌ Limited | ⚠️ Basic | ❌ None |
| **Complexity Rules** | ✅ Tunable | ✅ | ❌ None | ⚠️ Strict |
| **Prettier Compatible** | ✅ Yes | ✅ | ✅ | ✅ |
| **Setup Complexity** | 🟢 Simple | 🔴 Complex | 🟢 Simple | 🟢 Simple |
| **Documentation** | ✅ Comprehensive | ✅ Good | ✅ Good | ⚠️ Basic |

## Key Differentiators

### 1. **True Full-Stack Support**
Unlike other configs that focus on frontend OR backend, this config is designed for full-stack applications from day one.

```javascript
// One config, everything configured
export default fullstack.configs['recommended-fullstack'];
```

### 2. **Modern Stack Alignment**
Built for the modern JavaScript ecosystem:
- ESLint v9 flat config
- React 17+ (no import React)
- TypeScript 5+
- Node.js 18+

### 3. **Security First**
Built-in security rules catch vulnerabilities:
- Object injection
- Unsafe regex
- File system operations
- Timing attacks
- And more...

### 4. **Developer Experience**
Not overly restrictive. Rules that help, not frustrate:
- Console allowed in backend (off by default)
- Relaxed complexity for API routes
- Magic numbers allowed (too restrictive otherwise)
- Test files get special treatment

### 5. **Monorepo Native**
Different rules for different parts of your codebase:

```javascript
export default [
  ...fullstack.configs['recommended-fullstack'],
  { files: ['backend/**'], rules: { /* backend rules */ } },
  { files: ['frontend/**'], rules: { /* frontend rules */ } },
];
```

## When to Use Each Config

### Use eslint-config-dzrv when:
- ✅ Building full-stack applications
- ✅ Using React + Node.js + TypeScript
- ✅ Want security rules built-in
- ✅ Need monorepo support
- ✅ Want ESLint v9 flat config

### Use eslint-config-airbnb when:
- ✅ React-only frontend
- ✅ Strict style enforcement
- ✅ Established team conventions
- ❌ Not using ESLint v9 yet

### Use @typescript-eslint/recommended when:
- ✅ TypeScript library (no framework)
- ✅ Minimal configuration
- ✅ Building on top of it
- ❌ No React/Node rules needed

### Use eslint-config-dzrv when:
- ✅ React + Vite + TypeScript
- ✅ Frontend-focused
- ❌ No backend code

## Migration Guides

### From eslint-config-airbnb

```javascript
// Before
module.exports = {
  extends: ['airbnb', 'airbnb/hooks'],
  // ...
};

// After
import fullstack from 'eslint-config-dzrv';

export default fullstack.configs['recommended-react-typescript'];
```

### From @typescript-eslint/recommended

```javascript
// Before
module.exports = {
  extends: ['@typescript-eslint/recommended'],
  // ...
};

// After
import fullstack from 'eslint-config-dzrv';

export default fullstack.configs['recommended-typescript'];
```

### From eslint-config-dzrv

```javascript
// Before
import dzrv from 'eslint-config-dzrv';
export default dzrv.configs['recommended-typescript-react'];

// After - Same structure, more features!
import fullstack from 'eslint-config-dzrv';
export default fullstack.configs['recommended-react-typescript'];

// Or for full-stack
export default fullstack.configs['recommended-fullstack'];
```

## Performance

All configs are designed to be fast:
- No unnecessary type checks
- Efficient rule combinations
- Minimal parser overhead
- Works well with `--cache` flag

```bash
# Enable caching for faster subsequent runs
eslint . --cache
```

## Community & Support

- 📖 [Documentation](README.md)
- 🐛 [Issue Tracker](https://github.com/yourusername/eslint-config-dzrv/issues)
- 💬 [Discussions](https://github.com/yourusername/eslint-config-dzrv/discussions)
- 📝 [Changelog](CHANGELOG.md)

## License

MIT - same as most popular ESLint configs

