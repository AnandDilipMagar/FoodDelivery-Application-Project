package com.project.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import com.project.model.Customer;

public interface CustomerDao extends JpaRepository<Customer, Long> {
    Customer findByEmailAndPassword(String email, String password);
    Customer findByEmail(String email);
}