<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
 <link href="css/dulceria.css" rel="stylesheet" type="text/css"/>
<html>
<head>
    <title>Agregar Producto</title>
</head>
<body>
<h2>Agregar Producto</h2>

<form action="guardarProducto.jsp" method="post">
    Nombre: <input type="text" name="nombre" required><br><br>
    Precio: <input type="number" name="precio" step="0.01" required><br><br>
    Stock: <input type="number" name="stock" required><br><br>
    Descripción: <input type="text" name="descripcion"><br><br>
    Imagen (ruta): <input type="text" name="imagen"><br><br>

    <button type="submit">Guardar</button>
</form>

</body>
</html>
