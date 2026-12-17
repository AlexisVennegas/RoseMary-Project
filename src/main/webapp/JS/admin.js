/* =====================================================================
   RoseMary · Panel de administración
   Por ahora todo ocurre en el navegador (maquetado). Mas adelante,
   guardar / eliminar enviaran los datos a un servlet.
   ===================================================================== */
(function () {
    'use strict';

    // ---------- Referencias a elementos ----------
    var drawer = document.getElementById('drawer');
    var velo = document.getElementById('velo');
    var form = document.getElementById('formFlor');
    var tabla = document.getElementById('tablaFlores');
    var base = document.body.dataset.base;   // /RoseMary (viene de la JSP)
    var aviso = document.getElementById('aviso');

    var campoId = document.getElementById('campoId');
    var campoNombre = document.getElementById('campoNombre');
    var campoDescripcion = document.getElementById('campoDescripcion');
    var campoCategoria = document.getElementById('campoCategoria');
    var campoPrecio = document.getElementById('campoPrecio');
    var campoStock = document.getElementById('campoStock');
    var campoImagen = document.getElementById('campoImagen');

    var drawerTitulo = document.getElementById('drawerTitulo');
    var drawerId = document.getElementById('drawerId');
    var zonaEliminar = document.getElementById('zonaEliminar');

    var dropzone = document.getElementById('dropzone');
    var imgPrevia = document.getElementById('imgPrevia');
    var iconoPrevia = document.getElementById('iconoPrevia');

    var elementoAnterior = null;   // para devolver el foco al cerrar
    var temporizadorAviso = null;

    // ---------- Panel lateral: abrir y cerrar ----------

    // fila = la <tr> que se quiere editar, o null para una flor nueva
    function abrirPanel(fila, origen) {
        elementoAnterior = origen || document.activeElement;

        if (fila) {
            rellenarFormulario(fila);
        } else {
            vaciarFormulario();
        }

        velo.hidden = false;
        drawer.classList.add('abierto');
        drawer.setAttribute('aria-hidden', 'false');
        campoNombre.focus();
    }

    function cerrarPanel() {
        drawer.classList.remove('abierto');
        drawer.setAttribute('aria-hidden', 'true');
        velo.hidden = true;
        if (elementoAnterior) {
            elementoAnterior.focus();
        }
    }

    function rellenarFormulario(fila) {
        var d = fila.dataset;   // todos los data-* de la fila

        drawerTitulo.textContent = 'Editar flor';
        drawerId.textContent = 'ID: ' + d.id;
        zonaEliminar.hidden = false;

        campoId.value = d.id;
        campoNombre.value = d.nombre;
        campoDescripcion.value = d.descripcion;
        campoCategoria.value = d.categoria;
        campoPrecio.value = d.precio;
        campoStock.value = d.stock;

        campoImagen.value = '';
        if (d.imagen) {
            mostrarVistaPrevia(base + '/' + d.imagen);
        } else {
            mostrarVistaPrevia('');
        }
    }

    function vaciarFormulario() {
        form.reset();
        drawerTitulo.textContent = 'Nueva flor';
        drawerId.textContent = 'Se asignará al guardar';
        zonaEliminar.hidden = true;
        campoId.value = '';
        mostrarVistaPrevia('');
    }

    // ---------- Imagen: vista previa y arrastrar y soltar ----------

    function mostrarVistaPrevia(ruta) {
        if (ruta) {
            imgPrevia.src = ruta;
            imgPrevia.hidden = false;
            iconoPrevia.hidden = true;
        } else {
            imgPrevia.removeAttribute('src');
            imgPrevia.hidden = true;
            iconoPrevia.hidden = false;
        }
    }

    function previsualizarArchivo(archivo) {
        if (archivo && archivo.type.indexOf('image/') === 0) {
            mostrarVistaPrevia(URL.createObjectURL(archivo));
        }
    }

    document.getElementById('btnSubir').addEventListener('click', function () {
        campoImagen.click();
    });

    dropzone.addEventListener('click', function (e) {
        if (e.target === dropzone) {
            campoImagen.click();
        }
    });

    campoImagen.addEventListener('change', function () {
        previsualizarArchivo(campoImagen.files[0]);
    });

    dropzone.addEventListener('dragover', function (e) {
        e.preventDefault();
        dropzone.classList.add('arrastrando');
    });

    dropzone.addEventListener('dragleave', function () {
        dropzone.classList.remove('arrastrando');
    });

    dropzone.addEventListener('drop', function (e) {
        e.preventDefault();
        dropzone.classList.remove('arrastrando');
        var archivo = e.dataTransfer.files[0];
        if (archivo) {
            campoImagen.files = e.dataTransfer.files;
            previsualizarArchivo(archivo);
        }
    });

    // ---------- Eventos de los botones ----------

    // Boton "editar" de cada fila (un solo listener en la tabla)
    tabla.addEventListener('click', function (e) {
        var boton = e.target.closest('[data-editar]');
        if (boton) {
            abrirPanel(boton.closest('tr'), boton);
        }
    });

    document.getElementById('btnNueva').addEventListener('click', function (e) {
        abrirPanel(null, e.currentTarget);
    });

    document.getElementById('btnCerrar').addEventListener('click', cerrarPanel);
    document.getElementById('btnCancelar').addEventListener('click', cerrarPanel);
    velo.addEventListener('click', cerrarPanel);

    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape' && drawer.classList.contains('abierto')) {
            cerrarPanel();
        }
    });

    // ---------- Filtros (chips) ----------

    var chips = document.querySelectorAll('.chip');
    var filas = tabla.querySelectorAll('tbody tr');
    var sinResultados = document.getElementById('sinResultados');

    chips.forEach(function (chip) {
        chip.addEventListener('click', function () {
            chips.forEach(function (c) { c.classList.remove('activo'); });
            chip.classList.add('activo');
            filtrar(chip.dataset.filtro);
        });
    });

    function filtrar(filtro) {
        var visibles = 0;

        filas.forEach(function (fila) {
            var mostrar = false;

            if (filtro === 'todas') {
                mostrar = true;
            } else if (filtro === 'agotadas') {
                mostrar = (fila.dataset.stock === '0');
            } else {
                // el filtro es el id de una categoria
                mostrar = (fila.dataset.categoria === filtro);
            }

            if (mostrar) {
                fila.classList.remove('oculta');
                visibles++;
            } else {
                fila.classList.add('oculta');
            }
        });

        sinResultados.hidden = (visibles > 0);
    }

    // ---------- Casilla "seleccionar todas" ----------

    var marcarTodas = document.getElementById('marcarTodas');
    marcarTodas.addEventListener('change', function () {
        tabla.querySelectorAll('.marca').forEach(function (casilla) {
            if (!casilla.closest('tr').classList.contains('oculta')) {
                casilla.checked = marcarTodas.checked;
            }
        });
    });
