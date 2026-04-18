const http = require('http');

const options = {
  hostname: '127.0.0.1',
  port: process.env.PORT || 3000,
  path: '/health',
  method: 'GET'
};

const req = http.request(options, (res) => {
  if (res.statusCode !== 200) {
    console.error(`Expected 200, got ${res.statusCode}`);
    process.exit(1);
  }
  console.log('Health check test passed');
  process.exit(0);
});

req.on('error', (err) => {
  console.error(`Health check failed: ${err.message}`);
  process.exit(1);
});

req.end();
