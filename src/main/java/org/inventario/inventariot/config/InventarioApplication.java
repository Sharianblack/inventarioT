package org.inventario.inventariot.config;

import jakarta.ws.rs.ApplicationPath;
import jakarta.ws.rs.core.Application;

@ApplicationPath("/inventario")
public class InventarioApplication extends Application {
    // Esta clase suele ir vacía, solo sirve para definir la ruta base del microservicio.
}