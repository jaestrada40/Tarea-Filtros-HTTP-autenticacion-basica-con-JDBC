package com.darwinruiz.shoplite.services.impl;

import com.darwinruiz.shoplite.models.User;
import com.darwinruiz.shoplite.repositories.IUserRepository;
import com.darwinruiz.shoplite.services.IUserService;
import java.util.List;

public class UserService implements IUserService {
    
    private final IUserRepository userRepository;
    
    public UserService() {
        this.userRepository = new com.darwinruiz.shoplite.repositories.impl.UserRepository();
    }
    
    @Override
    public List<User> list(int page, int size) {
        int offset = (page - 1) * size;
        return userRepository.findAll(offset, size);
    }
    
    @Override
    public int totalPages(int size) {
        long total = userRepository.countAll();
        return (int) Math.ceil((double) total / size);
    }
    
    @Override
    public User getById(int id) {
        return userRepository.findById(id);
    }
    
    @Override
    public User getByUsername(String username) {
        return userRepository.findByUsername(username);
    }
    
    @Override
    public User save(User user) {
        if (user.getId() == null) {

            return userRepository.create(user);
        } else {

            userRepository.update(user);
            return user;
        }
    }
    
    @Override
    public boolean delete(int id) {
        return userRepository.deleteById(id);
    }
    
    @Override
    public long countAll() {
        return userRepository.countAll();
    }
    
    @Override
    public long countActiveUsers() {
        return userRepository.countActiveUsers();
    }
    
    @Override
    public List<User> getRecentUsers(int limit) {
        return userRepository.findRecentUsers(limit);
    }
} 