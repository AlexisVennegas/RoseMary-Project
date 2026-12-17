<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Flores - Panel de administración · RoseMary</title>
    <%-- contextPath = "/RoseMary". Se pone SIEMPRE delante de css, js e img para
         que las rutas funcionen desde cualquier URL (/admin, /admin/flores...) --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body data-base="${pageContext.request.contextPath}">

<div class="layout">

    <!-- =============== MENU LATERAL =============== -->
    <aside class="sidebar">

        <img src="${pageContext.request.contextPath}/imagenes/Logotipo.png" class="logoImagen" alt="RoseMary" />

        <nav class="menu" aria-label="Secciones del panel">
            <a class="menu-item" href="${pageContext.request.contextPath}/admin">
                <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3a9 9 0 1 0 9 9h-9z"/><path d="M15 3.5A9 9 0 0 1 20.5 9H15z"/></svg>
                Panel
            </a>
            <a class="menu-item activo" href="#flores" data-seccion="flores" aria-current="page">
                <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M5 19c0-9 6-14 15-14 0 9-5 15-14 15"/><path d="M5 19l9-9"/></svg>
                Flores
            </a>
            <a class="menu-item" href="#">
                <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="9" r="3.5"/><path d="M12 12.5V21M8 21h8"/></svg>
                Ramos
            </a>
            <a class="menu-item" href="#">
                <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 5h6a2 2 0 0 1 2 2v12a2 2 0 0 0-2-2H4z"/><path d="M20 5h-6a2 2 0 0 0-2 2v12a2 2 0 0 1 2-2h6z"/></svg>
                Catálogo
            </a>
            <a class="menu-item" href="#">
                <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><rect x="5" y="4" width="14" height="17" rx="2"/><path d="M9 9h6M9 13h6M9 17h4"/></svg>
                Pedidos
            </a>
            <a class="menu-item" href="#usuarios" data-seccion="usuarios">
                <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="8" r="3"/><path d="M3 20c0-3.3 2.7-6 6-6s6 2.7 6 6"/><circle cx="17" cy="9" r="2.5"/><path d="M16 14.2c2.8.2 5 2.5 5 5.3"/></svg>
                Usuarios
            </a>
        </nav>

        <div class="sidebar-pie">
            <div class="admin-usuario">
                <span class="avatar" aria-hidden="true">${fn:toUpperCase(fn:substring(sessionScope.usuario.nombre, 0, 1))}</span>
                <span>
                    <strong class="admin-nombre"><c:out value="${sessionScope.usuario.nombre}"/></strong>
                    <small class="admin-rol">ADMINISTRADOR</small>
                </span>
            </div>
            <a class="cerrar-sesion" href="${pageContext.request.contextPath}/logout">
                <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M10 4H5v16h5M14 8l4 4-4 4M18 12H9"/></svg>
                Cerrar sesión
            </a>
        </div>
    </aside>

    <!-- =============== CONTENIDO =============== -->
    <main class="contenido">

    <div class="seccion" id="seccion-flores">

        <header class="cabecera">
            <div>
                <h1>Flores</h1>
                <p class="subtitulo">Gestionando <c:out value="${fn:length(flores)}"/> flores registradas</p>
            </div>
            <button type="button" class="btn btn-verde" id="btnNueva">+ Nueva flor</button>
        </header>


        <%-- Mensaje de error que manda el servlet (validaciones, fallo al guardar o borrar) --%>
        <c:if test="${not empty error}">
            <p class="mensaje-error"><c:out value="${error}"/></p>
        </c:if>

        <%-- Filtros: una pestaña por cada categoria de la BD.
             El valor de data-filtro es el id de la categoria; el JS lo compara con el data-categoria de cada fila --%>
        <div class="chips" role="group" aria-label="Filtrar flores">
            <button type="button" class="chip activo" data-filtro="todas">Todas</button>
            <c:forEach var="cat" items="${categorias}">
                <button type="button" class="chip" data-filtro="${cat.id}"><c:out value="${cat.nombre}"/></button>
            </c:forEach>
            <button type="button" class="chip" data-filtro="agotadas">Agotadas</button>
        </div>

        <%-- Tabla. Cada fila lleva sus datos en atributos data-*: el JS los usa
             para rellenar el formulario del panel lateral al pulsar el lapiz. --%>
        <section class="tarjeta">
            <div class="tabla-scroll">
                <table class="tabla" id="tablaFlores">
                    <thead>
                    <tr>
                        <th class="col-check"><input type="checkbox" id="marcarTodas" aria-label="Seleccionar todas"></th>
                        <th>Imagen</th>
                        <th>Nombre de la flor</th>
                        <th>Categoría</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Estado</th>
                        <th><span class="solo-lector">Acciones</span></th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="f" items="${flores}">
                        <tr data-id="${f.id}"
                            data-nombre="<c:out value='${f.nombre}'/>"
                            data-descripcion="<c:out value='${f.descripcion}'/>"
                            data-categoria="${f.categoria.id}"
                            data-precio="${f.precio}"
                            data-stock="${f.stock}"
                            data-imagen="<c:out value='${f.imagen}'/>">

                            <td class="col-check"><input type="checkbox" class="marca"></td>

                            <td>
                                <c:choose>
                                    <c:when test="${not empty f.imagen}">
                                        <span class="miniatura"><img src="${pageContext.request.contextPath}/<c:out value='${f.imagen}'/>" alt=""></span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="miniatura">🌸</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td class="celda-nombre"><c:out value="${f.nombre}"/></td>
                            <td class="celda-suave"><c:out value="${f.categoria.nombre}"/></td>
                            <td><fmt:formatNumber value="${f.precio}" minFractionDigits="2" maxFractionDigits="2"/> €</td>
                            <td><c:out value="${f.stock}"/></td>

                            <td>
                                <c:choose>
                                    <c:when test="${f.stock == 0}"><span class="estado agotada">Agotada</span></c:when>
                                    <c:otherwise><span class="estado ok">Disponible</span></c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <button type="button" class="btn-icono" data-editar aria-label="Editar <c:out value='${f.nombre}'/>">
                                    <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20h4L19 9l-4-4L4 16z"/></svg>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
                <p class="sin-resultados" id="sinResultados" hidden>No hay flores con este filtro.</p>
                <c:if test="${empty flores}">
                    <p class="sin-resultados">Todavía no hay flores registradas.</p>
                </c:if>
            </div>

            <footer class="tabla-pie">
                <label for="porPagina">Mostrar</label>
                <select id="porPagina" class="select-mini">
                    <option>10</option>
                    <option>25</option>
                    <option>50</option>
                </select>
                <span>registros por página</span>
            </footer>
        </section>

    </div><!-- fin #seccion-flores -->

        <div class="seccion" id="seccion-usuarios" hidden>
            <header class="cabecera">
                <div>
                    <h1>Usuarios</h1>
                    <p class="subtitulo">Hay <c:out value="${fn:length(usuarios)}"/> usuarios registrados</p>
                </div>
            </header>

            <section class="tarjeta">
                <div class="tabla-scroll">
                    <table class="tabla">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Email</th>
                            <th>Rol</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="u" items="${usuarios}">
                            <tr>
                                <td><c:out value="${u.id}"/></td>
                                <td class="celda-nombre"><c:out value="${u.nombre}"/></td>
                                <td class="celda-suave"><c:out value="${u.email}"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.rol == 'ADMIN'}"><span class="estado ok">ADMIN</span></c:when>
                                        <c:otherwise><span class="estado neutro"><c:out value="${u.rol}"/></span></c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                    <c:if test="${empty usuarios}">
                        <p class="sin-resultados">No hay usuarios registrados.</p>
                    </c:if>
                </div>
            </section>
        </div>

    </main>
