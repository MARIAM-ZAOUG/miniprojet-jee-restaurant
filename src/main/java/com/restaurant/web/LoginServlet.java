package com.restaurant.web;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.restaurant.model.Utilisateur;
import com.restaurant.service.AuthService;
import com.restaurant.service.MetierException;
import com.restaurant.util.ApplicationFactory;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AuthService authService = ApplicationFactory.getAuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("utilisateurConnecte") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String login = req.getParameter("login");
        String motDePasse = req.getParameter("motDePasse");

        try {
            Utilisateur user = authService.connecter(login, motDePasse);
            HttpSession session = req.getSession(true);
            session.setAttribute("utilisateurConnecte", user);
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        } catch (MetierException e) {
            req.setAttribute("errorMessage", e.getMessage());
            req.setAttribute("loginSaisi", login);
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
        }
    }
}