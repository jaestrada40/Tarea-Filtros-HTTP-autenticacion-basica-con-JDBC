package com.darwinruiz.shoplite.controllers;

import com.darwinruiz.shoplite.models.Product;
import com.darwinruiz.shoplite.services.IProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {
    "/app/products",
    "/app/products/new",
    "/app/products/edit",
    "/app/products/save",
    "/app/products/delete"
})
public class ProductController extends HttpServlet {
    
    private final IProductService productService;
    private static final int PAGE_SIZE = 10;
    
    public ProductController() {
        this.productService = new com.darwinruiz.shoplite.services.impl.ProductService();
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getServletPath();
        
        if ("/app/products".equals(pathInfo)) {
            if (req.getParameter("id") != null) {
                showEditForm(req, resp);
            } else {
                listProducts(req, resp);
            }
        } else if ("/app/products/new".equals(pathInfo)) {
            showForm(req, resp);
        } else if ("/app/products/edit".equals(pathInfo)) {
            showEditForm(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getServletPath();
        
        if ("/app/products/save".equals(pathInfo)) {
            saveProduct(req, resp);
        } else if ("/app/products/delete".equals(pathInfo)) {
            deleteProduct(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listProducts(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int page = 1;
        try {
            page = req.getParameter("page") != null ? Integer.parseInt(req.getParameter("page")) : 1;
            if (page < 1) page = 1;
        } catch (NumberFormatException e) {
            page = 1;
        }

        List<Product> products = productService.list(page, PAGE_SIZE);
        int totalPages = productService.totalPages(PAGE_SIZE);

        req.setAttribute("products", products);
        req.setAttribute("page", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("pageSize", PAGE_SIZE);

        req.getRequestDispatcher("/views/products/list.jsp").forward(req, resp);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("product", new Product());
        req.setAttribute("isEdit", false);
        req.getRequestDispatcher("/views/products/form.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id;
        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        Product product = productService.getById(id);
        if (product == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        req.setAttribute("product", product);
        req.setAttribute("isEdit", true);
        req.getRequestDispatcher("/views/products/form.jsp").forward(req, resp);
    }

    private void saveProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        String priceStr = req.getParameter("price");
        String stockStr = req.getParameter("stock");
        String idStr = req.getParameter("id");
        String contextPath = req.getContextPath();

        if (name == null || name.isEmpty() || priceStr == null || priceStr.isEmpty() || 
            stockStr == null || stockStr.isEmpty()) {
            resp.sendRedirect(contextPath + "/app/products?err=1");
            return;
        }

        try {
            double price = Double.parseDouble(priceStr);
            int stock = Integer.parseInt(stockStr);
            
            if (price <= 0 || stock < 0) {
                resp.sendRedirect(contextPath + "/app/products?err=1");
                return;
            }
            
            Product product = new Product();
            product.setName(name.trim());
            product.setPrice(price);
            product.setStock(stock);
            
            if (idStr != null && !idStr.isEmpty()) {
                product.setId(Integer.parseInt(idStr));
            }
            
            productService.save(product);
            resp.sendRedirect(contextPath + "/app/products?success=1");
        } catch(NumberFormatException e) {
            resp.sendRedirect(contextPath + "/app/products?err=1");
        }
    }

    private void deleteProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id;
        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        productService.delete(id);
        resp.sendRedirect(req.getContextPath() + "/app/products?deleted=1");
    }
} 