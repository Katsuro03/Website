<%@ page import="java.sql.*" %>
<%
    String nombre = request.getParameter("nombre");
    String precio = request.getParameter("precio");
    String stock = request.getParameter("stock");
    String descripcion = request.getParameter("descripcion");
    String imagen = request.getParameter("imagen");

    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/bd_productos", "postgres", "1234");

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO tb_producto (nombre, precio, stock, descripcion, imagen, estado) VALUES (?, ?, ?, ?, ?, 1)");

        ps.setString(1, nombre);
        ps.setBigDecimal(2, new java.math.BigDecimal(precio));
        ps.setInt(3, Integer.parseInt(stock));
        ps.setString(4, descripcion);
        ps.setString(5, imagen);

        ps.executeUpdate();
        con.close();
        response.sendRedirect("listarProductos.jsp");

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
