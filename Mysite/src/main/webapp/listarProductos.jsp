<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Listado de Productos</title>
</head>
<body>
<h2>Productos Registrados</h2>

<table border="1" cellpadding="5">
    <tr>
        <th>ID</th><th>Nombre</th><th>Precio</th><th>Stock</th>
        <th>Descripción</th><th>Imagen</th><th>Estado</th><th>Acciones</th>
    </tr>

<%
    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/bd_productos", "postgres", "1234");

        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM tb_producto ORDER BY id_prod");

        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id_prod") %></td>
        <td><%= rs.getString("nombre") %></td>
        <td><%= rs.getBigDecimal("precio") %></td>
        <td><%= rs.getInt("stock") %></td>
        <td><%= rs.getString("descripcion") %></td>
        <td><img src="<%= rs.getString("imagen") %>" width="80"></td>
        <td><%= rs.getInt("estado") == 1 ? "Activo" : "Inactivo" %></td>
        <td>
            <a href="editarProducto.jsp?id=<%= rs.getInt("id_prod") %>">Editar</a> |
            <a href="eliminarProducto.jsp?id=<%= rs.getInt("id_prod") %>"
               onclick="return confirm('¿Seguro de eliminar?')">Eliminar</a>
        </td>
    </tr>
<%
        }

        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</table>

<br>
<a href="agregarProducto.jsp">Agregar Nuevo Producto</a>

</body>
</html>
