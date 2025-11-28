<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    String nombre = request.getParameter("nombre");
    String precio = request.getParameter("precio");
    String stock = request.getParameter("stock");
    String descripcion = request.getParameter("descripcion");
    String imagen = request.getParameter("imagen");
    int estado = Integer.parseInt(request.getParameter("estado"));

    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/bd_productos","postgres","1234");

        PreparedStatement ps = con.prepareStatement(
            "UPDATE tb_producto SET nombre=?, precio=?, stock=?, descripcion=?, imagen=?, estado=? WHERE id_prod=?");

        ps.setString(1, nombre);
        ps.setBigDecimal(2, new java.math.BigDecimal(precio));
        ps.setInt(3, Integer.parseInt(stock));
        ps.setString(4, descripcion);
        ps.setString(5, imagen);
        ps.setInt(6, estado);
        ps.setInt(7, id);

        ps.executeUpdate();
        con.close();

        response.sendRedirect("listarProductos.jsp");

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
