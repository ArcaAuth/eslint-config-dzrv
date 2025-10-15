# ESLint Rule Details

## React Self-Closing Components

### Rule: `react/self-closing-comp`
**Severity:** `error`  
**Auto-fixable:** ✅ Yes

### What This Rule Does

This rule enforces that components **without children** should use self-closing syntax.

### ✅ Correct Examples

```tsx
// Self-closing for components without children
<div />
<button type="button" />
<input type="text" />
<MyComponent prop="value" />
<img src="image.jpg" alt="description" />

// Regular closing for components WITH children
<div>
  <p>Hello</p>
</div>

<button type="button">
  Click me
</button>

<MyComponent>
  <ChildComponent />
</MyComponent>
```

### ❌ Incorrect Examples

```tsx
// ERROR: Empty components should be self-closing
<div></div>
<button type="button"></button>
<MyComponent prop="value"></MyComponent>

// These will be auto-fixed to:
<div />
<button type="button" />
<MyComponent prop="value" />
```

### Why This Rule?

1. **Cleaner Code**: Self-closing tags are more concise
2. **Consistency**: Follows React best practices
3. **XML Standard**: Aligns with JSX/XML conventions
4. **Readability**: Makes it clear when components have no children

### Configuration in Our Package

```javascript
'react/self-closing-comp': 'error',
```

This is set to `error` level, meaning:
- ESLint will fail if violated
- Can be auto-fixed with `eslint --fix`
- Helps maintain code quality

### Auto-Fix Demo

**Before:**
```tsx
export const MyButton = () => (
  <button type="button"></button>
);
```

**After running `eslint --fix`:**
```tsx
export const MyButton = () => (
  <button type="button" />
);
```

### Related Rules

Our React configuration also includes:

- `react/void-dom-elements-no-children` - Prevents children in void elements (like `<img>`, `<br>`)
- `react/jsx-fragments` - Enforces fragment shorthand syntax `<>` instead of `<Fragment>`
- `react/jsx-boolean-value` - Enforces `<Component required />` instead of `<Component required={true} />`

### Testing

You can test this rule with:

```bash
cd /app/eslint-config-dzrv/test
npx eslint your-file.tsx
npx eslint your-file.tsx --fix  # Auto-fix issues
```

### In Your Project

When you use our config, this rule is automatically enforced:

```javascript
// eslint.config.js
import fullstack from 'eslint-config-dzrv';

export default fullstack.configs['recommended-react-typescript'];
```

Then run:
```bash
npm run lint        # Check for issues
npm run lint:fix    # Auto-fix issues
```

---

## Summary of All React Rules in Our Config

| Rule | Severity | Auto-fix | Description |
|------|----------|----------|-------------|
| `react/self-closing-comp` | error | ✅ | Empty components must be self-closing |
| `react/jsx-key` | error | ❌ | Require `key` prop in lists |
| `react/jsx-no-duplicate-props` | error | ❌ | No duplicate props |
| `react/jsx-pascal-case` | error | ❌ | Component names must be PascalCase |
| `react/jsx-fragments` | error | ✅ | Use `<>` instead of `<Fragment>` |
| `react/jsx-boolean-value` | error | ✅ | Omit `={true}` for boolean props |
| `react/jsx-curly-brace-presence` | error | ✅ | No unnecessary braces |
| `react/no-array-index-key` | warn | ❌ | Avoid using array index as key |
| `react/no-deprecated` | error | ❌ | No deprecated React APIs |
| `react-hooks/rules-of-hooks` | error | ❌ | Follow hooks rules |
| `react-hooks/exhaustive-deps` | warn | ❌ | Check hook dependencies |

See the full list in [src/index.js](src/index.js).

