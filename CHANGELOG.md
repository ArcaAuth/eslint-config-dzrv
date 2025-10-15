# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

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

