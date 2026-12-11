package com.restaurant.service.impl;

import java.util.List;
import com.restaurant.dao.PlatDAO;
import com.restaurant.model.Plat;
import com.restaurant.service.MetierException;
import com.restaurant.service.PlatService;

public class PlatServiceImpl implements PlatService {
    private final PlatDAO platDAO;

    public PlatServiceImpl(PlatDAO platDAO) {
        this.platDAO = platDAO;
    }

    @Override
    public List<Plat> listerTout() throws MetierException {
        try { return platDAO.findAll(); }
        catch (Exception e) { throw new MetierException("Erreur lors du chargement des plats."); }
    }

    @Override
    public List<Plat> rechercher(String motCle, String categorie) throws MetierException {
        try { return platDAO.search(motCle, categorie); }
        catch (Exception e) { throw new MetierException("Erreur lors de la recherche des plats."); }
    }

    @Override
    public Plat trouverParId(int id) throws MetierException {
        try { return platDAO.findById(id); }
        catch (Exception e) { throw new MetierException("Plat introuvable."); }
    }

    @Override
    public void enregistrer(Plat plat) throws MetierException {
        try {
            if (plat.getNom() == null || plat.getNom().trim().isEmpty())
                throw new MetierException("Le nom du plat est obligatoire.");
            if (plat.getPrix() <= 0)
                throw new MetierException("Le prix doit être strictement positif.");
            if (platDAO.existsByNom(plat.getNom().trim(), plat.getId()))
                throw new MetierException("Un plat avec ce nom existe déjà.");
            if (plat.getId() == 0) platDAO.save(plat);
            else platDAO.update(plat);
        } catch (MetierException e) { throw e; }
        catch (Exception e) { throw new MetierException("Erreur lors de l'enregistrement du plat."); }
    }

    @Override
    public void supprimer(int id) throws MetierException {
        try { platDAO.delete(id); }
        catch (Exception e) { throw new MetierException("Impossible de supprimer ce plat (déjà utilisé dans des commandes)."); }
    }
}