const express = require("express");

const app = express();
const productos = [
  { id: 101, nombre: "Botas Aneto", precio: 129.9 },
  { id: 104, nombre: "Zapatillas Ordesa", precio: 109.0 },
  { id: 107, nombre: "Chaqueta Posets", precio: 179.0 },
];

app.get("/", (req, res) => res.send("Hola desde un contenedor\n"));
app.get("/productos", (req, res) => res.json(productos));

app.listen(3000, () => console.log("Escuchando en el puerto 3000"));