// ---------- Menú lateral: cambiar de sección sin recargar ----------

    var enlacesSeccion = document.querySelectorAll('[data-seccion]');
    var secciones = document.querySelectorAll('.seccion');

    function mostrarSeccion(nombre) {
        var destino = document.getElementById('seccion-' + nombre);
        if (!destino) {
            return;
        }

        secciones.forEach(function (s) { s.hidden = true; });
        destino.hidden = false;

        enlacesSeccion.forEach(function (a) {
            if (a.dataset.seccion === nombre) {
                a.classList.add('activo');
                a.setAttribute('aria-current', 'page');
            } else {
                a.classList.remove('activo');
                a.removeAttribute('aria-current');
            }
        });
    }

    enlacesSeccion.forEach(function (a) {
        a.addEventListener('click', function (e) {
            e.preventDefault();
            mostrarSeccion(a.dataset.seccion);
            history.replaceState(null, '', '#' + a.dataset.seccion);
        });
    });

// si la URL trae #usuarios, se abre esa sección al cargar
    mostrarSeccion(location.hash.replace('#', ''));


    // ---------- Aviso temporal ----------

    function mostrarAviso(texto) {
        aviso.textContent = texto;
        aviso.hidden = false;
        clearTimeout(temporizadorAviso);
        temporizadorAviso = setTimeout(function () {
            aviso.hidden = true;
        }, 2500);
    }
})();