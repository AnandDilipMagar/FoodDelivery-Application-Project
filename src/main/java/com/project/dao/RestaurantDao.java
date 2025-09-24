package com.project.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import com.project.model.Restaurant;

public interface RestaurantDao extends JpaRepository<Restaurant, Long> {
}