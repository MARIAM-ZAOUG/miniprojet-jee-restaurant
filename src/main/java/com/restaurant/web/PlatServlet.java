package com.restaurant.web;

import com.restaurant.model.Plat;
import com.restaurant.service.MetierException;
import com.restaurant.service.PlatService;
import com.restaurant.util.ApplicationFactory;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/plats")
public class PlatServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private PlatService platService;

    @Override
    public void init() {
        this.platService = ApplicationFactory.getPlatService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null || action.isBlank()) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    Plat nouveauPlat = new Plat();
                    nouveauPlat.setDisponible(true);
                    request.setAttribute("plat", nouveauPlat);
                    request.getRequestDispatcher("/WEB-INF/views/plats/formPlat.jsp").forward(request, response);
                    break;

                case "edit":
                    int editId = Integer.parseInt(request.getParameter("id"));
                    Plat plat = platService.trouverParId(editId);
                    request.setAttribute("plat", plat);
                    request.getRequestDispatcher("/WEB-INF/views/plats/formPlat.jsp").forward(request, response);
                    break;

                case "delete":
                    int deleteId = Integer.parseInt(request.getParameter("id"));
                    platService.supprimer(deleteId);
                    request.getSession().setAttribute("successMessage", "Plat supprimé avec succès.");
                    response.sendRedirect(request.getContextPath() + "/plats");
                    break;

                default:
                    String motCle = request.getParameter("motCle");
                    String categorie = request.getParameter("categorie");

                    List<Plat> plats;
                    boolean hasMotCle = motCle != null && !motCle.isBlank();
                    boolean hasCategorie = categorie != null && !categorie.isBlank();

                    if (hasMotCle || hasCategorie) {
                        plats = platService.rechercher(
                                hasMotCle ? motCle.trim() : null,
                                hasCategorie ? categorie.trim() : null
                        );
                    } else {
                        plats = platService.listerTout();
                    }

                    request.setAttribute("plats", plats);
                    request.setAttribute("filtreMotCle", motCle);
                    request.setAttribute("filtreCategorie", categorie);
                    request.getRequestDispatcher("/WEB-INF/views/plats/listePlats.jsp").forward(request, response);
                    break;
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Identifiant de plat invalide.");
            response.sendRedirect(request.getContextPath() + "/plats");
        } catch (MetierException e) {
            request.getSession().setAttribute("errorMessage", e.getMessage());
            response.sendRedirect(request.getContextPath() + "/plats");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        Plat plat = new Plat();
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isBlank()) {
            try {
                plat.setId(Integer.parseInt(idParam.trim()));
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Identifiant invalide.");
                request.setAttribute("plat", plat);
                request.getRequestDispatcher("/WEB-INF/views/plats/formPlat.jsp").forward(request, response);
                return;
            }
        }

        String nom = request.getParameter("nom");
        String categorie = request.getParameter("categorie");
        String prixParam = request.getParameter("prix");
        boolean disponible = request.getParameter("disponible") != null;

        plat.setNom(nom != null ? nom.trim() : "");
        plat.setCategorie(categorie != null ? categorie.trim() : "");
        plat.setDisponible(disponible);

        try {
            if (prixParam == null || prixParam.isBlank()) {
                throw new NumberFormatException("Prix vide");
            }
            double prix = Double.parseDouble(prixParam.trim().replace(',', '.'));
            plat.setPrix(prix);

            platService.enregistrer(plat);
            request.getSession().setAttribute("successMessage", "Plat enregistré avec succès.");
            response.sendRedirect(request.getContextPath() + "/plats");
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Veuillez saisir un prix numérique valide.");
            request.setAttribute("plat", plat);
            request.getRequestDispatcher("/WEB-INF/views/plats/formPlat.jsp").forward(request, response);
        } catch (MetierException e) {
            request.setAttribute("errorMessage", e.getMessage());
            request.setAttribute("plat", plat);
            request.getRequestDispatcher("/WEB-INF/views/plats/formPlat.jsp").forward(request, response);
        }
    }
}