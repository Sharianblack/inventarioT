package org.inventario.inventariot.controller;

import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.util.ArrayList;
import java.util.List;
import org.inventario.inventariot.model.Producto;

@Path("/productos") // La ruta final será: /inventario/productos
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class ProductoResource {

    // Base de datos "en memoria"
    private static List<Producto> catalogo = new ArrayList<>();

    // Inicializamos con algunos datos de prueba (opcional)
    static {
        catalogo.add(new Producto(1, "Laptop Dell XPS", "Computadoras", 1200.50));
        catalogo.add(new Producto(2, "Mouse Logitech MX", "Periféricos", 99.99));
    }

    // GET: Obtener todos los productos
    @GET
    public List<Producto> obtenerTodos() {
        return catalogo;
    }

    // GET: Obtener producto por ID
    @GET
    @Path("/{id}")
    public Response obtenerPorId(@PathParam("id") int id) {
        return catalogo.stream()
                .filter(p -> p.getId() == id)
                .findFirst()
                .map(p -> Response.ok(p).build())
                .orElse(Response.status(Response.Status.NOT_FOUND).build());
    }

    // POST: Agregar un nuevo producto
    @POST
    public Response agregarProducto(Producto nuevoProducto) {
        catalogo.add(nuevoProducto);
        return Response.status(Response.Status.CREATED).entity(nuevoProducto).build();
    }

    // PUT: Actualizar un producto existente
    @PUT
    @Path("/{id}")
    public Response actualizarProducto(@PathParam("id") int id, Producto productoActualizado) {
        for (int i = 0; i < catalogo.size(); i++) {
            if (catalogo.get(i).getId() == id) {
                productoActualizado.setId(id); // Aseguramos que mantenga el mismo ID
                catalogo.set(i, productoActualizado);
                return Response.ok(productoActualizado).build();
            }
        }
        return Response.status(Response.Status.NOT_FOUND).build();
    }

    // DELETE: Eliminar un producto
    @DELETE
    @Path("/{id}")
    public Response eliminarProducto(@PathParam("id") int id) {
        boolean eliminado = catalogo.removeIf(p -> p.getId() == id);
        if (eliminado) {
            return Response.noContent().build(); // 204 No Content es el estándar al eliminar
        }
        return Response.status(Response.Status.NOT_FOUND).build();
    }
}