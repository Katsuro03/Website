<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    Class.forName("org.postgresql.Driver");
    con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/bd_productos","postgres","1234");
    
    ps = con.prepareStatement("SELECT * FROM tb_producto WHERE id_prod=?");
    ps.setInt(1, id);
    rs = ps.executeQuery();
    rs.next();
%>

<!DOCTYPE html>
<html>
<head><title>Editar Producto</title></head>
<body>

<h2>Editar Producto</h2>

<form action="actualizarProducto.jsp" method="post">
    <input type="hidden" name="id" value="<%= id %>">

    Nombre: <input type="text" name="nombre" value="<%= rs.getString("nombre") %>"><br><br>
    Precio: <input type="number" step="0.01" name="precio" value="<%= rs.getBigDecimal("precio") %>"><br><br>
    Stock: <input type="number" name="stock" value="<%= rs.getInt("stock") %>"><br><br>
    Descripción: <input type="text" name="descripcion" value="<%= rs.getString("descripcion") %>"><br><br>
    Imagen: <input type="text" name="imagen" value="<%= rs.getString("imagen") %>"><br><br>
    Estado:
    <select name="estado">
        <option value="1" <%= rs.getInt("estado")==1?"selected":"" %>>Activo</option>
        <option value="0" <%= rs.getInt("estado")==0?"selected":"" %>>Inactivo</option>
    </select>
    <br><br>

    <button type="submit">Actualizar</button>
</form>

</body>
</html>
