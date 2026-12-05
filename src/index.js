export default {
  async fetch(request) {
    const url = new URL(request.url);
    return new Response(`Hello from MCP Worker\n\nPath: ${url.pathname}\n`, {
      headers: { "content-type": "text/plain; charset=utf-8" },
    });
  },
};
