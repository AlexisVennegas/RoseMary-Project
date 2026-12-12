package controller;

import java.io.IOException;
import java.util.List;

import dao.FlorDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import model.Flor;

// url con la que se entra al catalogo desde el navegador
@WebServlet("/catalogo")
public class CatalogoServlet extends HttpServlet {

    private final FlorDAO florDAO = new FlorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // recojo posibles filtros de la url si vienen vacios o nulos listamos todo
        String buscar = request.getParameter("buscar");
        String catParam = request.getParameter("categoria");

        List<Flor> flores;

        // si escriben algo en el buscador filtramos por nombre
        if (buscar != null && !buscar.trim().isEmpty()) {
            flores = florDAO.buscarPorNombre(buscar.trim());
        // si eligen categoria convertimos a Long y filtramos por ella
        } else if (catParam != null && !catParam.trim().isEmpty()) {
            try {
                Long idCategoria = Long.parseLong(catParam.trim());
                flores = florDAO.buscarPorCategoria(idCategoria);
            } catch (NumberFormatException e) {
                // si pasan algo que no es numero no petamos y mostramos todas
                flores = florDAO.listarTodas();
            }
        } else {
            flores = florDAO.listarTodas();
        }

        // guardo la lista en request para que el jsp pueda pintarla
        request.setAttribute("flores", flores);

        // reenvio al jsp del catalogo ajusta la ruta si lo poneis en otra carpeta
        request.getRequestDispatcher("/catalogo.jsp").forward(request, response);
    }
}