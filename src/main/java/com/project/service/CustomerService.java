package com.project.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.project.dao.CustomerDao;
import com.project.model.Customer;

@Service
public class CustomerService {

    @Autowired
    private CustomerDao customerDao;

    // Verify login
    public Customer verifyLogin(String email, String password) {
        return customerDao.findByEmailAndPassword(email, password);
    }

    // Register new customer
    public boolean registerCustomer(Customer customer) {
        Customer existing = customerDao.findByEmail(customer.getEmail());
        if (existing != null) {
            return false; // email already registered
        }
        customerDao.save(customer);
        return true;
    }
}