package servlet;

import java.io.IOException;
import java.util.Vector;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Ordinateur;

public class OrdinateurServlet extends HttpServlet {

    private boolean isLoggedIn(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return session != null && session.getAttribute("userLogin") != null;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (!isLoggedIn(req)) {
            resp.sendRedirect("login");
            return;
        }

        String idParam = req.getParameter("id");

        Ordinateur ordinateur = new Ordinateur();
        ordinateur.setId_modele(Integer.parseInt(req.getParameter("model")));
        ordinateur.setRam(Integer.parseInt(req.getParameter("ram")));
        ordinateur.setProcesseur(req.getParameter("processeur"));
        ordinateur.setDisque_dur(Integer.parseInt(req.getParameter("disque_dur")));

        try {
            if (idParam != null && !idParam.isEmpty()) {
                ordinateur.update(Integer.parseInt(idParam));
            } else {
                ordinateur.save();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect("ordi");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        boolean hasId = idParam != null && !idParam.isEmpty();

        if (hasId && "true".equalsIgnoreCase(req.getParameter("delete"))) {
            if (!isLoggedIn(req)) {
                resp.sendRedirect("login");
                return;
            }
            deleteOrdinateur(idParam);
            resp.sendRedirect("ordi");
            return;
        }

        if (hasId) {
            if (!isLoggedIn(req)) {
                resp.sendRedirect("login");
                return;
            }
            if (showForm(req, resp, idParam)) {
                return;
            }
        }

        showList(req, resp);
    }

    private void deleteOrdinateur(String idParam) {
        try {
            new Ordinateur().remove(Integer.parseInt(idParam));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private boolean showForm(HttpServletRequest req, HttpServletResponse resp, String idParam)
            throws ServletException, IOException {
        try {
            Vector<Ordinateur> result = new Ordinateur().findSingle(Integer.parseInt(idParam));
            if (!result.isEmpty()) {
                req.setAttribute("ordinateur", result.get(0));
            }
            req.setAttribute("mode", "edit");
            req.getRequestDispatcher("/form.jsp").forward(req, resp);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private void showList(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Vector<Ordinateur> ordinateurs = new Vector<>();
        try {
            ordinateurs = new Ordinateur().findAll();
        } catch (Exception e) {
            e.printStackTrace();
        }
        req.setAttribute("ordinateurs", ordinateurs);
        req.setAttribute("mode", "add");
        req.getRequestDispatcher("liste.jsp").forward(req, resp);
    }
}
