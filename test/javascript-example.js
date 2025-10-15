// JavaScript test file - Base configuration tests
import fs from 'fs';
import path from 'path';

// Test import ordering
import { someFunction } from './utils.js';

// Test unused imports (this should trigger a warning)
import { unusedFunction } from './utils.js';

// Test security rules
const userInput = process.argv[2] || 'safe';
// This should trigger a security warning - object injection
const dangerous = userInput;

// Test best practices
function testFunction(param) {
  // This should trigger prefer-const warning
  let variable = 'test';

  // This should trigger prefer-arrow-callback
  const callback = function() {
    return variable;
  };

  // This should trigger object-shorthand
  return {
    param: param,
    callback: callback,
  };
}

// Test code quality rules
function complexFunction(a, b, c, d, e, f) {
  // This should trigger max-params warning (more than 5 params)
  if (a && b && c) {
    return a + b + c;
  }
  return 0;
}

export { testFunction, complexFunction };
