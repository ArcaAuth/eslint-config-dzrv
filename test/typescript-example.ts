// TypeScript test file - TypeScript configuration tests
import fs from 'fs';
import path from 'path';

// Test TypeScript-specific rules
interface User {
  id: number;
  name: string;
  email?: string;
}

class UserService {
  private users: User[] = [];

  // This should trigger @typescript-eslint/no-explicit-any
  async getUser(id: any): Promise<User | undefined> {
    return this.users.find(user => user.id === id);
  }

  // This should trigger @typescript-eslint/prefer-optional-chain
  getUserEmail(user: User): string {
    return user && user.email ? user.email : 'No email';
  }

  // This should trigger @typescript-eslint/no-inferrable-types
  private processUsers(users: User[]): User[] {
    return users.filter((user: User) => user.id > 0);
  }

  // This should trigger @typescript-eslint/consistent-type-imports
  async saveUser(user: User): Promise<void> {
    this.users.push(user);
  }
}

// Test type imports vs value imports
import type { User as UserType } from './types.js';
import { createUser } from './utils.js';

// Test unused imports (this should trigger a warning)
import { unusedType } from './types.js';

const userService = new UserService();
export { userService };
