package com.restaurant.service.impl;

import java.util.List;
import com.restaurant.dao.TableRestoDAO;
import com.restaurant.model.TableResto;
import com.restaurant.service.MetierException;
import com.restaurant.service.TableRestoService;

public class TableRestoServiceImpl implements TableRestoService {
    private final TableRestoDAO tableRestoDAO;

    public TableRestoServiceImpl(TableRestoDAO tableRestoDAO) {
        this.tableRestoDAO = tableRestoDAO;
    }

    @Override
    public List<TableResto> listerTout() throws MetierException {
        try { return tableRestoDAO.findAll(); }
        catch (Exception e) { throw new MetierException("Erreur lors du chargement des tables."); }
    }

    @Override
    public List<TableResto> rechercher(Integer numero, String statut) throws MetierException {
        try { return tableRestoDAO.search(numero, statut); }
        catch (Exception e) { throw new MetierException("Erreur lors de la recherche des tables."); }
    }

    @Override
    public TableResto trouverParId(int id) throws MetierException {
        try { return tableRestoDAO.findById(id); }
        catch (Exception e) { throw new MetierException("Table introuvable."); }
    }

    @Override
    public void enregistrer(TableResto table) throws MetierException {
        try {
            if (table.getNumero() <= 0 || table.getCapacite() <= 0)
                throw new MetierException("Le numéro et la capacité doivent être positifs.");
            if (tableRestoDAO.existsByNumero(table.getNumero(), table.getId()))
                throw new MetierException("Ce numéro de table existe déjà.");
            if (table.getId() == 0) tableRestoDAO.save(table);
            else tableRestoDAO.update(table);
        } catch (MetierException e) { throw e; }
        catch (Exception e) { throw new MetierException("Erreur lors de l'enregistrement de la table."); }
    }

    @Override
    public void supprimer(int id) throws MetierException {
        try {
            TableResto t = tableRestoDAO.findById(id);
            if (t != null && "OCCUPEE".equals(t.getStatut()))
                throw new MetierException("Impossible de supprimer une table occupée.");
            tableRestoDAO.delete(id);
        } catch (MetierException e) { throw e; }
        catch (Exception e) { throw new MetierException("Erreur lors de la suppression de la table."); }
    }
}