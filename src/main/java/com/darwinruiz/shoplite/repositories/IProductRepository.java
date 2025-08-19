package com.darwinruiz.shoplite.repositories;

import com.darwinruiz.shoplite.models.Product;
import java.util.List;

public interface IProductRepository {
    

    List<Product> findAll(int offset, int limit);
    

    long countAll();
    

    Product findById(int id);
    
    Product create(Product product);
    

    Product update(Product product);
    

    boolean deleteById(int id);
    

    long countLowStockProducts();
    

    List<Product> findRecentProducts(int limit);
} 