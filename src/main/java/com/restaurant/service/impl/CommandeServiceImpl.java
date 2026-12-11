package com.restaurant.service.impl;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.restaurant.dao.CommandeDAO;
import com.restaurant.dao.PlatDAO;
import com.restaurant.dao.TableRestoDAO;
import com.restaurant.model.Commande;
import com.restaurant.model.LigneCommande;
import com.restaurant.model.Plat;
import com.restaurant.model.TableResto;
import com.restaurant.service.CommandeService;
import com.restaurant.service.MetierException;

public class CommandeServiceImpl implements CommandeService {

    private static final Logger LOGGER = Logger.getLogger(CommandeServiceImpl.class.getName());

    private final CommandeDAO commandeDAO;
    private final TableRestoDAO tableRestoDAO;
    private final PlatDAO platDAO;

    public CommandeServiceImpl(CommandeDAO commandeDAO, TableRestoDAO tableRestoDAO, PlatDAO platDAO) {
        this.commandeDAO = commandeDAO;
        this.tableRestoDAO = tableRestoDAO;
        this.platDAO = platDAO;
    }

    @Override
    public List<Commande> listerTout() throws MetierException {
        try {
            return commandeDAO.findAll();
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors de la récupération des commandes", e);
            throw new MetierException("Impossible de charger la liste des commandes.");
        }
    }

    @Override
    public List<Commande> rechercher(String statut, Integer numeroTable) throws MetierException {
        try {
            String filtreStatut = (statut != null && !statut.trim().isEmpty()) ? statut.trim() : null;
            return commandeDAO.search(filtreStatut, numeroTable);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors de la recherche des commandes", e);
            throw new MetierException("Impossible d'effectuer la recherche sur les commandes.");
        }
    }

    @Override
    public Commande trouverParId(int id) throws MetierException {
        try {
            Commande commande = commandeDAO.findById(id);
            if (commande == null) {
                throw new MetierException("La commande demandée est introuvable.");
            }
            return commande;
        } catch (MetierException e) {
            throw e;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors de la recherche de la commande id=" + id, e);
            throw new MetierException("Impossible de charger les détails de la commande.");
        }
    }

    @Override
    public int creerNouvelleCommande(int tableId, int utilisateurId, int platId, int quantite) throws MetierException {
        if (quantite <= 0) {
            throw new MetierException("La quantité commandée doit être strictement supérieure à 0.");
        }

        try {
            // 1. Vérifier que la table existe et qu'elle est LIBRE
            TableResto table = tableRestoDAO.findById(tableId);
            if (table == null) {
                throw new MetierException("La table sélectionnée n'existe pas.");
            }
            if (!"LIBRE".equals(table.getStatut())) {
                throw new MetierException("Cette table est déjà occupée. Veuillez choisir une table libre.");
            }

            // 2. Vérifier que le plat existe et qu'il est disponible
            Plat plat = platDAO.findById(platId);
            if (plat == null) {
                throw new MetierException("Le plat sélectionné n'existe pas.");
            }
            if (!plat.isDisponible()) {
                throw new MetierException("Le plat '" + plat.getNom() + "' n'est plus disponible actuellement.");
            }

            // 3. Calculer le total côté serveur (jamais saisi par l'utilisateur)
            double prixUnitaire = plat.getPrix();
            double totalCalcule = prixUnitaire * quantite;

            LigneCommande premiereLigne = new LigneCommande();
            premiereLigne.setPlatId(plat.getId());
            premiereLigne.setNomPlat(plat.getNom());
            premiereLigne.setQuantite(quantite);
            premiereLigne.setPrixUnitaire(prixUnitaire);

            Commande nouvelleCommande = new Commande();
            nouvelleCommande.setDateCommande(LocalDateTime.now());
            nouvelleCommande.setStatut("EN_COURS");
            nouvelleCommande.setTotal(totalCalcule);
            nouvelleCommande.setTableId(tableId);
            nouvelleCommande.setUtilisateurId(utilisateurId);
            nouvelleCommande.getLignes().add(premiereLigne);

            return commandeDAO.creerCommandeAvecLignes(nouvelleCommande);

        } catch (MetierException e) {
            throw e;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors de la création de la commande", e);
            throw new MetierException("Erreur technique lors de l'enregistrement de la commande.");
        }
    }

