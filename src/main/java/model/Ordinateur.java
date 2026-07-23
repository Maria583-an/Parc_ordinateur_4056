package model;

import dao.OrdinateurDao;

public class Ordinateur extends OrdinateurDao {
    private Integer id_ordinateur;
    private Integer id_modele;
    private Integer ram;
    private String processeur;
    private Integer disque_dur;

    public Integer getId_ordinateur() { return id_ordinateur; }
    public void setId_ordinateur(Integer id_ordinateur) { this.id_ordinateur = id_ordinateur; }

    public Integer getId_modele() { return id_modele; }
    public void setId_modele(Integer id_modele) { this.id_modele = id_modele; }

    public Integer getRam() { return ram; }
    public void setRam(Integer ram) { this.ram = ram; }

    public String getProcesseur() { return processeur; }
    public void setProcesseur(String processeur) { this.processeur = processeur; }

    public Integer getDisque_dur() { return disque_dur; }
    public void setDisque_dur(Integer disque_dur) { this.disque_dur = disque_dur; }

    public void save() throws Exception { saveOrdinateur(this); }
    public void update(int id) throws Exception { updateOrdinateur(this, id); }
    public void remove(int id) throws Exception { removeOrdinateur(id); }
}
