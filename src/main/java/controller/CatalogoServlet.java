package controller;

import java.io.IOException;
import java.util.List;

import dao.FlorDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.Flor;

@WebServlet("/catalogo")
public class CatalogoServlet extends HttpServlet {

    private final FlorDAO florDAO = new FlorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Recupero los filtros seleccionados
        String buscar = request.getParameter("buscar");
        String precio = request.getParameter("precio");
        String evento = request.getParameter("evento");

        Long idEvento = null;

        // Convierto el evento en un identificador
        if (evento != null && !evento.isEmpty()) {
            try {
                idEvento = Long.parseLong(evento);
            } catch (NumberFormatException e) {
                idEvento = null;
            }
        }

        // Obtengo las flores que cumplen los filtros
        List<Flor> flores = florDAO.filtrarFlores(buscar, precio, idEvento);

        // Envio las flores al JSP
        request.setAttribute("flores", flores);

        // Envio los filtros para mantenerlos seleccionados
        request.setAttribute("precioSeleccionado", precio);
        request.setAttribute("eventoSeleccionado", evento);

        request.getRequestDispatcher("/catalogo.jsp")
                .forward(request, response);
    }
}