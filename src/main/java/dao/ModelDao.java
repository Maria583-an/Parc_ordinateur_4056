package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

import model.Model;

public class ModelDao {

    public Vector<Model> findAll() throws Exception {
        Vector<Model> resultat = new Vector<>();
        String sql = "SELECT id_modele, libelle FROM modele";

        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Model modele = new Model();
                modele.setId_model(rs.getInt("id_modele"));
                modele.setLibelle(rs.getString("libelle"));
                resultat.add(modele);
            }
        }
        return resultat;
    }

    public String getMarqueLibelle_fromId(Integer id) throws Exception {
        return findLibelle("SELECT libelle_marque FROM v_modele WHERE id_modele = ?", id);
    }

    public String getModelLibelle_fromId(Integer id) throws Exception {
        return findLibelle("SELECT libelle FROM v_modele WHERE id_modele = ?", id);
    }

    private String findLibelle(String sql, Integer id) throws Exception {
        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getString(1) : "";
            }
        }
    }
}