    @Override
    public void ajouterPlatACommande(int commandeId, int platId, int quantite) throws MetierException {
        if (quantite <= 0) {
            throw new MetierException("La quantité doit être strictement supérieure à 0.");
        }

        try {
            Commande commande = commandeDAO.findById(commandeId);
            if (commande == null) {
                throw new MetierException("Commande introuvable.");
            }
            if (!"EN_COURS".equals(commande.getStatut())) {
                throw new MetierException("Impossible de modifier une commande déjà clôturée (payée ou annulée).");
            }

            Plat plat = platDAO.findById(platId);
            if (plat == null) {
                throw new MetierException("Le plat sélectionné n'existe pas.");
            }
            if (!plat.isDisponible()) {
                throw new MetierException("Ce plat est actuellement indisponible.");
            }

            LigneCommande ligne = new LigneCommande();
            ligne.setCommandeId(commandeId);
            ligne.setPlatId(plat.getId());
            ligne.setQuantite(quantite);
            ligne.setPrixUnitaire(plat.getPrix());

            commandeDAO.ajouterOuMettreAJourLigne(commandeId, ligne);

        } catch (MetierException e) {
            throw e;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors de l'ajout d'un plat à la commande id=" + commandeId, e);
            throw new MetierException("Impossible d'ajouter le plat à la commande.");
        }
    }

    @Override
    public void retirerLigneDeCommande(int commandeId, int ligneId) throws MetierException {
        try {
            Commande commande = commandeDAO.findById(commandeId);
            if (commande == null) {
                throw new MetierException("Commande introuvable.");
            }
            if (!"EN_COURS".equals(commande.getStatut())) {
                throw new MetierException("Impossible de modifier une commande déjà clôturée.");
            }
            if (commande.getLignes().size() <= 1) {
                throw new MetierException("Une commande doit contenir au moins un plat. Annulez la commande si nécessaire.");
            }

            commandeDAO.supprimerLigne(commandeId, ligneId);

        } catch (MetierException e) {
            throw e;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors de la suppression de la ligne id=" + ligneId, e);
            throw new MetierException("Impossible de retirer ce plat de la commande.");
        }
    }

    @Override
    public void payerCommande(int commandeId) throws MetierException {
        cloturerCommande(commandeId, "PAYEE");
    }

    @Override
    public void annulerCommande(int commandeId) throws MetierException {
        cloturerCommande(commandeId, "ANNULEE");
    }

    private void cloturerCommande(int commandeId, String statutCible) throws MetierException {
        try {
            Commande commande = commandeDAO.findById(commandeId);
            if (commande == null) {
                throw new MetierException("Commande introuvable.");
            }
            if (!"EN_COURS".equals(commande.getStatut())) {
                throw new MetierException("Cette commande est déjà clôturée.");
            }

            commandeDAO.changerStatutEtLibererTable(commandeId, statutCible, commande.getTableId());

        } catch (MetierException e) {
            throw e;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors de la clôture de la commande id=" + commandeId, e);
            throw new MetierException("Impossible de mettre à jour le statut de la commande.");
        }
    }

    @Override
    public Map<String, Object> getIndicateursDashboard() throws MetierException {
        try {
            Map<String, Object> stats = new HashMap<>();
            stats.put("commandesEnCours", commandeDAO.countByStatut("EN_COURS"));
            stats.put("commandesPayees", commandeDAO.countByStatut("PAYEE"));
            stats.put("chiffreAffaires", commandeDAO.calculerChiffreAffaires());
            stats.put("totalPlats", platDAO.findAll().size());
            stats.put("totalTables", tableRestoDAO.findAll().size());
            stats.put("commandesRecentes", commandeDAO.findRecent(5));
            return stats;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Erreur lors du calcul des indicateurs du tableau de bord", e);
            throw new MetierException("Impossible de charger les statistiques du tableau de bord.");
        }
    }
}