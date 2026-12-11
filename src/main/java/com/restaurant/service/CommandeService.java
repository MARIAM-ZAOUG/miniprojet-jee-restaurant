package com.restaurant.service;

import java.util.List;
import java.util.Map;
import com.restaurant.model.Commande;

public interface CommandeService {
    List<Commande> listerTout() throws MetierException;
    List<Commande> rechercher(String statut, Integer numeroTable) throws MetierException;
    Commande trouverParId(int id) throws MetierException;
    int creerNouvelleCommande(int tableId, int utilisateurId, int platId, int quantite) throws MetierException;
    void ajouterPlatACommande(int commandeId, int platId, int quantite) throws MetierException;
    void retirerLigneDeCommande(int commandeId, int ligneId) throws MetierException;
    void payerCommande(int commandeId) throws MetierException;
    void annulerCommande(int commandeId) throws MetierException;
    Map<String, Object> getIndicateursDashboard() throws MetierException;
}