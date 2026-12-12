package controller;

import dao.UsuarioDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Usuario;
import util.AuthServices;
import util.ValidacionException;

import java.io.IOException;

@WebServlet("/registro")
public class RegistroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String password2 = request.getParameter("password2");
       // Usuario usuarioExistente = usuarioDAO.buscarPorEmail(email);
        AuthServices auth = new AuthServices();


        try {
            auth.registrar(nombre, email, password, password2);
            response.sendRedirect("login.jsp");

        } catch (ValidacionException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("registro.jsp").forward(request, response);
        }
    }
}