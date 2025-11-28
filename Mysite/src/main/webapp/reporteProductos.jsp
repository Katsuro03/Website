<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reporte de Productos</title>
    <script type="module" src="https://cdnjs.cloudflare.com/ajax/libs/model-viewer/3.0.1/model-viewer.min.js"></script>
     <link rel="stylesheet" href="css/dulceria.css">
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #f4f4f4;
        }
        .btn {
            padding: 6px 12px;
            border-radius: 4px;
            text-decoration: none;
            color: white;
        }
        .btn-edit { background-color: #2196F3; }
        .btn-delete { background-color: #f44336; }
        .btn-add { background-color: #4CAF50; margin-bottom: 20px; display: inline-block; }
    </style>
</head>
<body>
<h2>Listado de Productos</h2>
<a href="agregarProducto.jsp" class="btn btn-add">Agregar Producto</a>

<%
    Connection conn = null;
    Statement st = null;
    ResultSet rs = null;
    try {
        Class.forName("org.postgresql.Driver");
        conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/bd_productos", "postgres", "1234");
        st = conn.createStatement();
        rs = st.executeQuery("SELECT * FROM tb_producto ORDER BY id_prod");
%>

<table>
    <tr>
        <th>ID</th>
        <th>Nombre</th>
        <th>Precio</th>
        <th>Stock</th>
        <th>Descripción</th>
        <th>Vista</th>
        <th>Acciones</th>
    </tr>

<%
    while(rs.next()) {
        String img = rs.getString("imagen");
        boolean isGLB = img != null && img.toLowerCase().endsWith(".glb");
%>
        <tr>
            <td><%= rs.getInt("id_prod") %></td>
            <td><%= rs.getString("nombre") %></td>
            <td>$<%= rs.getBigDecimal("precio") %></td>
            <td><%= rs.getInt("stock") %></td>
            <td><%= rs.getString("descripcion") %></td>
            <td>
                <% if (img != null && !img.equals("")) { %>
                    <% if (isGLB) { %>
                        <model-viewer src="<%= img %>" alt="Modelo 3D" style="width:120px;height:120px;" auto-rotate camera-controls></model-viewer>
                    <% } else { %>
                        <img src="<%= img %>" width="120" height="120" />
                    <% } %>
                <% } else { %>
                    Sin imagen
                <% } %>
            </td>
            <td>
                <a href="editarProducto.jsp?id=<%= rs.getInt("id_prod") %>" class="btn btn-edit">Editar</a>
                <a href="eliminarProducto.jsp?id=<%= rs.getInt("id_prod") %>" class="btn btn-delete" onclick="return confirm('¿Seguro?')">Eliminar</a>
            </td>
        </tr>
<%
    }
%>
</table>

<%
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (st != null) st.close();
        if (conn != null) conn.close();
    }
%>

</body>
</html>
