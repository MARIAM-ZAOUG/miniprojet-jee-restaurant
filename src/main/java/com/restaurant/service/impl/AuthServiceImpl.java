package com.restaurant.service.impl;

import java.util.logging.Level;
import java.util.logging.Logger;

import com.restaurant.dao.UtilisateurDAO;
import com.restaurant.model.Utilisateur;
import com.restaurant.service.AuthService;
import com.restaurant.service.MetierException;

public class AuthServiceImpl implements AuthService {

    private static final Logger LOGGER = Logger.getLogger(AuthServiceImpl.class.getName());
    private final UtilisateurDAO utilisateurDAO;

    public AuthServiceImpl(UtilisateurDAO utilisateurDAO) {
        this.utilisateurDAO = utilisateurDAO;
    }

    @Override
    public Utilisateur connecter(String login, String motDePasse) throws MetierException {
        if (login == null || login.trim().isEmpty() || motDePasse == null || motDePasse.trim().isEmpty()) {
            throw new MetierException("Veuillez saisir votre identifiant et votre mot de passe.");
        }

        try {
            Utilisateur utilisateur = utilisateurDAO.findByLoginAndPassword(login.trim(), motDePasse);
            if (utilisateur == null) {
                throw new MetierException("Identifiant ou mot de passe incorrect.");
            }
            return utilisateur;
        } catch (MetierException e) {
            throw e;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur technique lors de l'authentification", e);
            throw new MetierException("Une erreur technique est survenue lors de la connexion.");
        }
    }
}