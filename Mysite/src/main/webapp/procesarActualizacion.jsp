<%@ page import="com.productos.seguridad.Usuario" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    Usuario u = new Usuario();
    u.setId(Integer.parseInt(request.getParameter("id")));
    u.setNombre(request.getParameter("nombre"));
    u.setCedula(request.getParameter("cedula"));
    u.setCorreo(request.getParameter("correo"));
    u.setClave(request.getParameter("clave"));
    u.setPerfil(Integer.parseInt(request.getParameter("perfil")));
    u.setEstado(Integer.parseInt(request.getParameter("estado")));

    String msg = u.actualizarUsuario();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Resultado</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">

<div class="alert alert-info">
    <%= msg %>
</div>

<a href="reporteUsuarios.jsp" class="btn btn-secondary">Volver</a>

</body>
</html>
