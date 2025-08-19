package com.darwinruiz.shoplite.controllers;

import com.darwinruiz.shoplite.models.User;
import com.darwinruiz.shoplite.services.IUserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {
    "/app/users",
    "/app/users/new",
    "/app/users/edit",
    "/app/users/save",
    "/app/users/delete"
})
public class UserController extends HttpServlet {
    
    private final IUserService userService;
    private static final int PAGE_SIZE = 10;
    
    public UserController() {
        this.userService = new com.darwinruiz.shoplite.services.impl.UserService();
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getServletPath();
        
        if ("/app/users".equals(pathInfo)) {
            if (req.getParameter("id") != null) {
                showEditForm(req, resp);
            } else {
                listUsers(req, resp);
            }
        } else if ("/app/users/new".equals(pathInfo)) {
            showForm(req, resp);
        } else if ("/app/users/edit".equals(pathInfo)) {
            showEditForm(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getServletPath();
        
        if ("/app/users/save".equals(pathInfo)) {
            saveUser(req, resp);
        } else if ("/app/users/delete".equals(pathInfo)) {
            deleteUser(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void listUsers(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int page = 1;
        try {
            page = req.getParameter("page") != null ? Integer.parseInt(req.getParameter("page")) : 1;
            if (page < 1) page = 1;
        } catch (NumberFormatException e) {
            page = 1;
        }

        List<User> users = userService.list(page, PAGE_SIZE);
        int totalPages = userService.totalPages(PAGE_SIZE);

        req.setAttribute("users", users);
        req.setAttribute("page", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("pageSize", PAGE_SIZE);

        req.getRequestDispatcher("/views/users/list.jsp").forward(req, resp);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("user", new User());
        req.setAttribute("isEdit", false);
        req.getRequestDispatcher("/views/users/form.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id;
        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        User user = userService.getById(id);
        if (user == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        req.setAttribute("user", user);
        req.setAttribute("isEdit", true);
        req.getRequestDispatcher("/views/users/form.jsp").forward(req, resp);
    }

    private void saveUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String role = req.getParameter("role");
        String activeStr = req.getParameter("active");
        String idStr = req.getParameter("id");
        String contextPath = req.getContextPath();

        if (username == null || username.isEmpty() || password == null || password.isEmpty() || 
            role == null || role.isEmpty()) {
            resp.sendRedirect(contextPath + "/app/users?err=1");
            return;
        }

        if (!"ADMIN".equals(role) && !"USER".equals(role)) {
            resp.sendRedirect(contextPath + "/app/users?err=1");
            return;
        }

        boolean active = "on".equals(activeStr) || "true".equals(activeStr);
        
        User user = new User();
        user.setUsername(username.trim());
        user.setPassword(password);
        user.setRole(role);
        user.setActive(active);
        
        if (idStr != null && !idStr.isEmpty()) {
            user.setId(Integer.parseInt(idStr));
        }
        
        userService.save(user);
        resp.sendRedirect(contextPath + "/app/users?success=1");
    }

    private void deleteUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id;
        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        userService.delete(id);
        resp.sendRedirect(req.getContextPath() + "/app/users?deleted=1");
    }
} 