# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2026-06-15

### Changed (breaking)
- **ESLint 10 required** — peer dependency moved from `^9.0.0` to `^10.0.0`. `@eslint/js` bumped to `^10.0.0`, which hard-pins ESLint 10; this is an ESLint-10-only release.
- **TypeScript peer capped** to `>=5.0.0 <6.1.0` (aligns with `@typescript-eslint` 8.61's supported range; validated on TypeScript 6.0.3).
- **Node engine** raised to `^20.19.0 || ^22.13.0 || >=24`.
- Swapped `eslint-plugin-import` → **`eslint-plugin-import-x` `^4.16`** (the maintained ESLint-10-compatible fork). It is registered under the `import` plugin key, so all `import/*` rule names and inline-disable comments are unchanged. Resolver settings moved to `import-x/resolver-next` (via `createTypeScriptImportResolver`) plus `import-x/parsers` so `import/no-cycle` continues to work on TypeScript.
- React and accessibility plugins now use ESLint-10-compatible forks: **`@arcaauth/eslint-plugin-react`** (patches the `context.getFilename()` removal on the `version: 'detect'` path) and **`@arcaauth/eslint-plugin-jsx-a11y`** (peer-range widen; no rule changes). Upstream PRs are open to retire these forks.
- Bumped `@typescript-eslint/*` to `^8.61`, `eslint-plugin-react-hooks` to `^7`, `eslint-plugin-n` to `^18`, `eslint-plugin-security` to `^4`, and `eslint-import-resolver-typescript` to `^4`.

### Fixed
- Corrected the test harness config export (`test/eslint.config.js`) to consume the named `configs` export.

## [1.0.0] - 2025-01-14

### Added
- Initial release of eslint-config-dzrv
- ESLint v9 flat config support
- Base JavaScript/ES2021+ configuration with:
  - Import ordering and organization
  - Unused import detection
  - Security checks
  - Best practices enforcement
  - Code quality rules
- TypeScript support with type-aware linting
- Node.js backend configuration with:
  - Node.js API best practices
  - Promise handling rules
  - File system operation checks
- React frontend configuration with:
  - React 17+ support (no React import needed)
  - Hooks linting
  - JSX best practices
  - Accessibility (a11y) checks
- Prettier compatibility configuration
- Multiple preset combinations:
  - `recommended` - Base + Prettier
  - `recommended-typescript` - Base + TypeScript + Prettier
  - `recommended-node` - Base + Node.js + Prettier
  - `recommended-node-typescript` - Base + TypeScript + Node.js + Prettier
  - `recommended-react` - Base + React + Prettier
  - `recommended-react-typescript` - Base + TypeScript + React + Prettier
  - `recommended-fullstack` - Complete stack (Base + TypeScript + Node.js + React + Prettier)
- Comprehensive documentation and examples
- MIT License

### Security
- Integrated eslint-plugin-security for security vulnerability detection
- Security rules for:
  - Object injection
  - Unsafe regex patterns
  - Buffer operations
  - Child process execution
  - File system operations
  - Eval expressions
  - CSRF protection
  - Timing attacks
  - Cryptographic operations

