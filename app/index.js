const http = require('http');
const port = process.env.PORT || 8080;
const tenant = process.env.TENANT_ID || 'default';

http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify({ message: `Hello from SaaS API (Tenant: ${tenant})` }));
}).listen(port, () => console.log(`API running on port ${port}`));
