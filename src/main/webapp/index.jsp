<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <title>RoseMary</title>

    <link rel="stylesheet" href="css/index.css">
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
            <img src="imagenes/logo.png" alt="Logo RoseMary">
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

                <div class="perfil-usuario">

                    <%-- Compruebo si el usuario es administrador o cliente --%>

                    <a href="<%= "ADMIN".equals(String.valueOf(usuario.getRol())) ? "admin" : "perfil.jsp" %>"
                       class="btn-login">

                        <img src="imagenes/rosa_para_login.png" alt="Perfil">

                        <span class="nombre-usuario">
                            <%= usuario.getNombre().split(" ")[0] %>
                        </span>

                    </a>

                </div>

            <% } else { %>

                <a href="login.jsp" class="btn-login">
                    <img src="imagenes/rosa_para_login.png" alt="Login">
                </a>

            <% } %>

        </div>

    </nav>

</header>

<main>

    <section class="hero">

        <div class="hero-texto">

            <p class="subtitulo">
                FLORES PARA LO QUE SIENTES
            </p>

            <h1>
                Hay cosas que <br>
                se dicen mejor <br>
                con flores.
            </h1>

            <p class="descripcion">
                Ramos de temporada, manos que cuidan y pequeños
                detalles que convierten un día cualquiera en especial.
            </p>

            <a href="catalogo" class="btn-descubrir">
                <span>Descubre los ramos ↗ </span>
            </a>


        </div>

        <div class="hero-imagen">
            <img src="imagenes/ramo_inicio.png" alt="Ramo principal">
        </div>

    </section>

    <section class="beneficios">

        <div>01 &nbsp; Flores de temporada</div>
        <div>02 &nbsp; Cada ramo, único</div>
        <div>03 &nbsp; Preparados a mano</div>
        <div>04 &nbsp; Detalles con intención</div>

    </section>


    <section class="ramos">

        <div class="titulo-seccion">

            <div>
                <p class="subtitulo-seccion">
                    UN POCO DE NATURALEZA, MUCHO QUE SENTIR
                </p>

                <h2>Encuentra tu ramo favorito</h2>
            </div>

            <a href="catalogo" class="ver-ramos">
                Ver todos los ramos
                <span>↗</span>
            </a>

        </div>


        <div class="tarjetas-ramos">

            <article class="ramo">

                <img src="imagenes/ramo_rosa.png" alt="ramo_rosa">

                <h3>Brisa rosa</h3>

                <p>Rosas y flores en tonos suaves</p>

                <span>Desde 36 €</span>

            </article>


            <article class="ramo">

                <img src="imagenes/ramo_amarillo.png" alt="ramo_amarillo">

                <h3>Luz de abril</h3>

                <p>Una mezcla alegre y delicada</p>

                <span>Desde 42 €</span>

            </article>


            <article class="ramo">

                <img src="imagenes/ramo_verde.png" alt="ramo_verde">

                <h3>Jardín silvestre</h3>

                <p>Flores con un espíritu libre</p>

                <span>Desde 39 €</span>

            </article>

        </div>

    </section>


    <section class="historia">

        <div class="historia-imagen">

            <img src="imagenes/florista.png" alt="Florista">

        </div>

        <div class="historia-texto">

            <p class="subtitulo-seccion">
                EL ALMA DE ROSEMARY
            </p>

            <h2>
                Flores, manos<br>
                y mucho cariño.
            </h2>

            <p>
                Nos gusta la belleza de lo sencillo,
                elegir cada flor, combinar sus matices y
                dejar que la naturaleza marque el ritmo.
                Así nace cada ramo de RoseMary.
            </p>
            <br>

            <a href="#" class="btn-crear">
                <span>Crear tu propio ramo ↗ </span>
            </a>

        </div>

    </section>


    <section class="newsletter">

        <div>

            <h2>Que sigan floreciendo las cosas bonitas.</h2>
            <br>
            <p>
                Ideas para cuidar tus flores y novedades de temporada.
            </p>

        </div>

        <form>

            <input
                    type="email"
                    placeholder="Tu correo electrónico">

            <button type="submit">
                Suscribirme
            </button>

        </form>

    </section>


</main>

<footer>

    <div class="footer-logo">
        <img src="imagenes/logo.png" alt="Logo RoseMary">
    </div>

    <p>
        Flores para acompañar tu vida.
    </p>

</footer>

</body>
</html>