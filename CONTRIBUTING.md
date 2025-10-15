# Contributing to eslint-config-dzrv

First off, thank you for considering contributing to eslint-config-dzrv! It's people like you that make this config better for everyone.

## Code of Conduct

This project and everyone participating in it is expected to uphold professional and respectful behavior. Please be kind and courteous to others.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues to avoid duplicates. When you create a bug report, include as many details as possible:

- **Use a clear and descriptive title**
- **Describe the exact steps to reproduce the problem**
- **Provide specific examples** - Include code samples, file configurations
- **Describe the behavior you observed** and what you expected to see
- **Include your environment details**: ESLint version, Node.js version, TypeScript version

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion:

- **Use a clear and descriptive title**
- **Provide a detailed description** of the suggested enhancement
- **Explain why this enhancement would be useful** to most users
- **List some examples** of how it would be used

### Pull Requests

1. Fork the repo and create your branch from `main`
2. If you've added code, add tests if applicable
3. Ensure the test suite passes
4. Make sure your code lints (use the config itself!)
5. Update documentation as needed
6. Issue that pull request!

## Development Setup

1. Clone your fork of the repo:
   ```bash
   git clone https://github.com/your-username/eslint-config-dzrv.git
   cd eslint-config-dzrv
   ```

2. Install dependencies:
   ```bash
   yarn install
# or
npm install
# or
pnpm install
   ```

3. Make your changes in the `src/` directory

4. Test your changes:
   ```bash
   cd test
   npx eslint .
   ```

## Project Structure

```
eslint-config-dzrv/
├── src/
│   └── index.js          # Main configuration file
├── examples/             # Example usage
├── test/                 # Test files
├── package.json
├── README.md
├── CHANGELOG.md
└── CONTRIBUTING.md
```

## Configuration Philosophy

When adding or modifying rules, please follow these principles:

### 1. Error vs Warning
- **Errors**: Security issues, bugs, code that will break
- **Warnings**: Code quality, maintainability, style preferences

### 2. Practicality Over Purity
- Rules should help developers, not frustrate them
- Avoid overly restrictive rules that don't provide real value
- Balance code quality with developer productivity

### 3. Full-Stack First
- Consider both frontend and backend use cases
- Rules should work well in monorepos
- Provide flexibility for different project structures

### 4. TypeScript-Friendly
- Leverage TypeScript's type system when available
- Don't duplicate checks that TypeScript already performs
- Make TypeScript optional but recommended

## Adding New Rules

When proposing new rules:

1. **Explain the rationale** - Why is this rule useful?
2. **Provide examples** - Show code that passes and fails
3. **Consider the impact** - How will this affect existing codebases?
4. **Test thoroughly** - Ensure it works with the full-stack setup

## Testing Changes

### Manual Testing

1. Update configuration in `src/index.js`
2. Create test files in `test/` directory
3. Run ESLint:
   ```bash
   cd test
   npx eslint your-test-file.ts
   ```

### Testing with Real Projects

Test your changes with actual projects:

```bash
# In your test project
yarn add -D file:../path/to/eslint-config-dzrv
# or
npm install -D file:../path/to/eslint-config-dzrv
# or
pnpm add -D file:../path/to/eslint-config-dzrv
```

## Commit Messages

- Use clear and meaningful commit messages
- Start with a verb in present tense (Add, Fix, Update, Remove)
- Keep the first line under 50 characters
- Add detailed description if needed

Examples:
```
Add Node.js security rules for crypto operations

Fix TypeScript import resolution in monorepos

Update React rules to support React 19 features
```

## Release Process

(For maintainers)

1. Update version in `package.json`
2. Update `CHANGELOG.md` with changes
3. Create a git tag: `git tag v1.x.x`
4. Push tag: `git push --tags`
5. Publish to npm: `npm publish`

## Questions?

Feel free to open an issue for any questions or discussions!

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

