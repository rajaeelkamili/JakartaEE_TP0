package com.example.controller;

import com.example.dao.UserDAO;
import com.example.model.User;
import com.example.util.PasswordUtil;
import com.example.util.ValidationUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Map;
import java.util.Optional;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String firstName = request.getParameter("firstName");
        String lastName  = request.getParameter("lastName");
        String email     = request.getParameter("email");
        String password  = request.getParameter("password");
        String confirm   = request.getParameter("confirmPassword");

        // Vérifier que les mots de passe correspondent
        if (!password.equals(confirm)) {
            request.setAttribute("error", "Les mots de passe ne correspondent pas.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Vérifier si l'email est déjà utilisé
        Optional<User> existing = userDAO.findByEmail(email);
        if (existing.isPresent()) {
            request.setAttribute("error", "Cet email est déjà utilisé.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Créer l'utilisateur avec mot de passe haché
        User newUser = new User(firstName, lastName, email, PasswordUtil.hashPassword(password));

        // Validation Bean Validation
        Map<String, String> errors = ValidationUtil.validate(newUser);
        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        userDAO.save(newUser);

        // Connecter automatiquement après inscription
        HttpSession session = request.getSession(true);
        session.setAttribute("loggedUser", newUser);
        response.sendRedirect(request.getContextPath() + "/");
    }
}
