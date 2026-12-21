package controller;

import dao.CategoriaDAO;
import dao.FlorDAO;
import dao.UsuarioDAO;
import model.Categoria;
import model.Flor;
import model.Usuario;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.List;
import javax.servlet.http.HttpSession;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/**
 * Panel de administrador de flores.
 *  GET  /admin         -> muestra la tabla de flores
 *  POST /admin/flores  -> crea, actualiza o elimina una flor segun lo que llegue:
 *                         - accion = "eliminar"  -> elimina
 *                         - id vacio             -> crea
 *                         - id con valor         -> actualiza
 * Se comprueba que ha comprobado antes que hay sesion y que el rol es ADMIN.
 */
@WebServlet("/admin/*")
@MultipartConfig
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        //Para evitar que un cliente acceda al panel del administrador
        // Compruebo que el usuario ha iniciado sesión
        HttpSession session = request.getSession(false);

        Usuario usuario = null;

        if (session != null) {
            usuario = (Usuario) session.getAttribute("usuario");
        }

        // Si no ha iniciado sesión, lo mando al login
        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // Si no es administrador, lo mando al inicio
        if (!"ADMIN".equals(usuario.getRol())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }


        FlorDAO florDao = new FlorDAO();
        CategoriaDAO categoriaDAO = new CategoriaDAO();

        List<Flor> flores = florDao.listarTodas();
        List<Categoria> categorias = categoriaDAO.listarTodas();
        List<Usuario> usuarios = new UsuarioDAO().obtenerTodos();
        System.out.println(usuarios);

        request.setAttribute("flores", flores);
        request.setAttribute("categorias", categorias);
        request.setAttribute("usuarios", usuarios);
        System.out.println(usuarios);

        request.getRequestDispatcher("/panelAdmin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        //Para evitar que un cliente acceda al panel de administrador
        // Para evitar que un cliente pueda modificar las flores
        HttpSession session = request.getSession(false);

        Usuario usuario = null;

        if (session != null) {
            usuario = (Usuario) session.getAttribute("usuario");
        }

        // Si no ha iniciado sesión, lo mando al login
        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // Si no es administrador, lo mando al inicio
        if (!"ADMIN".equals(usuario.getRol())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");   // para que lleguen bien las tildes

        String accion = request.getParameter("accion");
        String idTxt = request.getParameter("id");
        FlorDAO florDao = new FlorDAO();
        String error = null;

        // ---------- ELIMINAR ----------
        // Se comprueba lo PRIMERO, antes de validar nombre, precio, etc.
        if ("eliminar".equals(accion)) {
            try {
                Long id = Long.parseLong(idTxt);
                boolean borrada = florDao.eliminar(id);
                if (borrada) {
                    response.sendRedirect(request.getContextPath() + "/admin");
                    return;
                }
                error = "No se pudo eliminar la flor (puede estar en algún carrito)";
            } catch (NumberFormatException e) {
                error = "Identificador de flor no válido";
            }
            request.setAttribute("error", error);
            doGet(request, response);
            return;
        }

        // ---------- CREAR o ACTUALIZAR: leer y validar ----------
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        String precioTxt = request.getParameter("precio");
        String stockTxt = request.getParameter("stock");
        String idCategoriaTxt = request.getParameter("idCategoria");

        BigDecimal precio = null;
        int stock = 0;
        Categoria categoria = null;

        if (nombre == null || nombre.trim().isEmpty()) {
            error = "El nombre es obligatorio";
        } else {
            try {
                precio = new BigDecimal(precioTxt.trim().replace(",", "."));
                stock = Integer.parseInt(stockTxt.trim());
                Long idCategoria = Long.parseLong(idCategoriaTxt);
                categoria = new CategoriaDAO().buscarPorId(idCategoria);
            } catch (Exception e) {
                error = "Precio, stock o categoría no son válidos";
            }
        }

        if (error == null) {
            if (precio.compareTo(BigDecimal.ZERO) < 0) {
                error = "El precio no puede ser negativo";
            } else if (stock < 0) {
                error = "El stock no puede ser negativo";
            } else if (categoria == null) {
                error = "La categoría no existe";
            }
        }

        if (error != null) {
            request.setAttribute("error", error);
            doGet(request, response);
            return;
        }

        // ---------- GUARDAR ----------
        boolean ok = false;

        if (idTxt == null || idTxt.trim().isEmpty()) {
            // id vacio -> flor NUEVA (INSERT)
            Flor flor = new Flor(nombre.trim(), descripcion, precio, stock, null, categoria);
            ok = florDao.guardar(flor);
        } else {
            // id con valor -> EDITAR una flor existente (UPDATE)
            Flor flor = null;
            try {
                flor = florDao.buscarPorId(Long.parseLong(idTxt.trim()));
            } catch (NumberFormatException e) {
                error = "Identificador de flor no válido";
            }

            if (flor == null) {
                if (error == null) {
                    error = "La flor que intentas editar ya no existe";
                }
            } else {
                flor.setNombre(nombre.trim());
                flor.setDescripcion(descripcion);
                flor.setPrecio(precio);
                flor.setStock(stock);
                flor.setCategoria(categoria);
                // la imagen no se toca: conserva la que ya tenia
                ok = florDao.actualizar(flor);
            }
        }

        if (ok) {
            response.sendRedirect(request.getContextPath() + "/admin");
        } else {
            if (error == null) {
                error = "No se pudo guardar la flor";
            }
            request.setAttribute("error", error);
            doGet(request, response);
        }
    }
    // Guarda la imagen subida en img/flores y devuelve su ruta (o null si no se subió ninguna)

}