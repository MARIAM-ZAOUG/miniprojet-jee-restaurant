package com.restaurant.service.impl;

import com.restaurant.dao.UtilisateurDAO;
import com.restaurant.model.Utilisateur;
import com.restaurant.service.MetierException;
import com.restaurant.service.UtilisateurService;

import java.util.List;

public class UtilisateurServiceImpl implements UtilisateurService {

    private final UtilisateurDAO utilisateurDAO;

    public UtilisateurServiceImpl(UtilisateurDAO utilisateurDAO) {
        this.utilisateurDAO = utilisateurDAO;
    }

    @Override
    public List<Utilisateur> listerTout() throws MetierException {
        try {
            return utilisateurDAO.findAll();
        } catch (Exception e) {
            throw new MetierException("Erreur lors du chargement des utilisateurs : " + e.getMessage());
        }
    }

    @Override
    public Utilisateur trouverParId(int id) throws MetierException {
        try {
            return utilisateurDAO.findById(id);
        } catch (Exception e) {
            throw new MetierException("Erreur lors de la recherche de l'utilisateur : " + e.getMessage());
        }
    }

    @Override
    public void enregistrer(Utilisateur u) throws MetierException {
        if (u.getNomComplet() == null || u.getNomComplet().isBlank()) {
            throw new MetierException("Le nom complet est obligatoire.");
        }
        if (u.getLogin() == null || u.getLogin().isBlank()) {
            throw new MetierException("Le login est obligatoire.");
        }
        if (u.getMotDePasse() == null || u.getMotDePasse().isBlank()) {
            throw new MetierException("Le mot de passe est obligatoire.");
        }
        if (u.getRole() == null || (!"ADMIN".equals(u.getRole()) && !"SERVEUR".equals(u.getRole()))) {
            throw new MetierException("Le rôle doit être ADMIN ou SERVEUR.");
        }

        u.setNomComplet(u.getNomComplet().trim());
        u.setLogin(u.getLogin().trim());

        try {
            if (utilisateurDAO.existsByLogin(u.getLogin(), u.getId())) {
                throw new MetierException("Ce login est déjà utilisé par un autre utilisateur.");
            }
            if (u.getId() == 0) {
                utilisateurDAO.save(u);
            } else {
                utilisateurDAO.update(u);
            }
        } catch (MetierException e) {
            throw e;
        } catch (Exception e) {
            throw new MetierException("Erreur lors de l'enregistrement : " + e.getMessage());
        }
    }

    @Override
    public void supprimer(int id, int idUtilisateurConnecte) throws MetierException {
        if (id == idUtilisateurConnecte) {
            throw new MetierException("Vous ne pouvez pas supprimer votre propre compte.");
        }
        try {
            utilisateurDAO.delete(id);
        } catch (Exception e) {
            throw new MetierException("Erreur lors de la suppression : " + e.getMessage());
        }
    }

	@Override
	public Utilisateur authentifier(String arg0, String arg1) throws MetierException {
		// TODO Auto-generated method stub
		return null;
	}
}