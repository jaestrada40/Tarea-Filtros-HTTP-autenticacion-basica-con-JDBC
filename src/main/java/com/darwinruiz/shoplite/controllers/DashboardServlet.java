package com.darwinruiz.shoplite.controllers;

import com.darwinruiz.shoplite.services.IProductService;
import com.darwinruiz.shoplite.services.IUserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    
    private final IProductService productService;
    private final IUserService userService;
    
    public DashboardServlet() {
        this.productService = new com.darwinruiz.shoplite.services.impl.ProductService();
        this.userService = new com.darwinruiz.shoplite.services.impl.UserService();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {

            long totalProducts = productService.countAll();
            long totalUsers = userService.countAll();
            

            long lowStockProducts = productService.countLowStockProducts();
            

            long activeUsers = userService.countActiveUsers();
            

            var recentProducts = productService.getRecentProducts(5);
            
 
            var recentUsers = userService.getRecentUsers(5);
            

            request.setAttribute("totalProducts", totalProducts);
            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("lowStockProducts", lowStockProducts);
            request.setAttribute("activeUsers", activeUsers);
            request.setAttribute("recentProducts", recentProducts);
            request.setAttribute("recentUsers", recentUsers);
            

            request.getRequestDispatcher("/views/dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {

            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
} 