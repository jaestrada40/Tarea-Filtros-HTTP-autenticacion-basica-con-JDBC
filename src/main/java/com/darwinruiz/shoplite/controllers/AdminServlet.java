package com.darwinruiz.shoplite.controllers;

import com.darwinruiz.shoplite.models.Product;
import com.darwinruiz.shoplite.services.IProductService;
import com.darwinruiz.shoplite.services.impl.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;


@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private final IProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/admin.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        String priceStr = req.getParameter("price");
        String stockStr = req.getParameter("stock");
        String contextPath = req.getContextPath();

        if (name == null || name.isEmpty() || priceStr == null || priceStr.isEmpty() || 
            stockStr == null || stockStr.isEmpty()) {
            resp.sendRedirect(contextPath + "/admin.jsp?err=1");
            return;
        }

        try {
            double price = Double.parseDouble(priceStr);
            int stock = Integer.parseInt(stockStr);
            
            if (price <= 0 || stock < 0) {
                resp.sendRedirect(contextPath + "/admin.jsp?err=1");
                return;
            }
            
            Product product = new Product(null, name.trim(), price, stock);
            productService.save(product);

            resp.sendRedirect(contextPath + "/home");
        } catch(NumberFormatException e) {
            resp.sendRedirect(contextPath + "/admin.jsp?err=1");
        }
    }
}

