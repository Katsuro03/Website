<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.*, com.productos.seguridad.Producto"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nuestros Productos - Dulcería Miguelito</title>

    <!-- MISMO CSS DEL INDEX -->
    <link href="css/dulceria.css" rel="stylesheet" type="text/css"/>

    <!-- Model Viewer -->
    <script type="module"
        src="https://ajax.googleapis.com/ajax/libs/model-viewer/4.0.0/model-viewer.min.js"></script>

</head>

<body>
    <main class="centrado">

        <!-- HEADER igual al index -->
        <header>
            <h1>🍬 Dulcería Miguelito</h1>
            <h2 class="destacado">Los mejores dulces del Sur - Calidad garantizada</h2>
        </header>
    <nav class="text-center mb-4">
        <a href="login.jsp">Login</a>
        <a href="productos.jsp">Nuestros Productos</a>
        <a href="servicios.jsp">Servicios</a>
        <a href="contactos.jsp">Conctactanos</a>
    </nav>
        <!-- SECCIÓN ESTILO INDEX -->
        <section class="mision">
            <h3>🍭 Nuestros Productos</h3>
            <p>Disfruta de la mejor selección de dulces. Calidad, sabor y tradición en cada bocado.</p>
        </section>

        <!-- LISTA DE PRODUCTOS -->
        <div class="grid-productos">

            <%
                Producto p = new Producto();
                List<Producto> lista = p.obtenerProductos();

                for (Producto prod : lista) {
            %>

            <div class="card-producto">

                <!-- Modelo 3D o imagen -->
                <model-viewer
                    src="<%= prod.getImagen() %>"
                    alt="<%= prod.getNombre() %>"
                    camera-controls
                    auto-rotate
                    shadow-intensity="1">
                </model-viewer>

                <h3><%= prod.getNombre() %></h3>

                <p class="precio">$<%= prod.getPrecio() %></p>

                <% if (prod.getStock() <= 10) { %>
                    <p class="stock stock-bajo">Stock: <%= prod.getStock() %> (bajo)</p>
                <% } else { %>
                    <p class="stock">Stock: <%= prod.getStock() %></p>
                <% } %>

            </div>

            <% } %>

        </div>

    </main>

    <!-- FOOTER igual al index -->
    <footer>
        <ul>
            <li><a href="#" target="_blank">📘 Facebook</a></li>
            <li><a href="#" target="_blank">📷 Instagram</a></li>
            <li><a href="#" target="_blank">🐦 Twitter</a></li>
        </ul>
        <p>&copy; 2025 Dulcería Miguelito - Carlos Pilatuña</p>
    </footer>
</body>
</html>