</div>

<!-- =============== PANEL LATERAL DERECHO: EDITAR / NUEVA FLOR =============== -->
<div class="velo" id="velo" hidden></div>

<aside class="drawer" id="drawer" role="dialog" aria-modal="true" aria-labelledby="drawerTitulo" aria-hidden="true">

    <header class="drawer-cabecera">
        <div>
            <h2 id="drawerTitulo">Editar flor</h2>
            <p class="drawer-id" id="drawerId">ID: FL-00000</p>
        </div>
        <button type="button" class="btn-cerrar" id="btnCerrar" aria-label="Cerrar panel">
            <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18"/></svg>
        </button>
    </header>

    <%-- Un solo formulario para crear, editar y eliminar:
         - id vacio            -> el servlet crea una flor nueva
         - id con valor        -> el servlet actualiza esa flor
         - accion = "eliminar" -> el servlet la borra (lo envia el boton rojo)
         enctype multipart es necesario para poder subir la imagen. --%>
    <form class="drawer-form" id="formFlor" method="post"
          action="${pageContext.request.contextPath}/admin/flores"
          enctype="multipart/form-data">

        <input type="hidden" name="id" id="campoId">

        <div class="drawer-campos">

            <div class="campo">
                <label for="campoNombre">Nombre de la flor</label>
                <input type="text" id="campoNombre" name="nombre" required maxlength="100">
            </div>

            <div class="campo">
                <label for="campoDescripcion">Descripción</label>
                <textarea id="campoDescripcion" name="descripcion" rows="3"></textarea>
            </div>

            <div class="campo">
                <label for="campoCategoria">Categoría</label>
                <select id="campoCategoria" name="idCategoria" required>
                    <c:forEach var="cat" items="${categorias}">
                        <option value="${cat.id}"><c:out value="${cat.nombre}"/></option>
                    </c:forEach>
                </select>
            </div>

            <div class="fila-2">
                <div class="campo">
                    <label for="campoPrecio">Precio (€)</label>
                    <div class="con-sufijo">
                        <input type="number" id="campoPrecio" name="precio" min="0" step="0.01" required>
                        <span>€</span>
                    </div>
                </div>
                <div class="campo">
                    <label for="campoStock">Stock (uds.)</label>
                    <input type="number" id="campoStock" name="stock" min="0" step="1" required>
                </div>
            </div>

            <div class="campo">
                <span class="etiqueta">Imagen de la flor</span>
                <div class="dropzone" id="dropzone">
                    <div class="vista-previa" id="vistaPrevia">
                        <img id="imgPrevia" alt="Vista previa de la imagen" hidden>
                        <span id="iconoPrevia" aria-hidden="true">🌹</span>
                    </div>
                    <p>Arrastra una imagen o haz clic<br>para subir</p>
                    <button type="button" class="btn btn-verde btn-pequeno" id="btnSubir">SUBIR IMAGEN</button>
                    <input type="file" id="campoImagen" name="imagen" accept="image/*" hidden>
                </div>
            </div>

        </div><!-- fin .drawer-campos (esta parte hace scroll) -->

        <!-- Pie fijo: los botones siempre se ven aunque la pantalla sea baja -->
        <div class="drawer-pie">
            <div class="drawer-botones">
                <button type="button" class="btn btn-borde" id="btnCancelar">Cancelar</button>
                <button type="submit" class="btn btn-rosa">Guardar cambios</button>
            </div>

            <div class="drawer-eliminar" id="zonaEliminar">
                <%-- type=submit con name/value: envia el formulario con accion=eliminar.
                     formnovalidate evita que los campos "required" bloqueen el borrado.
                     onclick devuelve false si el usuario cancela el confirm y no se envia nada. --%>
                <button type="submit" name="accion" value="eliminar" formnovalidate
                        class="btn-eliminar" id="btnEliminar"
                        onclick="return confirm('¿Seguro que quieres eliminar esta flor?');">
                    <svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13"/></svg>
                    Eliminar flor
                </button>
            </div>
        </div><!-- fin .drawer-pie -->
    </form>
</aside>

<div class="aviso" id="aviso" role="status" aria-live="polite" hidden></div>

<script src="${pageContext.request.contextPath}/JS/admin.js"></script>
</body>
</html>
