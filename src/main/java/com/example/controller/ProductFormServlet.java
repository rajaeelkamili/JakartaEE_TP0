package com.example.controller;

import com.example.dao.CategoryDAO;
import com.example.dao.ProductDAO;
import com.example.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/product-form")
public class ProductFormServlet extends HttpServlet {
    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;
    @Override public void init() { productDAO = new ProductDAO(); categoryDAO = new CategoryDAO(); }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if ("edit".equals(request.getParameter("action"))) {
            Long id = Long.parseLong(request.getParameter("id"));
            Optional<Product> product = productDAO.findById(id);
            product.ifPresent(p -> request.setAttribute("product", p));
        }
        request.setAttribute("categories", categoryDAO.findAll());
        request.getRequestDispatcher("product-form.jsp").forward(request, response);
    }
}
