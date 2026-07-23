package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.Utilisateur;

public class UtilisateurDao {

    public Utilisateur findByLoginAndPassword(String login, String pwd) throws Exception {
        String sql = "SELECT id, login, pwd, role FROM utilisateur WHERE login = ? AND pwd = ?";

        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, login);
            ps.setString(2, pwd);

            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    return null;
                }
                Utilisateur utilisateur = new Utilisateur();
                utilisateur.setId(rs.getInt("id"));
                utilisateur.setLogin(rs.getString("login"));
                utilisateur.setPwd(rs.getString("pwd"));
                utilisateur.setRole(rs.getString("role"));
                return utilisateur;
            }
        }
    }
}
