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
import java.io.IOException;
import java.util.Map;
import java.util.Optional;

@WebServlet("/update-user")
public class UserUpdateServlet extends HttpServlet {
    private UserDAO userDAO;
    @Override public void init() { userDAO = new UserDAO(); }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long   id        = Long.parseLong(request.getParameter("id"));
        String firstName = request.getParameter("firstName");
        String lastName  = request.getParameter("lastName");
        String email     = request.getParameter("email");
        String password  = request.getParameter("password");
        String roleStr   = request.getParameter("role");

        Optional<User> opt = userDAO.findById(id);
        if (opt.isPresent()) {
            User user = opt.get();
            user.setFirstName(firstName);
            user.setLastName(lastName);
            user.setEmail(email);
            if (password != null && !password.isEmpty()) {
                user.setPassword(PasswordUtil.hashPassword(password));
            }
            if ("ADMIN".equals(roleStr)) user.setRole(User.Role.ADMIN);
            else user.setRole(User.Role.USER);

            Map<String, String> errors = ValidationUtil.validate(user);
            if (!errors.isEmpty()) {
                request.setAttribute("errors", errors);
                request.setAttribute("user", user);
                request.getRequestDispatcher("user-form.jsp").forward(request, response);
                return;
            }
            userDAO.update(user);
        }
        response.sendRedirect("users");
    }
}
