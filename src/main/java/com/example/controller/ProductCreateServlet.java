package com.example.controller;

import com.example.dao.CategoryDAO;
import com.example.dao.ProductDAO;
import com.example.model.Category;
import com.example.model.Product;
import com.example.util.ValidationUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Map;
import java.util.Optional;

@WebServlet("/create-product")
public class ProductCreateServlet extends HttpServlet {
    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;
    @Override public void init() { productDAO = new ProductDAO(); categoryDAO = new CategoryDAO(); }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name           = request.getParameter("name");
        String description    = request.getParameter("description");
        String priceStr       = request.getParameter("price");
        String stockStr       = request.getParameter("stockQuantity");
        String sku            = request.getParameter("sku");
        String categoryIdStr  = request.getParameter("categoryId");

        try {
            BigDecimal price     = new BigDecimal(priceStr);
            Integer stockQuantity = Integer.parseInt(stockStr);
            Product product = new Product(name, description, price, stockQuantity, sku);

            if (categoryIdStr != null && !categoryIdStr.isEmpty()) {
                Optional<Category> cat = categoryDAO.findById(Long.parseLong(categoryIdStr));
                cat.ifPresent(product::setCategory);
            }

            Map<String, String> errors = ValidationUtil.validate(product);
            if (!errors.isEmpty()) {
                request.setAttribute("errors", errors);
                request.setAttribute("product", product);
                request.setAttribute("categories", categoryDAO.findAll());
                request.getRequestDispatcher("product-form.jsp").forward(request, response);
                return;
            }
            productDAO.save(product);
            response.sendRedirect("products");
        } catch (NumberFormatException e) {
            request.setAttribute("errors", Map.of("price", "Valeur numérique invalide"));
            request.setAttribute("categories", categoryDAO.findAll());
            request.getRequestDispatcher("product-form.jsp").forward(request, response);
        }
    }
}
