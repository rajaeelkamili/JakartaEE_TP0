package com.example.listener;

import com.example.dao.UserDAO;
import com.example.model.User;
import com.example.util.HibernateUtil;
import com.example.util.PasswordUtil;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.Optional;

@WebListener
public class HibernateListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("Initialisation de Hibernate...");
        HibernateUtil.getSessionFactory();
        System.out.println("Hibernate initialisé.");

        // Créer un compte admin par défaut si aucun n'existe
        createDefaultAdmin();
    }

    private void createDefaultAdmin() {
        try {
            UserDAO userDAO = new UserDAO();
            Optional<User> existing = userDAO.findByEmail("admin@example.com");
            if (existing.isEmpty()) {
                User admin = new User("Admin", "System", "admin@example.com",
                                     PasswordUtil.hashPassword("admin123"));
                admin.setRole(User.Role.ADMIN);
                userDAO.save(admin);
                System.out.println("==============================================");
                System.out.println("Compte admin créé : admin@example.com / admin123");
                System.out.println("==============================================");
            }
        } catch (Exception e) {
            System.err.println("Impossible de créer l'admin par défaut : " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("Fermeture de Hibernate...");
        HibernateUtil.shutdown();
    }
}
