<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registro - Dulcería Miguelito</title>

<link href="css/dulceria.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/4.0.0/model-viewer.min.js"></script>

</head>
<body>

<main class="container">

    <header class="hero card-pastel">
        <h1>🍬 Registro de Cliente</h1>
        <h2 class="destacado">Forma parte de nuestra familia dulce</h2>
    </header>

    <nav class="text-center mb-4">
    </nav>

    <div class="row">

        <!-- FORMULARIO -->
        <div class="col-lg-8">
            <div class="card-pastel">

                <h3 class="mb-4" style="color:var(--texto-morado);">🎁 Registrate</h3>

                <form action="nuevoCliente.jsp" method="post" id="formCliente">

                    <table class="table table-borderless">

                        <tr>
                            <td><label for="nombre">Nombre completo</label></td>
                            <td>
                                <input type="text" id="nombre" name="txtNombre" class="form-control" required>
                            </td>
                        </tr>

                        <tr>
                            <td><label for="cedula">Cédula</label></td>
                            <td><input type="text" id="cedula" name="txtCedula" class="form-control" maxlength="10" required></td>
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
                            <td>Lugar de Residencia</td>
                            <td>
                                <label><input type="radio" name="rdResidencia" value="Sur" checked> Sur</label>
                                <label class="ms-3"><input type="radio" name="rdResidencia" value="Norte"> Norte</label>
                                <label class="ms-3"><input type="radio" name="rdResidencia" value="Centro"> Centro</label>
                            </td>
                        </tr>

                        <tr>
                            <td><label for="foto">Foto o Documento</label></td>
                            <td><input type="file" id="foto" name="fileFoto" class="form-control"></td>
                        </tr>

                        <tr>
                            <td><label for="fecha">Fecha de nacimiento</label></td>
                            <td><input type="date" id="fecha" name="mFecha" class="form-control" required></td>
                        </tr>

                        <tr>
                            <td><label for="color">Color favorito</label></td>
                            <td><input type="color" id="color" name="cColor" class="form-control form-control-color"></td>
                        </tr>

                        <tr>
                            <td><label for="email">Correo</label></td>
                            <td><input type="email" id="email" name="txtCorreo" class="form-control" required></td>
                        </tr>

                        <tr>
                            <td><label for="clave">Contraseña</label></td>
                            <td><input type="password" id="clave" name="txtClave" class="form-control" minlength="6" required></td>
                        </tr>

                    </table>

                    <div class="botones">
                        <input type="submit" value="🎉 Registrarme">
                        <input type="reset" value="🔄 Limpiar">
                    </div>

                </form>
            </div>
        </div>

        <!-- ASIDE 3D -->
        <div class="col-lg-4">
            <aside class="card-pastel">

                <model-viewer
                    src="3D/cat.glb"
                    camera-controls autoplay shadow-intensity="1"
                    alt="Gato saludando"
                    style="width:100%; height:350px;">
                </model-viewer>

                <div class="beneficios">
                    <h4>✨ Beneficios</h4>
                    <ul class="text-start">
                        <li>15% de descuento inicial</li>
                        <li>Ofertas exclusivas</li>
                        <li>Puntos por compras</li>
                        <li>Envíos gratis desde $30</li>
                    </ul>
                </div>

            </aside>
        </div>
    </div>

    <footer class="card-pastel">
        <ul class="d-flex justify-content-center gap-4 list-unstyled">
            <li><a href="https://www.facebook.com/" target="_blank">Facebook</a></li>
            <li><a href="https://www.instagram.com/" target="_blank">Instagram</a></li>
            <li><a href="https://x.com/" target="_blank">Twitter</a></li>
        </ul>
        <p>&copy; 2025 Dulcería Miguelito</p>
    </footer>

</main>

<script src="JS/recuperarJS.js"></script>

</body>
</html>
