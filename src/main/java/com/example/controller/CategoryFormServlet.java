package com.example.controller;

import com.example.dao.CategoryDAO;
import com.example.model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/category-form")
public class CategoryFormServlet extends HttpServlet {
    private CategoryDAO categoryDAO;
    @Override public void init() { categoryDAO = new CategoryDAO(); }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if ("edit".equals(request.getParameter("action"))) {
            Long id = Long.parseLong(request.getParameter("id"));
            Optional<Category> cat = categoryDAO.findById(id);
            cat.ifPresent(c -> request.setAttribute("category", c));
        }
        request.getRequestDispatcher("category-form.jsp").forward(request, response);
    }
}
