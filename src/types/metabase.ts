/**
 * TypeScript types for Metabase API
 *
 * Workshop Exercise 6: Complete these types during the workshop
 */

/**
 * Request payload for POST /api/session (login)
 */
export interface LoginRequest {
  username: string;
  password: string;
}

/**
 * Response from POST /api/session
 */
export interface LoginResponse {
  id: string; // Session token
}

/**
 * Request payload for POST /api/dataset (query execution)
 */
export interface QueryRequest {
  database: number;
  type: 'native';
  native: {
    query: string;
  };
}

/**
 * Column metadata in query results
 */
export interface QueryColumn {
  name: string;
  display_name: string;
  base_type: string;
  // Add more fields as needed during workshop
}

/**
 * Response from POST /api/dataset
 */
export interface QueryResponse {
  data: {
    rows: unknown[][];
    cols: QueryColumn[];
  };
  // Add more fields as needed
}

/**
 * Simplified result format for MCP tool responses
 */
export interface QueryResult {
  columns: string[];
  rows: unknown[][];
}

/**
 * Error response from Metabase API
 */
export interface MetabaseErrorResponse {
  message: string;
  errors?: Record<string, string>;
}
