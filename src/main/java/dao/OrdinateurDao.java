package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;
import model.Ordinateur;

public class OrdinateurDao {

    public void saveOrdinateur(Ordinateur ordinateur) throws Exception {
        String sql = "INSERT INTO ordinateur(id_modele, ram, processeur, disque_dur) VALUES(?,?,?,?)";
        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            fillStatement(ps, ordinateur);
            ps.executeUpdate();
        }
    }

    public void updateOrdinateur(Ordinateur ordinateur, int id) throws Exception {
        String sql = "UPDATE ordinateur SET id_modele=?, ram=?, processeur=?, disque_dur=? WHERE id_ordinateur=?";
        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            fillStatement(ps, ordinateur);
            ps.setInt(5, id);
            ps.executeUpdate();
        }
    }

    public void removeOrdinateur(int id) throws Exception {
        String sql = "DELETE FROM ordinateur WHERE id_ordinateur = ?";
        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    public Vector<Ordinateur> findAll() throws Exception {
        String sql = "SELECT * FROM ordinateur";
        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return mapAll(rs);
        }
    }

    public Vector<Ordinateur> findSingle(int id) throws Exception {
        String sql = "SELECT * FROM ordinateur WHERE id_ordinateur = ?";
        try (Connection connection = Connexion.getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return mapAll(rs);
            }
        }
    }

    private void fillStatement(PreparedStatement ps, Ordinateur o) throws Exception {
        ps.setInt(1, o.getId_modele());
        ps.setInt(2, o.getRam());
        ps.setString(3, o.getProcesseur());
        ps.setInt(4, o.getDisque_dur());
    }

    private Vector<Ordinateur> mapAll(ResultSet rs) throws Exception {
        Vector<Ordinateur> resultat = new Vector<>();
        while (rs.next()) {
            Ordinateur o = new Ordinateur();
            o.setId_ordinateur(rs.getInt("id_ordinateur"));
            o.setId_modele(rs.getInt("id_modele"));
            o.setRam(rs.getInt("ram"));
            o.setProcesseur(rs.getString("processeur"));
            o.setDisque_dur(rs.getInt("disque_dur"));
            resultat.add(o);
        }
        return resultat;
    }


}
