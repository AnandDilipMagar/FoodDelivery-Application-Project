package com.project.service;

import java.util.List;
import org.springframework.stereotype.Service;
import com.project.dao.RestaurantDao;
import com.project.model.Restaurant;

@Service
public class RestaurantService {

    private final RestaurantDao restaurantDao;

    public RestaurantService(RestaurantDao restaurantDao) {
        this.restaurantDao = restaurantDao;
    }

    public Restaurant saveRestaurant(Restaurant restaurant) {
        return restaurantDao.save(restaurant);
    }

    public List<Restaurant> getAllRestaurants() {
        return restaurantDao.findAll();
    }

    public Restaurant getRestaurantById(Long id) {
        return restaurantDao.findById(id).orElse(null);
    }

    public void deleteRestaurant(Long id) {
        restaurantDao.deleteById(id);
    }
}