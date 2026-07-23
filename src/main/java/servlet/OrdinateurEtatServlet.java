package servlet;

import dao.EtatDao;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Map;

@WebServlet("/ordinateuretat")
public class OrdinateurEtatServlet extends HttpServlet {

    private Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection("jdbc:postgresql://localhost:5432/ordinateurexam", "postgres", "admin123");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String dateRecherche = request.getParameter("date_recherche");

        if (dateRecherche != null && !dateRecherche.isEmpty()) {
            try (Connection conn = getConnection()) {
                EtatDao etatDao = new EtatDao(conn);

                Map<String, Integer> statsEtat = etatDao.getStatsEtatParDate(dateRecherche);
                Map<String, Integer> statsPannes = etatDao.getStatsPannesParDate(dateRecherche);

                request.setAttribute("statsEtat", statsEtat);
                request.setAttribute("statsPannes", statsPannes);
                request.setAttribute("dateChoisie", dateRecherche);

            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("erreur", "Erreur : " + e.getMessage());
            }
        }

        request.getRequestDispatcher("/information.jsp").forward(request, response);
    }
}