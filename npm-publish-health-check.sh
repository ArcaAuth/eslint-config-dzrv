#!/bin/bash

echo "========================================"
echo "npm Package Publishing Health Check"
echo "========================================"
echo ""

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

ERRORS=0
WARNINGS=0

# Check 1: Package.json validation
echo -e "${BLUE}[1/10]${NC} Validating package.json..."
if node -e "JSON.parse(require('fs').readFileSync('package.json', 'utf8'))" 2>&1; then
    echo -e "${GREEN}✓${NC} package.json is valid JSON"
else
    echo -e "${RED}✗${NC} package.json is invalid"
    ERRORS=$((ERRORS + 1))
fi

# Check 2: Required package.json fields
echo ""
echo -e "${BLUE}[2/10]${NC} Checking required fields..."
REQUIRED_FIELDS=("name" "version" "description" "main" "license")
for field in "${REQUIRED_FIELDS[@]}"; do
    if grep -q "\"$field\"" package.json; then
        echo -e "${GREEN}✓${NC} $field field present"
    else
        echo -e "${RED}✗${NC} $field field missing"
        ERRORS=$((ERRORS + 1))
    fi
done

# Check 3: Main entry point exists
echo ""
echo -e "${BLUE}[3/10]${NC} Checking main entry point..."
if [ -f "src/index.js" ]; then
    echo -e "${GREEN}✓${NC} src/index.js exists"
else
    echo -e "${RED}✗${NC} src/index.js not found"
    ERRORS=$((ERRORS + 1))
fi

# Check 4: Configuration loads
echo ""
echo -e "${BLUE}[4/10]${NC} Testing configuration loading..."
if node -e "import('./src/index.js').then(() => console.log('OK')).catch(e => { console.error(e.message); process.exit(1); })" 2>&1 | grep -q "OK"; then
    echo -e "${GREEN}✓${NC} Configuration loads successfully"
else
    echo -e "${RED}✗${NC} Configuration failed to load"
    ERRORS=$((ERRORS + 1))
fi

# Check 5: Dependencies installed
echo ""
echo -e "${BLUE}[5/10]${NC} Checking dependencies..."
if [ -d "node_modules" ] && [ -f "yarn.lock" ]; then
    echo -e "${GREEN}✓${NC} Dependencies installed"
else
    echo -e "${YELLOW}⚠${NC} Dependencies may not be installed"
    WARNINGS=$((WARNINGS + 1))
fi

# Check 6: Required documentation
echo ""
echo -e "${BLUE}[6/10]${NC} Checking documentation..."
DOC_FILES=("README.md" "LICENSE" "CHANGELOG.md")
for file in "${DOC_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $file present"
    else
        echo -e "${RED}✗${NC} $file missing"
        ERRORS=$((ERRORS + 1))
    fi
done

# Check 7: .npmignore configured
echo ""
echo -e "${BLUE}[7/10]${NC} Checking npm publish configuration..."
if [ -f ".npmignore" ]; then
    echo -e "${GREEN}✓${NC} .npmignore configured"
else
    echo -e "${YELLOW}⚠${NC} .npmignore not found (will use .gitignore)"
    WARNINGS=$((WARNINGS + 1))
fi

# Check 8: No development files in publish
echo ""
echo -e "${BLUE}[8/10]${NC} Checking for development files..."
if grep -q "node_modules" .npmignore 2>/dev/null; then
    echo -e "${GREEN}✓${NC} node_modules excluded from publish"
else
    echo -e "${YELLOW}⚠${NC} Verify node_modules exclusion"
    WARNINGS=$((WARNINGS + 1))
fi

# Check 9: Package name availability (simulated)
echo ""
echo -e "${BLUE}[9/10]${NC} Checking package name..."
PKG_NAME=$(node -e "console.log(require('./package.json').name)")
echo -e "${GREEN}✓${NC} Package name: $PKG_NAME"
echo -e "${YELLOW}⚠${NC} Check npm registry for name availability: https://www.npmjs.com/package/$PKG_NAME"

# Check 10: Version format
echo ""
echo -e "${BLUE}[10/10]${NC} Checking version format..."
VERSION=$(node -e "console.log(require('./package.json').version)")
if [[ $VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo -e "${GREEN}✓${NC} Version format valid: $VERSION"
else
    echo -e "${YELLOW}⚠${NC} Version format: $VERSION (should be semver: X.Y.Z)"
    WARNINGS=$((WARNINGS + 1))
fi

# Summary
echo ""
echo "========================================"
echo "Health Check Summary"
echo "========================================"
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✓ All checks passed!${NC}"
    echo -e "${GREEN}Package is ready for publishing!${NC}"
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ Passed with $WARNINGS warning(s)${NC}"
    echo -e "${YELLOW}Package can be published but review warnings${NC}"
else
    echo -e "${RED}✗ Failed with $ERRORS error(s) and $WARNINGS warning(s)${NC}"
    echo -e "${RED}Fix errors before publishing${NC}"
    exit 1
fi

echo ""
echo "========================================"
echo "Pre-Publishing Checklist"
echo "========================================"
echo ""
echo "Before running 'npm publish', ensure:"
echo ""
echo "1. ✓ Update 'author' field in package.json"
echo "   Current: $(node -e "console.log(require('./package.json').author)")"
echo ""
echo "2. ✓ Update 'repository' URL in package.json"
echo "   Current: $(node -e "console.log(require('./package.json').repository.url)")"
echo ""
echo "3. ✓ Test in a real project:"
echo "   cd /path/to/test-project"
echo "   npm install /app/eslint-config-dzrv"
echo ""
echo "4. ✓ Login to npm:"
echo "   npm login"
echo ""
echo "5. ✓ Publish:"
echo "   npm publish"
echo ""
echo "6. ✓ Verify publication:"
echo "   npm view $PKG_NAME"
echo ""
echo "========================================"
echo "Package Info"
echo "========================================"
echo ""
echo "Name:        $PKG_NAME"
echo "Version:     $VERSION"
echo "Description: $(node -e "console.log(require('./package.json').description)")"
echo "License:     $(node -e "console.log(require('./package.json').license)")"
echo ""
echo "Files to be published:"
npm pack --dry-run 2>&1 | grep -E "^\s+[0-9]" | head -20
echo ""
echo "Total package size:"
npm pack --dry-run 2>&1 | grep "package size" || echo "Run 'npm pack --dry-run' to see size"
echo ""


