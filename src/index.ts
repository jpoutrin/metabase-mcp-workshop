/**
 * Metabase MCP Server
 *
 * Entry point for the MCP server that connects Claude Code to Metabase.
 *
 * Workshop: This file is a starting scaffold. You will complete it during the workshop.
 */

// TODO: Import MCP SDK modules
// import { Server } from '@modelcontextprotocol/sdk/server/index.js';
// import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
// import { ListToolsRequestSchema, CallToolRequestSchema } from '@modelcontextprotocol/sdk/types.js';

/**
 * Main function to start the MCP server
 *
 * Workshop Exercise 1: Complete this function to:
 * 1. Create a Server instance with name and version
 * 2. Set up ListToolsRequest handler (initially return empty array)
 * 3. Set up CallToolRequest handler (throw "not implemented" for now)
 * 4. Connect to StdioServerTransport
 * 5. Log to stderr that server is running
 */
export async function main(): Promise<void> {
  // TODO: Implement MCP server initialization
  console.error('Metabase MCP Server - Workshop starting point');
  console.error('Complete this file during Exercise 1');
}

// Start the server if this file is run directly
if (import.meta.url === `file://${process.argv[1]}`) {
  main().catch((error) => {
    console.error('Fatal error in main():', error);
    process.exit(1);
  });
}
