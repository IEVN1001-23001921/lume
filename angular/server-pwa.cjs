
const express = require('express');
const path = require('path');
const {
  createProxyMiddleware
} = require('http-proxy-middleware');

const app = express();

const PORT = 4200;

const DIST = path.join(
  __dirname,
  'dist',
  'lume-angular',
  'browser'
);

// ==========================================
// CONEXIÓN CON FLASK
// ==========================================

app.use(
  createProxyMiddleware({
    pathFilter: '/api',
    target: 'http://127.0.0.1:5000',
    changeOrigin: true
  })
);

// ==========================================
// ARCHIVOS COMPILADOS DE ANGULAR
// ==========================================

app.use(
  express.static(DIST, {
    setHeaders: (res, filePath) => {

      if (
        filePath.endsWith('ngsw.json') ||
        filePath.endsWith('ngsw-worker.js') ||
        filePath.endsWith('index.html') ||
        filePath.endsWith('manifest.webmanifest')
      ) {
        res.setHeader(
          'Cache-Control',
          'no-cache, no-store, must-revalidate'
        );
      }

    }
  })
);

// ==========================================
// RUTAS DE ANGULAR
// ==========================================

app.use((req, res) => {

  if (
    req.method !== 'GET' ||
    req.path === '/api' ||
    req.path.startsWith('/api/') ||
    path.extname(req.path)
  ) {
    return res.sendStatus(404);
  }

  res.setHeader('Cache-Control', 'no-cache');

  res.sendFile(
    path.join(DIST, 'index.html')
  );

});

// ==========================================
// INICIAR SERVIDOR PWA
// ==========================================

app.listen(PORT, 'localhost', () => {

  console.log('================================');
  console.log('LUMÉ PWA ejecutándose');
  console.log('http://localhost:' + PORT);
  console.log('Backend: http://127.0.0.1:5000');
  console.log('================================');

});
