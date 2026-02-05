/**
 * MCP Tool: execute_query
 *
 * Workshop Exercise 5 (Task 1): Define the tool schema
 */

/**
 * Tool definition for execute_query
 *
 * Use this in your ListToolsRequest handler in src/index.ts
 */
export const executeQueryTool = {
  name: 'execute_query',
  description: 'Execute a SQL query on a Metabase database and return results',
  inputSchema: {
    type: 'object',
    properties: {
      query: {
        type: 'string',
        description: 'SQL query to execute (e.g., SELECT * FROM users LIMIT 10)',
      },
      database_id: {
        type: 'number',
        description: 'Metabase database ID to query',
      },
    },
    required: ['query', 'database_id'],
  },
} as const;

/**
 * Type for execute_query tool arguments
 * Inferred from the inputSchema
 */
export interface ExecuteQueryArgs {
  query: string;
  database_id: number;
}
