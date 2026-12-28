const http = require('node:http');

const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/plain; charset=utf-8' });
  res.end('Hola desde un contenedor\n');
});

server.listen(3000, () => console.log('Escuchando en el puerto 3000'));
