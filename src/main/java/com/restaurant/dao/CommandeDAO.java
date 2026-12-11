package com.restaurant.dao;

import java.util.List;
import com.restaurant.model.Commande;
import com.restaurant.model.LigneCommande;

public interface CommandeDAO {
    List<Commande> findAll() throws Exception;
    List<Commande> search(String statut, Integer numeroTable) throws Exception;
    Commande findById(int id) throws Exception;
    int creerCommandeAvecLignes(Commande commande) throws Exception;
    void ajouterOuMettreAJourLigne(int commandeId, LigneCommande ligne) throws Exception;
    void supprimerLigne(int commandeId, int ligneId) throws Exception;
    void changerStatutEtLibererTable(int commandeId, String nouveauStatut, int tableId) throws Exception;
    int countByStatut(String statut) throws Exception;
    double calculerChiffreAffaires() throws Exception;
    List<Commande> findRecent(int limite) throws Exception;
}