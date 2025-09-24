package com.project.service;

import com.project.dao.ProductDao;
import com.project.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    @Autowired
    private ProductDao productRepository;

    // Get all products
    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    // Get product by ID (returns null if not found)
    public Product getProductById(int id) {
        return productRepository.findById(id).orElse(null);
    }

    // Save product
    public Product saveProduct(Product product) {
        return productRepository.save(product);
    }

    // Delete product
    public void deleteProduct(int id) {
        productRepository.deleteById(id);
    }
}