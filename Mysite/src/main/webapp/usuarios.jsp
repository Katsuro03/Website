<%@ page import="java.util.*,com.productos.seguridad.Usuario" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true" %>

<%
    Usuario usu = new Usuario();
    String reporte = usu.reporteUsuarios();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Usuarios del Sistema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="css/dulceria.css">
    
    
</head>
<body class="container mt-4">

    <h1 class="mb-3">📋 Gestión de Usuarios</h1>

    <h2>Listado de Usuarios</h2>
    <div>
        <%= reporte %>
    </div>

    <hr>


    <h2>Registrar nuevo cliente</h2>
    <form action="nuevoCliente.jsp" method="post" id="formCliente">
        <table class="table table-borderless">
            <tr>
                <td><label for="nombre">Nombre completo</label></td>
                <td><input type="text" id="nombre" name="txtNombre" required placeholder="Ej: Juan Pérez" class="form-control"></td>
            </tr>
            <tr>
                <td><label for="cedula">Cédula</label></td>
                <td><input type="text" id="cedula" name="txtCedula" maxlength="10" required placeholder="Ej: 1234567890" class="form-control"></td>
            </tr>
            <tr>
                <td><label for="estado">Estado Civil</label></td>
                <td>
                    <select id="estado" name="cmbEstado" class="form-select">
                        <option value="2">Soltero/a</option>
                        <option value="1">Casado/a</option>
                        <option value="3">Divorciado/a</option>
                        <option value="4">Amigo</option>
                        <option value="5">Viudo/a</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td><label for="email">Correo Electrónico</label></td>
                <td><input type="email" id="email" name="txtCorreo" required placeholder="usuario@proveedor.com" class="form-control"></td>
            </tr>
            <tr>
                <td><label for="clave">Contraseña</label></td>
                <td><input type="password" id="clave" name="txtClave" required minlength="6" placeholder="Mínimo 6 caracteres" class="form-control"></td>
            </tr>
        </table>
        <div>
            <input type="submit" value="🎁 Registrar Usuario" class="btn btn-success">
            <input type="reset" value="🔄 Limpiar" class="btn btn-secondary">
        </div>
    </form>

</body>
</html>
