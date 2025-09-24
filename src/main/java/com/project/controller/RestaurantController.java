package com.project.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import com.project.model.Restaurant;
import com.project.service.RestaurantService;



@Controller
public class RestaurantController {

    private final RestaurantService restaurantService;

    public RestaurantController(RestaurantService restaurantService) {
        this.restaurantService = restaurantService;
    }

    // ➕ Add restaurant
    @PostMapping("/addRest")
    public Restaurant addRestaurant(@RequestBody Restaurant restaurant) {
        return restaurantService.saveRestaurant(restaurant);
    }

    // 📋 Get all restaurants
    @GetMapping("/restaurants")
    public String listRestaurants(Model model) {
        List<Restaurant> restaurants = restaurantService.getAllRestaurants();
        model.addAttribute("restaurants", restaurants);
        return "restaurants"; // maps to restaurants.jsp
    }
    
    @GetMapping("/restaurant/{id}/menu")
    public String showMenu(@PathVariable Long id, Model model) {
        Restaurant restaurant = restaurantService.getRestaurantById(id);
        if (restaurant == null) {
            return "redirect:/restaurants"; // if not found
        }
        model.addAttribute("restaurant", restaurant);
        model.addAttribute("menuItems", restaurant.getMenuItems());
        return "menu"; // menu.jsp
    }
}