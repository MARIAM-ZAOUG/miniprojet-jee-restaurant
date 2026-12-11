package com.restaurant.web;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.restaurant.model.Commande;
import com.restaurant.model.Utilisateur;
import com.restaurant.service.*;
import com.restaurant.util.ApplicationFactory;

@WebServlet("/commandes")
public class CommandeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final CommandeService commandeService = ApplicationFactory.getCommandeService();
    private final TableRestoService tableRestoService = ApplicationFactory.getTableRestoService();
    private final PlatService platService = ApplicationFactory.getPlatService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.isEmpty()) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    req.setAttribute("tables", tableRestoService.rechercher(null, "LIBRE"));
                    req.setAttribute("plats", platService.listerTout());
                    req.getRequestDispatcher("/WEB-INF/views/commandes/formCommande.jsp").forward(req, resp);
                    break;

                case "detail":
                    int id = Integer.parseInt(req.getParameter("id"));
                    Commande cmd = commandeService.trouverParId(id);
                    req.setAttribute("commande", cmd);
                    req.setAttribute("plats", platService.listerTout());
                    req.getRequestDispatcher("/WEB-INF/views/commandes/detailCommande.jsp").forward(req, resp);
                    break;

                default:
                    String statut = req.getParameter("statut");
                    String numTableStr = req.getParameter("numeroTable");
                    Integer numTable = (numTableStr != null && !numTableStr.trim().isEmpty())
                            ? Integer.parseInt(numTableStr.trim()) : null;

                    List<Commande> commandes = commandeService.rechercher(statut, numTable);
                    req.setAttribute("commandes", commandes);
                    req.setAttribute("filtreStatut", statut);
                    req.setAttribute("filtreTable", numTableStr);
                    req.getRequestDispatcher("/WEB-INF/views/commandes/listeCommandes.jsp").forward(req, resp);
                    break;
            }
        } catch (NumberFormatException e) {
            req.getSession().setAttribute("errorMessage", "Paramètre numérique invalide.");
            resp.sendRedirect(req.getContextPath() + "/commandes");
        } catch (MetierException e) {
            req.getSession().setAttribute("errorMessage", e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/commandes");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        Utilisateur user = (Utilisateur) session.getAttribute("utilisateurConnecte");

        try {
            if ("create".equals(action)) {
                int tableId = Integer.parseInt(req.getParameter("tableId"));
                int platId = Integer.parseInt(req.getParameter("platId"));
                int quantite = Integer.parseInt(req.getParameter("quantite"));

                int newId = commandeService.creerNouvelleCommande(tableId, user.getId(), platId, quantite);
                session.setAttribute("successMessage", "Commande créée avec succès !");
                resp.sendRedirect(req.getContextPath() + "/commandes?action=detail&id=" + newId);

            } else if ("addLigne".equals(action)) {
                int commandeId = Integer.parseInt(req.getParameter("commandeId"));
                int platId = Integer.parseInt(req.getParameter("platId"));
                int quantite = Integer.parseInt(req.getParameter("quantite"));

                commandeService.ajouterPlatACommande(commandeId, platId, quantite);
                session.setAttribute("successMessage", "Plat ajouté à la commande.");
                resp.sendRedirect(req.getContextPath() + "/commandes?action=detail&id=" + commandeId);

            } else if ("deleteLigne".equals(action)) {
                int commandeId = Integer.parseInt(req.getParameter("commandeId"));
                int ligneId = Integer.parseInt(req.getParameter("ligneId"));

                commandeService.retirerLigneDeCommande(commandeId, ligneId);
                session.setAttribute("successMessage", "Ligne supprimée de la commande.");
                resp.sendRedirect(req.getContextPath() + "/commandes?action=detail&id=" + commandeId);

            } else if ("payer".equals(action)) {
                int commandeId = Integer.parseInt(req.getParameter("commandeId"));
                commandeService.payerCommande(commandeId);
                session.setAttribute("successMessage", "Commande encaissée et table libérée !");
                resp.sendRedirect(req.getContextPath() + "/commandes");

            } else if ("annuler".equals(action)) {
                int commandeId = Integer.parseInt(req.getParameter("commandeId"));
                commandeService.annulerCommande(commandeId);
                session.setAttribute("successMessage", "Commande annulée et table libérée.");
                resp.sendRedirect(req.getContextPath() + "/commandes");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Veuillez saisir des valeurs numériques valides.");
            resp.sendRedirect(req.getContextPath() + "/commandes");
        } catch (MetierException e) {
            session.setAttribute("errorMessage", e.getMessage());
            String cmdId = req.getParameter("commandeId");
            if (cmdId != null && !cmdId.isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/commandes?action=detail&id=" + cmdId);
            } else {
                resp.sendRedirect(req.getContextPath() + "/commandes?action=new");
            }
        }
    }
}