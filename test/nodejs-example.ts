// Node.js test file - Node.js configuration tests
import fs from 'fs';
import path from 'path';
import { promisify } from 'util';

// Test Node.js specific rules
class FileService {
  // This should trigger n/prefer-promises/fs
  readFileSync(filePath: string): string {
    return fs.readFileSync(filePath, 'utf8');
  }

  // This should trigger n/prefer-promises/fs (correct version)
  async readFile(filePath: string): Promise<string> {
    const readFile = promisify(fs.readFile);
    return readFile(filePath, 'utf8');
  }

  // Test Promise rules
  async processFile(filePath: string): Promise<string> {
    // This should trigger promise/always-return
    if (filePath) {
      return this.readFile(filePath);
    }
    // Missing return statement
  }

  // This should trigger promise/no-return-wrap
  async getFileContent(filePath: string): Promise<string> {
    return Promise.resolve(this.readFile(filePath));
  }

  // This should trigger promise/param-names
  async processFiles(files: string[]): Promise<string[]> {
    return Promise.all(files.map(async file => {
      return this.readFile(file);
    }));
  }
}

// Test Node.js globals and patterns
function serverFunction() {
  // This should trigger no-console warning in frontend, but allowed in Node.js
  console.log('Server running');

  // This should trigger n/no-process-exit
  process.exit(0);
}

// Test security rules in Node.js context
function securityTest() {
  const userInput = process.argv[2];

  // This should trigger security/detect-object-injection
  const data = {};
  data[userInput] = 'value';

  // This should trigger security/detect-child-process
  const { exec } = require('child_process');
  exec('ls', (error, stdout) => {
    console.log(stdout);
  });
}

export { FileService, serverFunction, securityTest };
