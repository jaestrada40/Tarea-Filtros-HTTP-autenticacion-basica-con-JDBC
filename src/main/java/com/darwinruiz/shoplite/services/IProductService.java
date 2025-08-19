package com.darwinruiz.shoplite.services;

import com.darwinruiz.shoplite.models.Product;
import java.util.List;

public interface IProductService {
    

    List<Product> list(int page, int size);
    

    int totalPages(int size);
    

    Product getById(int id);
    

    Product save(Product product);
    
    boolean delete(int id);
    

    long countAll();
    

    long countLowStockProducts();
    

    List<Product> getRecentProducts(int limit);
} 