package com.darwinruiz.shoplite.services.impl;

import com.darwinruiz.shoplite.models.Product;
import com.darwinruiz.shoplite.repositories.IProductRepository;
import com.darwinruiz.shoplite.services.IProductService;
import java.util.List;

public class ProductService implements IProductService {
    
    private final IProductRepository productRepository;
    
    public ProductService() {
        this.productRepository = new com.darwinruiz.shoplite.repositories.impl.ProductRepository();
    }
    
    @Override
    public List<Product> list(int page, int size) {
        int offset = (page - 1) * size;
        return productRepository.findAll(offset, size);
    }
    
    @Override
    public int totalPages(int size) {
        long total = productRepository.countAll();
        return (int) Math.ceil((double) total / size);
    }
    
    @Override
    public Product getById(int id) {
        return productRepository.findById(id);
    }
    
    @Override
    public Product save(Product product) {
        if (product.getId() == null) {

            return productRepository.create(product);
        } else {

            productRepository.update(product);
            return product;
        }
    }
    
    @Override
    public boolean delete(int id) {
        return productRepository.deleteById(id);
    }
    
    @Override
    public long countAll() {
        return productRepository.countAll();
    }
    
    @Override
    public long countLowStockProducts() {
        return productRepository.countLowStockProducts();
    }
    
    @Override
    public List<Product> getRecentProducts(int limit) {
        return productRepository.findRecentProducts(limit);
    }
} 