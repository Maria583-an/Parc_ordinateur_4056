package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Utilisateur;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String login = req.getParameter("login");
        String pwd = req.getParameter("pwd");
        String error;

        if (login == null || login.isBlank() || pwd == null || pwd.isBlank()) {
            error = "Veuillez saisir un login et un mot de passe.";
        } else {
            try {
                Utilisateur found = new Utilisateur().findByLoginAndPassword(login, pwd);
                if (found != null) {
                    HttpSession session = req.getSession(true);
                    session.setAttribute("userLogin", found.getLogin());
                    session.setAttribute("userRole", found.getRole());
                    resp.sendRedirect("ordi");
                    return;
                }
                error = "Login ou mot de passe incorrect.";
            } catch (Exception e) {
                e.printStackTrace();
                error = "Une erreur est survenue lors de la connexion.";
            }
        }

        req.setAttribute("errorMessage", error);
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}
