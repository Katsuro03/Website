<%@ page import="com.productos.seguridad.Usuario" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String id = request.getParameter("id");
    String mensaje = "";

    if (id != null && !id.isEmpty()) {
        Usuario usu = new Usuario();
        mensaje = usu.eliminarUsuario(id); // Llama al método que ya escribiste
    } else {
        mensaje = "ID de usuario no válido.";
    }

    // Después de eliminar, podrías redirigir a la lista de usuarios:
    response.setHeader("Refresh", "3; URL=usuarios.jsp");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Eliminar Usuario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
    <div class="alert alert-info">
        <%= mensaje %>
        <br>
        Serás redirigido a la lista de usuarios en 3 segundos...
    </div>
</body>
</html>
