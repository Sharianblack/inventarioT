<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Inventario Pro - Payara 6</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #eef2f3; margin: 40px; }
    .container { background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); max-width: 900px; margin: auto; }
    h1 { color: #005088; border-bottom: 2px solid #005088; padding-bottom: 10px; }
    .form-group { margin-bottom: 15px; }
    input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
    button { background: #005088; color: white; border: none; padding: 12px 20px; border-radius: 5px; cursor: pointer; font-weight: bold; width: 100%; }
    table { width: 100%; border-collapse: collapse; margin-top: 30px; }
    th { background: #005088; color: white; padding: 12px; }
    td { padding: 12px; border-bottom: 1px solid #eee; }
    .badge { background: #d1e7dd; color: #0f5132; padding: 5px 10px; border-radius: 20px; font-size: 0.8em; }
  </style>
</head>
<body>
<div class="container">
  <h1>🚀 Sistema de Inventario <small style="font-size: 0.5em; color: #666;">(vía JSP + JAX-RS)</small></h1>
  <p>Servidor: <strong>Payara Server 6 (Jakarta EE 10)</strong></p>

  <div id="form">
    <h3>Registrar Producto Nuevo</h3>
    <div class="form-group"><input type="number" id="id" placeholder="ID"></div>
    <div class="form-group"><input type="text" id="nombre" placeholder="Nombre del Producto"></div>
    <div class="form-group"><input type="text" id="cat" placeholder="Categoría"></div>
    <div class="form-group"><input type="number" id="precio" placeholder="Precio ($)"></div>
    <button onclick="guardar()">Guardar en Memoria</button>
  </div>

  <table id="tabla">
    <thead>
    <tr>
      <th>ID</th>
      <th>Producto</th>
      <th>Categoría</th>
      <th>Precio</th>
    </tr>
    </thead>
    <tbody id="lista"></tbody>
  </table>
</div>

<script>
  const API = 'inventario/productos';

  async function listar() {
    const res = await fetch(API);
    const datos = await res.json();
    const tabla = document.getElementById('lista');
    tabla.innerHTML = datos.map(p => `
                <tr>
                    <td><strong>#\${p.id}</strong></td>
                    <td>\${p.nombre}</td>
                    <td><span class="badge">\${p.categoria}</span></td>
                    <td>\$\${p.precio.toFixed(2)}</td>
                </tr>
            `).join('');
  }

  async function guardar() {
    const prod = {
      id: document.getElementById('id').value,
      nombre: document.getElementById('nombre').value,
      categoria: document.getElementById('cat').value,
      precio: document.getElementById('precio').value
    };
    await fetch(API, {
      method: 'POST',
      headers: {'Content-Type': 'application/json'},
      body: JSON.stringify(prod)
    });
    listar();
  }

  listar();
</script>
</body>
</html>

### ¿Por qué esto es mejor?
Porque usas `<p>Servidor: <strong>Payara Server 6 (Jakarta EE 10)</strong></p> Eso es código Java puro ejecutándose en el servidor para mostrar que estás corriendo sobre **Payara**. El resto lo maneja el JavaScript para que la tabla sea dinámica.

Entra a: `http://localhost:8080/inventarioT_war_exploded/inventario.jsp` y ¡pum!, ahí tienes tu sistema funcionando. ¡Éxitos con ese 10, mijo!