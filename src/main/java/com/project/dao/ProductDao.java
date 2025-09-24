package com.project.dao;

import org.springframework.data.jpa.repository.JpaRepository;

import com.project.model.Product;

public interface ProductDao extends JpaRepository<Product, Integer>
{

}
