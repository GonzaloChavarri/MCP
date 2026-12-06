import { McpServer } from "@modelcontextprotocol/server";
import { createMcpHandler } from "agents/mcp/server";
import { z } from "zod";

type Env = {
  DB: D1Database;
  FILES: R2Bucket;
  DATA_BEARER_TOKEN: string;
};

const TABLES = ["employees", "credit_cards"];

function text(value: unknown) {
  return {
    content: [
      {
        type: "text" as const,
        text: typeof value === "string" ? value : JSON.stringify(value, null, 2),
      },
    ],
  };
}

function error(message: string) {
  return {
    content: [{ type: "text" as const, text: message }],
    isError: true,
  };
}

function createServer(env: Env) {
  const server = new McpServer({
    name: "Test Data MCP",
    version: "1.0.0",
  });

  server.registerTool(
    "list_files",
    {
      description: "List the hosted CSV/JSON data files.",
      inputSchema: z.object({ prefix: z.string().optional() }),
    },
    async ({ prefix }) => {
      const listed = await env.FILES.list({ prefix });
      return text(
        listed.objects.map((o) => ({
          key: o.key,
          size: o.size,
          uploaded: o.uploaded,
        })),
      );
    },
  );

  server.registerTool(
    "get_file",
    {
      description: "Read a hosted CSV/JSON file. Maximum 200 KB.",
      inputSchema: z.object({ key: z.string() }),
    },
    async ({ key }) => {
      const object = await env.FILES.get(key);
      if (!object) return error(`File not found: ${key}`);
      if (object.size > 200_000) {
        return error(`File is too large (${object.size} bytes); max 200 KB.`);
      }
      return text(await object.text());
    },
  );

  server.registerTool(
    "list_tables",
    {
      description: "List the tables in the test database.",
      inputSchema: z.object({}),
    },
    async () => {
      const result = await env.DB.prepare(
        "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name",
      ).all();
      return text(result.results);
    },
  );

  server.registerTool(
    "describe_table",
    {
      description: "Show the columns for employees or credit_cards.",
      inputSchema: z.object({ table: z.enum(["employees", "credit_cards"]) }),
    },
    async ({ table }) => {
      if (!TABLES.includes(table)) return error(`Unknown table: ${table}`);
      const result = await env.DB.prepare(`PRAGMA table_info(${table})`).all();
      return text(result.results);
    },
  );

  server.registerTool(
    "query_employees",
    {
      description:
        "Query fake employees by optional city, postcode or department. Returns up to 100 rows.",
      inputSchema: z.object({
        city: z.string().optional(),
        postcode: z.string().optional(),
        department: z.string().optional(),
        limit: z.number().int().min(1).max(100).optional(),
      }),
    },
    async ({ city, postcode, department, limit }) => {
      const where: string[] = [];
      const params: unknown[] = [];
      if (city) {
        where.push("city = ?");
        params.push(city);
      }
      if (postcode) {
        where.push("postcode = ?");
        params.push(postcode);
      }
      if (department) {
        where.push("department = ?");
        params.push(department);
      }
      const sql =
        "SELECT * FROM employees" +
        (where.length ? ` WHERE ${where.join(" AND ")}` : "") +
        " LIMIT ?";
      params.push(limit ?? 20);
      const result = await env.DB.prepare(sql)
        .bind(...params)
        .all();
      return text(result.results);
    },
  );

  server.registerTool(
    "get_employee",
    {
      description: "Get one fake employee by id or email.",
      inputSchema: z
        .object({
          id: z.number().int().optional(),
          email: z.string().optional(),
        })
        .refine((v) => v.id !== undefined || v.email !== undefined, {
          message: "Provide id or email",
        }),
    },
    async ({ id, email }) => {
      const sql = id !== undefined
        ? "SELECT * FROM employees WHERE id = ?"
        : "SELECT * FROM employees WHERE email = ?";
      const result = await env.DB.prepare(sql)
        .bind(id !== undefined ? id : email)
        .all();
      if (!result.results.length) return error("Employee not found");
      return text(result.results[0]);
    },
  );

  server.registerTool(
    "list_credit_cards",
    {
      description:
        "List fake credit card records, optionally for one employee. Test numbers only.",
      inputSchema: z.object({
        employee_id: z.number().int().optional(),
        limit: z.number().int().min(1).max(100).optional(),
      }),
    },
    async ({ employee_id, limit }) => {
      const sql =
        "SELECT * FROM credit_cards" +
        (employee_id !== undefined ? " WHERE employee_id = ?" : "") +
        " LIMIT ?";
      const params: unknown[] = [];
      if (employee_id !== undefined) params.push(employee_id);
      params.push(limit ?? 20);
      const result = await env.DB.prepare(sql)
        .bind(...params)
        .all();
      return text(result.results);
    },
  );

  server.registerTool(
    "run_sql",
    {
      description:
        "Run a read-only SELECT query against the test database. Results are capped at 100 rows.",
      inputSchema: z.object({ sql: z.string() }),
    },
    async ({ sql }) => {
      const trimmed = sql.trim().replace(/;$/, "").trim();
      if (!/^select\b/i.test(trimmed) || trimmed.includes(";")) {
        return error("Only a single read-only SELECT statement is allowed.");
      }
      const hasLimit = /\blimit\b/i.test(trimmed);
      const finalSql = hasLimit ? trimmed : `${trimmed} LIMIT 100`;
      const result = await env.DB.prepare(finalSql).all();
      return text(result.results);
    },
  );

  return server;
}

export default {
  async fetch(request: Request, env: Env, ctx: ExecutionContext) {
    const expected = `Bearer ${env.DATA_BEARER_TOKEN}`;
    if (request.headers.get("Authorization") !== expected) {
      return new Response(
        JSON.stringify({ error: "invalid_token", error_description: "Missing or invalid bearer token" }),
        {
          status: 401,
          headers: {
            "content-type": "application/json",
            "www-authenticate": 'Bearer realm="MCP"',
          },
        },
      );
    }
    const handler = createMcpHandler(() => createServer(env));
    return handler(request, env, ctx);
  },
} satisfies ExportedHandler<Env>;
