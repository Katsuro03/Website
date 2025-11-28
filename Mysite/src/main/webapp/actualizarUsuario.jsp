<%@ page import="com.productos.seguridad.Usuario" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Usuario u = new Usuario().obtenerUsuarioPorId(id);

    if (u == null) {
        out.println("<h2>Usuario no encontrado</h2>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Editar Usuario</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="container mt-4">

<h2 class="mb-4">Editar Usuario</h2>

<form action="procesarActualizacion.jsp" method="post">

    <input type="hidden" name="id" value="<%=u.getId()%>">

    <label>Nombre</label>
    <input type="text" name="nombre" class="form-control" value="<%=u.getNombre()%>" required>

    <label class="mt-2">Cédula</label>
    <input type="text" name="cedula" class="form-control" value="<%=u.getCedula()%>" required>

    <label class="mt-2">Correo</label>
    <input type="email" name="correo" class="form-control" value="<%=u.getCorreo()%>" required>

    <label class="mt-2">Clave</label>
    <input type="text" name="clave" class="form-control" value="<%=u.getClave()%>" required>

    <label class="mt-2">Perfil</label>
    <input type="number" name="perfil" class="form-control" value="<%=u.getPerfil()%>" required>

    <label class="mt-2">Estado Civil</label>
    <input type="number" name="estado" class="form-control" value="<%=u.getEstado()%>" required>

    <button class="btn btn-primary mt-4">Actualizar Usuario</button>

</form>

</body>
</html>
