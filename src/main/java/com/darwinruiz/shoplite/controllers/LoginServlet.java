package com.darwinruiz.shoplite.controllers;

import com.darwinruiz.shoplite.models.User;
import com.darwinruiz.shoplite.services.IUserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/auth/login")
public class LoginServlet extends HttpServlet {
    
    private final IUserService userService;
    
    public LoginServlet() {
        this.userService = new com.darwinruiz.shoplite.services.impl.UserService();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        if (username != null && password != null && !username.trim().isEmpty() && !password.trim().isEmpty()) {
            
            User user = userService.getByUsername(username.trim());
            
            if (user != null && user.getPassword().equals(password) && user.isActive()) {

                HttpSession session = request.getSession();
                
                  session.setMaxInactiveInterval(60 * 60);
                

                session.setAttribute("auth", true);
                session.setAttribute("username", user.getUsername());
                session.setAttribute("role", user.getRole());
                

                if ("ADMIN".equals(user.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/dashboard");
                } else {
                    response.sendRedirect(request.getContextPath() + "/home");
                }
                return;
            }
        }
        
        // Login fallido
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
    }
}
