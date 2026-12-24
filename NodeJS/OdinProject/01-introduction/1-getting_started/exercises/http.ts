const http = require("node:http");

const server = http.createServer((req, res) => {
  if (req.method === "GET" && req.url === "/") {
    res.writeHead(200, { "Content-Type": "text/plain; charset=utf-8" });
    res.end("Bem vindo ao servidor");
  } else if (req.method === "GET" && req.url === "/api/status") {
    res.writeHead(200, { "Content-Type": "application/json; charset=utf-8" });
    res.end(
      JSON.stringify({
        status: "online",
        uptime: process.uptime(),
        timestamp: new Date().toISOString(),
      }),
    );
  } else {
    res.writeHead(404, { "Content-Type": "text/plain; charset=utf-8" });
    res.end("Rota não encontrada");
  }
});

server.listen(3000, () => console.log("Servidor rodando na porta 3000"));
