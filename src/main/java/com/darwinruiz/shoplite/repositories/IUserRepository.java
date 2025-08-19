package com.darwinruiz.shoplite.repositories;

import com.darwinruiz.shoplite.models.User;
import java.util.List;

public interface IUserRepository {
    
    List<User> findAll(int offset, int limit);
    
    long countAll();
    
    User findById(int id);
    

    User findByUsername(String username);
    

    User create(User user);
    

    User update(User user);
    

    boolean deleteById(int id);
    

    long countActiveUsers();
    

    List<User> findRecentUsers(int limit);
} 