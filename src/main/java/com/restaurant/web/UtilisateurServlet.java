package com.restaurant.web;

import com.restaurant.dao.impl.UtilisateurDAOImpl;
import com.restaurant.model.Utilisateur;
import com.restaurant.service.MetierException;
import com.restaurant.service.UtilisateurService;
import com.restaurant.service.impl.UtilisateurServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/utilisateurs")
public class UtilisateurServlet extends HttpServlet {

    private UtilisateurService utilisateurService;

    @Override
    public void init() {
        this.utilisateurService = new UtilisateurServiceImpl(new UtilisateurDAOImpl());
    }

    private Utilisateur verifierAdmin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        Utilisateur connecte = (session != null) ? (Utilisateur) session.getAttribute("utilisateurConnecte") : null;
        if (connecte == null || !"ADMIN".equals(connecte.getRole())) {
            request.getSession().setAttribute("errorMessage", "Accès refusé : section réservée aux administrateurs.");
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return null;
        }
        return connecte;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Utilisateur connecte = verifierAdmin(request, response);
        if (connecte == null) return;

        String action = request.getParameter("action");
        if (action == null || action.isBlank()) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    Utilisateur nouveau = new Utilisateur();
                    nouveau.setRole("SERVEUR");
                    request.setAttribute("utilisateur", nouveau);
                    request.getRequestDispatcher("/WEB-INF/views/utilisateurs/formUtilisateur.jsp").forward(request, response);
                    break;

                case "edit":
                    int editId = Integer.parseInt(request.getParameter("id"));
                    Utilisateur u = utilisateurService.trouverParId(editId);
                    request.setAttribute("utilisateur", u);
                    request.getRequestDispatcher("/WEB-INF/views/utilisateurs/formUtilisateur.jsp").forward(request, response);
                    break;

                case "delete":
                    int deleteId = Integer.parseInt(request.getParameter("id"));
                    utilisateurService.supprimer(deleteId, connecte.getId());
                    request.getSession().setAttribute("successMessage", "Utilisateur supprimé avec succès.");
                    response.sendRedirect(request.getContextPath() + "/utilisateurs");
                    break;

                default:
                    List<Utilisateur> utilisateurs = utilisateurService.listerTout();
                    request.setAttribute("utilisateurs", utilisateurs);
                    request.getRequestDispatcher("/WEB-INF/views/utilisateurs/listeUtilisateurs.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", e.getMessage());
            response.sendRedirect(request.getContextPath() + "/utilisateurs");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Utilisateur connecte = verifierAdmin(request, response);
        if (connecte == null) return;

        Utilisateur u = new Utilisateur();
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isBlank()) {
            u.setId(Integer.parseInt(idParam));
        }

        u.setNomComplet(request.getParameter("nomComplet"));
        u.setLogin(request.getParameter("login"));
        u.setMotDePasse(request.getParameter("motDePasse"));
        u.setRole(request.getParameter("role"));

        try {
            utilisateurService.enregistrer(u);
            request.getSession().setAttribute("successMessage", "Utilisateur enregistré avec succès.");
            response.sendRedirect(request.getContextPath() + "/utilisateurs");
        } catch (MetierException e) {
            request.setAttribute("errorMessage", e.getMessage());
            request.setAttribute("utilisateur", u);
            request.getRequestDispatcher("/WEB-INF/views/utilisateurs/formUtilisateur.jsp").forward(request, response);
        }
    }
}