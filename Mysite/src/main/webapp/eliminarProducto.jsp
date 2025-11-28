<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));

    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/bd_productos","postgres","1234");

        PreparedStatement ps = con.prepareStatement(
            "DELETE FROM tb_producto WHERE id_prod=?");

        ps.setInt(1, id);
        ps.executeUpdate();

        con.close();
        response.sendRedirect("listarProductos.jsp");

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
