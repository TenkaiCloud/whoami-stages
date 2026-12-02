// Answers which stage of the Dockerfile this container runs, so a test can tell the stages apart.
const http = require("http");

const stage = process.env.FIXTURE_STAGE || "unknown";
const port = Number(process.env.PORT || 8080);
const host = process.env.HOST || "0.0.0.0";

http
  .createServer((req, res) => {
    res.writeHead(200, { "content-type": "application/json" });
    res.end(JSON.stringify({ service: "whoami-stages", stage }));
  })
  .listen(port, host, () => console.log(`whoami-stages ${stage} listening on ${host}:${port}`));
