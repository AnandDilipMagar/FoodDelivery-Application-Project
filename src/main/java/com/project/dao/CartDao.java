package com.project.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.project.model.Cart;
import com.project.model.Customer;

public interface CartDao extends JpaRepository<Cart, Long> {
    // find all carts for a customer
    List<Cart> findByCustomer(Customer customer);

    // if you prefer, also provide findByCustomerId
    List<Cart> findByCustomerId(Long customerId);
}