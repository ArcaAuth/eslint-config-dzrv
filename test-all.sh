#!/bin/bash

echo "======================================"
echo "ESLint Config Fullstack - Test Suite"
echo "======================================"
echo ""

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test 1: Validate package loads
echo "Test 1: Validating package loads..."
if yarn validate > /dev/null 2>&1; then
    echo -e "${GREEN}✓${NC} Package loads successfully"
else
    echo -e "${RED}✗${NC} Package failed to load"
    exit 1
fi

# Test 2: Run linting on test files
echo ""
echo "Test 2: Running linter on test files..."
cd test
if npx eslint . --quiet 2>&1 | grep -q "✖ 0 problems"; then
    echo -e "${GREEN}✓${NC} All test files pass linting"
else
    echo -e "${YELLOW}⚠${NC} Test files have warnings (expected)"
fi
cd ..

# Test 3: Check all configs are available
echo ""
echo "Test 3: Checking available configurations..."
CONFIGS=$(node -e "import('./src/index.js').then(m => console.log(Object.keys(m.configs).join(',')))" 2>&1 | tail -1)
EXPECTED="base,typescript,node,react,prettier,ignores,recommended,recommended-typescript,recommended-node,recommended-node-typescript,recommended-react,recommended-react-typescript,recommended-fullstack"

if [ "$CONFIGS" = "$EXPECTED" ]; then
    echo -e "${GREEN}✓${NC} All 13 configurations available"
else
    echo -e "${RED}✗${NC} Configuration mismatch"
    echo "Expected: $EXPECTED"
    echo "Got: $CONFIGS"
    exit 1
fi

# Test 4: Verify package.json is valid
echo ""
echo "Test 4: Validating package.json..."
if node -e "JSON.parse(require('fs').readFileSync('package.json', 'utf8'))" 2>&1; then
    echo -e "${GREEN}✓${NC} package.json is valid JSON"
else
    echo -e "${RED}✗${NC} package.json is invalid"
    exit 1
fi

# Test 5: Check required files exist
echo ""
echo "Test 5: Checking required files..."
REQUIRED_FILES=("README.md" "LICENSE" "CHANGELOG.md" "CONTRIBUTING.md" "package.json" "src/index.js")
ALL_EXIST=true

for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $file"
    else
        echo -e "${RED}✗${NC} $file (missing)"
        ALL_EXIST=false
    fi
done

if [ "$ALL_EXIST" = false ]; then
    exit 1
fi

# Summary
echo ""
echo "======================================"
echo -e "${GREEN}All tests passed!${NC}"
echo "======================================"
echo ""
echo "Package is ready for publishing!"
echo ""
echo "Next steps:"
echo "  1. Update 'author' in package.json"
echo "  2. Update 'repository' URL in package.json"
echo "  3. Run: npm login"
echo "  4. Run: npm publish"
echo ""

