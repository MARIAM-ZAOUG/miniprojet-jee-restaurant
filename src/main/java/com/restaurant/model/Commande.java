package com.restaurant.model;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class Commande {
    private int id;
    private LocalDateTime dateCommande;
    private String statut;
    private double total;
    private int tableId;
    private int numeroTable;
    private int utilisateurId;
    private String nomServeur;
    private List<LigneCommande> lignes = new ArrayList<>();

    public Commande() {
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public LocalDateTime getDateCommande() { return dateCommande; }
    public void setDateCommande(LocalDateTime dateCommande) { this.dateCommande = dateCommande; }

    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }

    public double getTotal() { return total; }
    public void setTotal(double total) { this.total = total; }

    public int getTableId() { return tableId; }
    public void setTableId(int tableId) { this.tableId = tableId; }

    public int getNumeroTable() { return numeroTable; }
    public void setNumeroTable(int numeroTable) { this.numeroTable = numeroTable; }

    public int getUtilisateurId() { return utilisateurId; }
    public void setUtilisateurId(int utilisateurId) { this.utilisateurId = utilisateurId; }

    public String getNomServeur() { return nomServeur; }
    public void setNomServeur(String nomServeur) { this.nomServeur = nomServeur; }

    public List<LigneCommande> getLignes() { return lignes; }
    public void setLignes(List<LigneCommande> lignes) { this.lignes = lignes; }
}