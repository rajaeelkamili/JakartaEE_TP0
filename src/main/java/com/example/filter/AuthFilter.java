package com.example.filter;

import com.example.model.User;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Filtre d'authentification : protège toutes les URLs sauf login/logout
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    // URLs accessibles sans connexion
    private static final String[] PUBLIC_URLS = {
        "/login", "/logout", "/register"
    };

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  request  = (HttpServletRequest)  req;
        HttpServletResponse response = (HttpServletResponse) res;

        String path = request.getServletPath();

        // Laisser passer les ressources statiques et URLs publiques
        if (isPublicResource(path)) {
            chain.doFilter(request, response);
            return;
        }

        // Vérifier la session
        HttpSession session = request.getSession(false);
        User loggedUser = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        if (loggedUser == null) {
            // Non connecté → rediriger vers login
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Vérifier les droits ADMIN pour les URLs sensibles
        if (isAdminOnly(path) && loggedUser.getRole() != User.Role.ADMIN) {
            request.setAttribute("errorMessage", "Accès refusé. Droits administrateur requis.");
            request.getRequestDispatcher("/access-denied.jsp").forward(request, response);
            return;
        }

        chain.doFilter(request, response);
    }

    private boolean isPublicResource(String path) {
        // Fichiers statiques
        if (path.endsWith(".css") || path.endsWith(".js") ||
            path.endsWith(".png") || path.endsWith(".jpg") ||
            path.endsWith(".ico")) {
            return true;
        }
        // URLs publiques
        for (String url : PUBLIC_URLS) {
            if (path.equals(url) || path.startsWith(url)) return true;
        }
        return false;
    }

    private boolean isAdminOnly(String path) {
        // Seuls les admins peuvent gérer les utilisateurs et catégories
        return path.startsWith("/users") ||
               path.startsWith("/create-user") ||
               path.startsWith("/update-user") ||
               path.startsWith("/delete-user") ||
               path.startsWith("/user-form") ||
               path.startsWith("/categories") ||
               path.startsWith("/create-category") ||
               path.startsWith("/update-category") ||
               path.startsWith("/delete-category") ||
               path.startsWith("/category-form");
    }
}
