package com.project.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;

import com.project.model.Product;
import com.project.service.ProductService;

@Controller
public class ProductController 
{
	private final ProductService productService;
	
	public ProductController(ProductService productService) {
		this.productService = productService;
	}

	// ✅ Show all products
    @GetMapping("/products")
    public String getAllProducts(Model model) {
        model.addAttribute("products", productService.getAllProducts());  // Pass data to JSP
        return "products"; // products.jsp (make sure you have this file in /WEB-INF/views/)
    }
    
    @GetMapping("/{id}")
    @ResponseBody  // returns JSON directly
    public Product getProductById(@PathVariable("id") Integer id) {
        return productService.getProductById(id);
    }

    // ➕ Add new product
    @PostMapping("/add")
    @ResponseBody  // returns JSON after saving
    public Product addProduct(@RequestBody Product product) {
        return productService.saveProduct(product);
    }

    // ❌ Delete product by ID
    @DeleteMapping("/delete/{id}")
    @ResponseBody
    public String deleteProduct(@PathVariable("id") Integer id) {
        productService.deleteProduct(id);
        return "Product with ID " + id + " deleted successfully!";
    }
}
