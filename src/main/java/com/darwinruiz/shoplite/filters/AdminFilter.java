package com.darwinruiz.shoplite.filters;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;


public class AdminFilter implements Filter {
    
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;


        HttpSession session = request.getSession(false);
        

        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }


        Boolean isAuthenticated = (Boolean) session.getAttribute("auth");
        if (isAuthenticated == null || !isAuthenticated) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }


        String role = (String) session.getAttribute("role");
        if ("ADMIN".equals(role)) {

            chain.doFilter(req, res);
        } else {

            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            request.getRequestDispatcher("/403.jsp").forward(request, response);
        }
    }
}
