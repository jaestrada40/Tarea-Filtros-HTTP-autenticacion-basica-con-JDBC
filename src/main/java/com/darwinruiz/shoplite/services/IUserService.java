package com.darwinruiz.shoplite.services;

import com.darwinruiz.shoplite.models.User;
import java.util.List;

public interface IUserService {
    

    List<User> list(int page, int size);
    

    int totalPages(int size);
    

    User getById(int id);
    

    User getByUsername(String username);
    

    User save(User user);
    

    boolean delete(int id);
    

    long countAll();
    

    long countActiveUsers();
    

    List<User> getRecentUsers(int limit);
} 