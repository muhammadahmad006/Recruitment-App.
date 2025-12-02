const http = require('http');
const fs = require('fs');
const path = require('path');
const url = require('url');

const PORT = 8081;

// MIME types for different file extensions
const MIME_TYPES = {
  '.html': 'text/html',
  '.css': 'text/css',
  '.js': 'text/javascript',
  '.json': 'application/json',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.gif': 'image/gif',
  '.svg': 'image/svg+xml',
  '.ico': 'image/x-icon',
  '.woff': 'font/woff',
  '.woff2': 'font/woff2',
  '.ttf': 'font/ttf'
};

// Create the HTTP server
const server = http.createServer((req, res) => {
  // Parse the request URL
  const parsedUrl = url.parse(req.url);
  let pathname = parsedUrl.pathname;
  
  // Handle the root path
  if (pathname === '/') {
    pathname = '/mokahr-clone.html';
  }
  
  // Construct the file path
  const filePath = path.join(process.cwd(), pathname);
  
  // Get the file extension
  const extname = path.extname(filePath).toLowerCase();
  
  // Set the content type
  const contentType = MIME_TYPES[extname] || 'application/octet-stream';
  
  // Read the file
  fs.readFile(filePath, (err, data) => {
    if (err) {
      // File not found
      if (err.code === 'ENOENT') {
        res.writeHead(404, { 'Content-Type': 'text/html' });
        res.end('<h1>404 Not Found</h1><p>The requested file was not found.</p>', 'utf-8');
      } else {
        // Server error
        res.writeHead(500, { 'Content-Type': 'text/html' });
        res.end('<h1>500 Internal Server Error</h1><p>Sorry, there was an error loading the file.</p>', 'utf-8');
      }
    } else {
      // Success
      res.writeHead(200, { 'Content-Type': contentType });
      res.end(data, 'utf-8');
    }
  });
});

// Start the server
server.listen(PORT, () => {
  console.log(`========================================`);
  console.log(`  Recruva AI Server`);
  console.log(`========================================`);
  console.log(`Server running at http://localhost:${PORT}/`);
  console.log(`Press Ctrl+C to stop the server`);
  console.log(``);
  
  // Try to open the browser
  try {
    const { exec } = require('child_process');
    exec(`start http://localhost:${PORT}`, (error) => {
      if (error) {
        console.log(`Open your browser and navigate to http://localhost:${PORT}`);
      }
    });
  } catch (e) {
    console.log(`Open your browser and navigate to http://localhost:${PORT}`);
  }
});