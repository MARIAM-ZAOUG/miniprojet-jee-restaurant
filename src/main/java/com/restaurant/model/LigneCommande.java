package com.restaurant.model;

public class LigneCommande {
    private int id;
    private int commandeId;
    private int platId;
    private String nomPlat;
    private int quantite;
    private double prixUnitaire;

    public LigneCommande() {
    }

    public LigneCommande(int id, int commandeId, int platId, String nomPlat, int quantite, double prixUnitaire) {
        this.id = id;
        this.commandeId = commandeId;
        this.platId = platId;
        this.nomPlat = nomPlat;
        this.quantite = quantite;
        this.prixUnitaire = prixUnitaire;
    }

    public double getSousTotal() {
        return this.quantite * this.prixUnitaire;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getCommandeId() { return commandeId; }
    public void setCommandeId(int commandeId) { this.commandeId = commandeId; }

    public int getPlatId() { return platId; }
    public void setPlatId(int platId) { this.platId = platId; }

    public String getNomPlat() { return nomPlat; }
    public void setNomPlat(String nomPlat) { this.nomPlat = nomPlat; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public double getPrixUnitaire() { return prixUnitaire; }
    public void setPrixUnitaire(double prixUnitaire) { this.prixUnitaire = prixUnitaire; }
}