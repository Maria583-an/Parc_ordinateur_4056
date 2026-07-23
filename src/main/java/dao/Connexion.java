package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class Connexion {

    private static final String URL = "jdbc:postgresql://localhost:5432/ordinateurexam";
    private static final String USER = "postgres";
    private static final String PASSWORD = "admin123";

    public static Connection getConnection() throws Exception {
        Class.forName("org.postgresql.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
