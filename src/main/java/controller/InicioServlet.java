package controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import dao.CarritoDAO;
import dao.FlorDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.CarritoFlor;
import model.Flor;
import model.Usuario;

/**
 * PREPARA los datos de la pagina de inicio y la muestra.
 * Una JSP no debe hablar con la BD: primero pasa por un servlet que pide los
 * datos al DAO, los deja en el request y reenvia (forward) a la JSP.
 */
@WebServlet("/inicio")
public class InicioServlet extends HttpServlet {

    private final FlorDAO florDAO = new FlorDAO();
    private final CarritoDAO carritoDAO = new CarritoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1) las flores (las ve cualquiera)
        List<Flor> flores = florDAO.listarTodas();
        request.setAttribute("flores", flores);

        // 2) el carrito, solo si hay un usuario con sesion
        List<CarritoFlor> lineas = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;

        HttpSession session = request.getSession(false);
        if (session != null) {
            Usuario usuario = (Usuario) session.getAttribute("usuario");
            if (usuario != null) {
                lineas = carritoDAO.listarLineas(usuario.getId());

                for (CarritoFlor linea : lineas) {
                    BigDecimal subtotal = linea.getFlor().getPrecio()
                            .multiply(BigDecimal.valueOf(linea.getCantidad()));
                    total = total.add(subtotal);
                }
            }
        }

        request.setAttribute("lineas", lineas);
        request.setAttribute("total", total);

        // 3) a la JSP
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
