<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="model.Usuario" %>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Registro - RoseMary</title>

    <link rel="stylesheet" href="css/registro.css">

</head>

<body>

<header>

    <div class="barra-superior">
        <p>Que sigan floreciendo las cosas bonitas.</p>
    </div>

    <nav class="navbar">

        <div class="menu-izquierda">
            <a href="catalogo">Catálogo</a>
            <a href="#">Crea tu ramo</a>
        </div>

        <div class="logo">
            <a href="index.jsp">
                <img src="imagenes/logo.png" alt="Logo RoseMary">
            </a>
        </div>

        <div class="menu-derecha">

            <details class="contacto">
                <summary>Contacto</summary>

                <div class="contacto-desplegable">
                    <p class="contacto-titulo">Contacta con nosotros</p>

                    <p>📞 Teléfono</p>
                    <a href="tel:612345678">+34 612 345 678</a>

                    <p>🌸 Síguenos</p>
                    <a href="#">Instagram</a>
                    <a href="#">TikTok</a>
                    <a href="#">Facebook</a>
                </div>
            </details>

            <a href="#" class="btn-cesta">Cesta</a>

            <% if (usuario != null) { %>

                <a href="logout" class="btn-login">
                    <img src="imagenes/rosa_para_login.png" alt="Perfil">
                </a>

            <% } else { %>

                <a href="login.jsp" class="btn-login">
                    <img src="imagenes/rosa_para_login.png" alt="Login">
                </a>

            <% } %>

        </div>

    </nav>

</header>

<main class="registro-container">

    <div class="contenido-registro">

        <div class="cabecera-registro">

            <h1>Crear una cuenta</h1>

            <p id = "frase_introductoria">
                Regístrate para gestionar tus pedidos y recibir
                nuestras novedades
            </p>

        </div>
        <br>
        <div class="registro-contenido">

            <section class="formulario-registro">

                <%
                String error = (String) request.getAttribute("error");
                if(error != null){
                %>

                <p class="mensaje-error">
                    <%= error %>
                </p>

                <%
                }
                %>

                <form action="registro" method="post">

                    <label for="nombre">
                        Nombre completo
                    </label>

                    <input
                            type="text"
                            id="nombre"
                            name="nombre"
                            placeholder="Ej: Sofía García"
                            required>

                    <label for="email">
                        Correo electrónico
                    </label>

                    <input
                            type="email"
                            id="email"
                            name="email"
                            placeholder="ejemplo@correo.com"
                            required>

                    <label for="password">
                        Contraseña
                    </label>

                    <input
                            type="password"
                            id="password"
                            name="password"
                            placeholder="Mínimo 8 caracteres"
                            minlength="8"
                            required>

                    <label for="confirmPassword">
                        Confirmar contraseña
                    </label>

                    <input
                            type="password"
                            id="confirmPassword"
                            name="password2"
                            minlength="8"
                            required>

                    <div class="checkbox-grupo">

                        <input
                                type="checkbox"
                                id="terminos"
                                required>

                        <label for="terminos">
                            Acepto los Términos y condiciones y la Política de privacidad.
                        </label>

                    </div>

                    <br>

                    <div class="checkbox-grupo">

                        <input
                                type="checkbox"
                                id="newsletter">

                        <label for="newsletter">
                            Quiero recibir ofertas exclusivas y novedades de RoseMary
                            por correo electrónico.
                        </label>

                    </div>

                    <button type="submit">
                        Registrarse
                    </button>

                    <p class="texto-login">
                        ¿Ya tienes cuenta?
                        <a href="login.jsp">
                            Inicia sesión
                        </a>
                    </p>

                </form>

            </section>

        </div>

    </div>

</main>

</body>

</html>