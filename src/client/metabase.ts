/**
 * Metabase API Client
 *
 * Workshop Exercise 5 (Task 2): Implement these functions
 */

import type {
  LoginRequest,
  LoginResponse,
  QueryRequest,
  QueryResponse,
  QueryResult,
} from '../types/metabase.js';

/**
 * Login to Metabase and get session token
 *
 * @param url - Base URL of Metabase instance (e.g., http://localhost:3000)
 * @param username - Metabase username
 * @param password - Metabase password
 * @returns Session token
 * @throws Error if login fails
 */
export async function login(
  url: string,
  username: string,
  password: string
): Promise<string> {
  // TODO: Implement during Exercise 5, Task 2
  // 1. Prepare LoginRequest payload
  // 2. POST to ${url}/api/session
  // 3. Check response.ok
  // 4. Parse JSON as LoginResponse
  // 5. Return session token (id field)
  // 6. Handle errors with descriptive messages

  throw new Error('Not implemented yet - complete during Exercise 5');
}

/**
 * Execute a SQL query on Metabase
 *
 * @param url - Base URL of Metabase instance
 * @param sessionToken - Session token from login()
 * @param query - SQL query string
 * @param databaseId - Metabase database ID
 * @returns Query results with columns and rows
 * @throws Error if query fails
 */
export async function executeQuery(
  url: string,
  sessionToken: string,
  query: string,
  databaseId: number
): Promise<QueryResult> {
  // TODO: Implement during Exercise 5, Task 2
  // 1. Prepare QueryRequest payload
  // 2. POST to ${url}/api/dataset
  // 3. Add X-Metabase-Session header with token
  // 4. Check response.ok
  // 5. Parse JSON as QueryResponse
  // 6. Transform to simplified QueryResult format
  // 7. Handle errors with query context

  throw new Error('Not implemented yet - complete during Exercise 5');
}
