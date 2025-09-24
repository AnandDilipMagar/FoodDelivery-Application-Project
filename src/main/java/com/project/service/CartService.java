package com.project.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.project.dao.CartDao;
import com.project.model.Cart;
import com.project.model.Customer;

@Service
public class CartService {

    @Autowired
    private CartDao cartDao;

    // prefer findByCustomer to avoid type mismatch
    public List<Cart> getCartItems(Customer customer) {
        return cartDao.findByCustomer(customer);
    }

    public Cart addToCart(Cart cart) {
        return cartDao.save(cart);
    }

    public void removeFromCart(Long cartId) {
        cartDao.deleteById(cartId);
    }

    public void clearCart(Customer customer) {
        List<Cart> cartItems = cartDao.findByCustomer(customer);
        cartDao.deleteAll(cartItems);
    }
}