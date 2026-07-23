package model;

import dao.UtilisateurDao;

public class Utilisateur extends UtilisateurDao {
    private Integer id;
    private String login;
    private String pwd;
    private String role;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getLogin() { return login; }
    public void setLogin(String login) { this.login = login; }

    public String getPwd() { return pwd; }
    public void setPwd(String pwd) { this.pwd = pwd; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}
