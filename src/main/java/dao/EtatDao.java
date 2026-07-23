package dao;

import java.sql.*;
import java.util.HashMap;
import java.util.Map;

public class EtatDao {
    private Connection connection;

    public EtatDao(Connection connection) {
        this.connection = connection;
    }

    public Map<String, Integer> getStatsEtatParDate(String dateMax) throws SQLException {
        Map<String, Integer> stats = new HashMap<>();
        stats.put("fonctionnel", 0);
        stats.put("disfonctionnel", 0);

        String sql = "SELECT e.libelle, COUNT(*) AS total " +
                     "FROM ordinateur_etat oe " +
                     "JOIN etat e ON oe.id_etat = e.id_etat " +
                     "INNER JOIN ( " +
                     "    SELECT id_ordinateur, MAX(date_etat) AS max_date " +
                     "    FROM ordinateur_etat " +
                     "    WHERE date_etat <= ?::date " +
                     "    GROUP BY id_ordinateur " +
                     ") dernier_etat ON oe.id_ordinateur = dernier_etat.id_ordinateur " +
                     "              AND oe.date_etat = dernier_etat.max_date " +
                     "GROUP BY e.libelle";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, dateMax);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    stats.put(rs.getString("libelle"), rs.getInt("total"));
                }
            }
        }
        return stats;
    }

    public Map<String, Integer> getStatsPannesParDate(String dateMax) throws SQLException {
        Map<String, Integer> statsPannes = new HashMap<>();

        String sql = "SELECT p.libelle AS nom_panne, COUNT(*) AS total " +
                     "FROM ordinateur_etat oe " +
                     "JOIN etat e ON oe.id_etat = e.id_etat " +
                     "JOIN panne p ON oe.id_panne = p.id_panne " +
                     "INNER JOIN ( " +
                     "    SELECT id_ordinateur, MAX(date_etat) AS max_date " +
                     "    FROM ordinateur_etat " +
                     "    WHERE date_etat <= ?::date " +
                     "    GROUP BY id_ordinateur " +
                     ") dernier_etat ON oe.id_ordinateur = dernier_etat.id_ordinateur " +
                     "              AND oe.date_etat = dernier_etat.max_date " +
                     "WHERE e.libelle = 'disfonctionnel' " +
                     "GROUP BY p.libelle";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, dateMax);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    statsPannes.put(rs.getString("nom_panne"), rs.getInt("total"));
                }
            }
        }
        return statsPannes;
    }
}