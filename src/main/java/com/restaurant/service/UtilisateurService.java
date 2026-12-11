package com.restaurant.service;

import java.util.List;
import com.restaurant.model.Utilisateur;

public interface UtilisateurService {
    Utilisateur authentifier(String login, String motDePasse) throws MetierException;
    List<Utilisateur> listerTout() throws MetierException;
    Utilisateur trouverParId(int id) throws MetierException;
    void enregistrer(Utilisateur utilisateur) throws MetierException;
    void supprimer(int id, int idUtilisateurConnecte) throws MetierException;
}