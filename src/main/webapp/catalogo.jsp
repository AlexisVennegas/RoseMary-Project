<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Flor" %>
<%@ page import="model.Usuario" %>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    // Recupero las flores enviadas desde CatalogoServlet
    List<Flor> flores = (List<Flor>) request.getAttribute("flores");

    // Recupero los filtros seleccionados
    String buscar = request.getParameter("buscar");
    String precioSeleccionado = request.getParameter("precio");
    String eventoSeleccionado = request.getParameter("evento");

    // Evito valores nulos
    if (buscar == null) buscar = "";
    if (precioSeleccionado == null) precioSeleccionado = "";
    if (eventoSeleccionado == null) eventoSeleccionado = "";

    // Preparo el texto de búsqueda para mostrarlo en el input
    String buscarSeguro = buscar.replace("&", "&amp;")
                               .replace("\"", "&quot;")
                               .replace("<", "&lt;")
                               .replace(">", "&gt;");
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <title>Catálogo - RoseMary</title>
    <link rel="stylesheet" href="css/catalogo.css">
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

            <a href="#">Cesta</a>

            <% if (usuario != null) { %>

                <a href="perfil.jsp" class="btn-login">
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

<main class="catalogo-container">

    <!-- PRESENTACION DEL CATALOGO -->

    <section class="catalogo-presentacion">

        <p class="subtitulo">FLORES PARA CADA MOMENTO</p>

        <h1>Nuestro catálogo</h1>

        <p>
            Descubre nuestras flores y encuentra las que mejor
            acompañan cada ocasión especial.
        </p>

    </section>


    <!-- BUSCADOR Y FILTROS -->

    <section class="catalogo-filtros">

        <h2>Encuentra tus flores favoritas</h2>

        <!-- Formulario que envia todos los filtros al servlet -->
        <form action="catalogo" method="get">

            <!-- BUSCADOR -->

            <label for="buscar">Buscar flores</label>

            <input type="text"
                   id="buscar"
                   name="buscar"
                   placeholder="Busca tu flor favorita"
                   value="<%= buscarSeguro %>">


            <!-- FILTRO POR PRECIO -->

            <label for="precio">Precio</label>

            <select id="precio" name="precio">

                <option value="">Todos los precios</option>

                <option value="hasta2"
                    <%= "hasta2".equals(precioSeleccionado) ? "selected" : "" %>>
                    Hasta 2 €
                </option>

                <option value="2a3"
                    <%= "2a3".equals(precioSeleccionado) ? "selected" : "" %>>
                    De 2 € a 3 €
                </option>

                <option value="3a5"
                    <%= "3a5".equals(precioSeleccionado) ? "selected" : "" %>>
                    De 3 € a 5 €
                </option>

                <option value="mas5"
                    <%= "mas5".equals(precioSeleccionado) ? "selected" : "" %>>
                    Más de 5 €
                </option>

            </select>


            <!-- FILTRO POR EVENTO -->

            <label for="evento">Ocasión especial</label>

            <select id="evento" name="evento">

                <option value="">Todas las ocasiones</option>

                <option value="1"
                    <%= "1".equals(eventoSeleccionado) ? "selected" : "" %>>
                    Cumpleaños
                </option>

                <option value="2"
                    <%= "2".equals(eventoSeleccionado) ? "selected" : "" %>>
                    Bodas
                </option>

                <option value="3"
                    <%= "3".equals(eventoSeleccionado) ? "selected" : "" %>>
                    Aniversarios
                </option>

                <option value="4"
                    <%= "4".equals(eventoSeleccionado) ? "selected" : "" %>>
                    Luto
                </option>

                <option value="5"
                    <%= "5".equals(eventoSeleccionado) ? "selected" : "" %>>
                    Nacimientos
                </option>

            </select>


            <!-- BOTONES -->

            <button type="submit">
                Aplicar filtros
            </button>

            <a href="catalogo" class="btn-limpiar">
                Limpiar filtros
            </a>

        </form>

    </section>



    <!-- LISTADO DE FLORES -->

    <section class="catalogo-flores">

        <h2>Nuestras flores</h2>

        <div class="tarjetas-flores">

            <% if (flores != null && !flores.isEmpty()) {

                for (Flor flor : flores) { %>

                <article class="tarjeta-flor">

                    <!-- IMAGEN -->

                    <div class="flor-imagen">

                        <img src="<%= request.getContextPath() %>/<%= flor.getImagen() %>"
                             alt="Imagen de <%= flor.getNombre() %>">

                    </div>


                    <!-- INFORMACION -->

                    <div class="flor-informacion">

                        <h3><%= flor.getNombre() %></h3>

                        <p class="flor-descripcion">
                            <%= flor.getDescripcion() %>
                        </p>

                        <p class="flor-precio">
                            <%= flor.getPrecio() %> € / unidad
                        </p>


                        <!-- DISPONIBILIDAD -->

                        <% if (flor.getStock() > 0) { %>

                            <p class="flor-disponible">
                                Disponible
                            </p>

                        <% } else { %>

                            <p class="flor-agotada">
                                Agotada
                            </p>

                        <% } %>


                        <!-- BOTON PARA EL CARRITO -->

                        <% if (flor.getStock() > 0) { %>

                            <form action="carrito" method="post">

                                <input type="hidden"
                                       name="accion"
                                       value="agregar">

                                <input type="hidden"
                                       name="idFlor"
                                       value="<%= flor.getId() %>">

                                <input type="hidden"
                                       name="cantidad"
                                       value="1">

                                <button type="submit" class="btn-agregar">
                                    Añadir a la cesta
                                </button>

                            </form>

                        <% } else { %>

                            <button type="button" disabled>
                                No disponible
                            </button>

                        <% } %>

                    </div>

                </article>

            <% }

            } else { %>

                <p class="sin-resultados">
                    No hemos encontrado flores con esos criterios.
                </p>

            <% } %>

        </div>

    </section>

</main>


<footer>

    <div class="footer-logo">
        <img src="imagenes/logo.png" alt="Logo RoseMary">
    </div>

    <p>Flores para acompañar tu vida.</p>

</footer>

</body>
</html>