package com.project.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.project.model.Cart;
import com.project.model.Customer;
import com.project.service.CartService;
import com.project.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CartController {

	@Autowired
	private CartService cartService;

	@Autowired
	private CustomerService customerService;

	// View cart items
	@GetMapping("/cart")
	public String viewCart(HttpSession session, Model model) {
		Customer loggedInCustomer = (Customer) session.getAttribute("customer");
		System.out.println("CartController.viewCart - session customer: " + loggedInCustomer);

		if (loggedInCustomer == null) {
			return "redirect:/login";
		}

		List<Cart> cartItems = cartService.getCartItems(loggedInCustomer);
		System.out.println("Cart items size: " + (cartItems != null ? cartItems.size() : "null"));

		model.addAttribute("cartItems", cartItems);
		return "cart"; // cart.jsp
	}

	// Add item to cart (expects form fields matching Cart entity: productName,
	// quantity, price)
	@PostMapping("/addItem")
	public String addToCart(@ModelAttribute Cart cart, HttpSession session) {
		Customer loggedInCustomer = (Customer) session.getAttribute("customer");
		if (loggedInCustomer == null) {
			return "redirect:/login";
		}

		cart.setCustomer(loggedInCustomer);
		cartService.addToCart(cart);
		System.out.println("✅ Item added successfully");
		return "redirect:/cart";
	}

	// Remove item from cart (use Long)
	@GetMapping("/remove/{id}")
	public String removeFromCart(@PathVariable Long id) {
		cartService.removeFromCart(id);
		return "redirect:/cart";
	}

	// Clear cart
	@GetMapping("/clear")
	public String clearCart(HttpSession session) {
		Customer loggedInCustomer = (Customer) session.getAttribute("customer");
		if (loggedInCustomer != null) {
			cartService.clearCart(loggedInCustomer);
		}
		return "redirect:/cart";
	}

	// Checkout page
	@GetMapping("/checkout")
	public String checkoutPage(HttpSession session, Model model) {
		Customer customer = (Customer) session.getAttribute("customer");
		if (customer == null) {
			return "redirect:/login";
		}
		model.addAttribute("customer", customer);
		return "checkout"; // checkout.jsp
	}

	// Process payment (mock for now)
	@PostMapping("/processPayment")
	public String processPayment(@RequestParam String paymentMethod,
	                             @RequestParam(required = false) String upiId,
	                             HttpSession session,
	                             Model model) {

	    Customer customer = (Customer) session.getAttribute("customer");
	    if (customer == null) {
	        return "redirect:/login";
	    }

	    // Special check for UPI
	    if ("UPI".equalsIgnoreCase(paymentMethod)) {
	        if (upiId == null || upiId.isBlank()) {
	            model.addAttribute("error", "Please enter a valid UPI ID.");
	            return "checkout"; // back to checkout page
	        }
	        // You can log or store UPI ID here
	        System.out.println("Payment done via UPI: " + upiId);
	    }

	    // Get cart items
	    List<Cart> cartItems = cartService.getCartItems(customer);
	    double grandTotal = cartItems.stream()
	            .mapToDouble(item -> item.getQuantity() * item.getPrice())
	            .sum();

	    session.setAttribute("billItems", cartItems);
	    session.setAttribute("billTotal", grandTotal);

	    cartService.clearCart(customer);

	    return "redirect:/orderBill"; // must exist
	}

	@GetMapping("/orderBill")
	public String orderBill(HttpSession session, Model model) {
	    Customer customer = (Customer) session.getAttribute("customer");
	    if (customer == null) {
	        return "redirect:/login";
	    }

	    List<Cart> cartItems = (List<Cart>) session.getAttribute("billItems");
	    Double grandTotal = (Double) session.getAttribute("billTotal");

	    model.addAttribute("customer", customer);
	    model.addAttribute("cartItems", cartItems);
	    model.addAttribute("grandTotal", grandTotal);

	    // Optional: clear session attributes after showing
	    session.removeAttribute("billItems");
	    session.removeAttribute("billTotal");

	    return "orderBill";
	}
	
	

}