// Utility functions for testing
export function someFunction(): string {
  return 'test';
}

export function unusedFunction(): string {
  return 'unused';
}

export function createUser(name: string): { id: number; name: string } {
  return { id: Math.random(), name };
}
