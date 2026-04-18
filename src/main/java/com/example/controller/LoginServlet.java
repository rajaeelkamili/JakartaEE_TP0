package com.example.controller;

import com.example.dao.UserDAO;
import com.example.model.User;
import com.example.util.PasswordUtil;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Si déjà connecté, rediriger vers l'accueil
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("loggedUser") != null) {
            response.sendRedirect(request.getContextPath() + "/");
            return;
        }
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        // Validation basique
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Email et mot de passe obligatoires.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        Optional<User> optUser = userDAO.findByEmail(email.trim());

        if (optUser.isPresent()) {
            User user = optUser.get();
            if (PasswordUtil.checkPassword(password, user.getPassword())) {
                // Connexion réussie
                HttpSession session = request.getSession(true);
                session.setAttribute("loggedUser", user);
                session.setMaxInactiveInterval(30 * 60); // 30 minutes
                response.sendRedirect(request.getContextPath() + "/");
                return;
            }
        }

        // Echec connexion
        request.setAttribute("error", "Email ou mot de passe incorrect.");
        request.setAttribute("emailValue", email);
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
}
